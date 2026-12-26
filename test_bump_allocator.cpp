#include "bump_allocator.h"

#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <memory>
#include <new>
#include <random>
#include <vector>

// Count heap allocations and frees so tests can check when the allocator uses the heap.
static size_t heap_allocation_count = 0;
static size_t heap_free_count = 0;

void* operator new(size_t byte_count) {
    heap_allocation_count++;
    void* memory = std::malloc(byte_count);
    if (memory == nullptr) {
        throw std::bad_alloc();
    }
    return memory;
}

void operator delete(void* memory) noexcept {
    if (memory != nullptr) {
        heap_free_count++;
    }
    std::free(memory);
}

void operator delete(void* memory, size_t) noexcept {
    operator delete(memory);
}

// The array versions are listed too, because the address sanitizer replaces them separately.
void* operator new[](size_t byte_count) {
    return operator new(byte_count);
}

void operator delete[](void* memory) noexcept {
    operator delete(memory);
}

void operator delete[](void* memory, size_t) noexcept {
    operator delete(memory);
}

// Prints a message and makes the current test return false on the first failure.
#define CHECK(condition)                                                 \
    if (!(condition)) {                                                  \
        std::printf("    line %d: expected %s\n", __LINE__, #condition); \
        return false;                                                    \
    }

static bool is_aligned(const void* address, size_t alignment) {
    return reinterpret_cast<uintptr_t>(address) % alignment == 0;
}

// Every test creates its allocator on the heap, so the 64 MB buffer may live inside the object.

static bool test_one_allocation() {
    auto allocator = std::make_unique<BumpAllocator>();
    void* memory = allocator->allocate(64, 16);
    CHECK(memory != nullptr);
    CHECK(is_aligned(memory, 16));
    std::memset(memory, 0xAB, 64);
    return true;
}

static bool test_mixed_alignments() {
    auto allocator = std::make_unique<BumpAllocator>();
    for (int round = 0; round < 100; round++) {
        for (size_t alignment = 1; alignment <= 4096; alignment *= 2) {
            // A 1-byte allocation first leaves the next address badly aligned.
            CHECK(allocator->allocate(1, 1) != nullptr);
            void* memory = allocator->allocate(24, alignment);
            CHECK(memory != nullptr);
            CHECK(is_aligned(memory, alignment));
            std::memset(memory, 0xAB, 24);
        }
    }
    return true;
}

// Fills each allocation with its own byte value, then checks that none were overwritten.
static bool test_allocations_do_not_overlap() {
    auto allocator = std::make_unique<BumpAllocator>();
    std::mt19937 random_generator(12345);  // fixed seed, so failures repeat
    std::vector<unsigned char*> allocations;
    std::vector<size_t> sizes;

    for (size_t allocation_index = 0; allocation_index < 100000; allocation_index++) {
        size_t size = 1 + random_generator() % 100;
        size_t alignment = size_t{1} << (random_generator() % 7);
        void* memory = allocator->allocate(size, alignment);
        CHECK(memory != nullptr);
        CHECK(is_aligned(memory, alignment));
        std::memset(memory, static_cast<int>(allocation_index % 251), size);
        allocations.push_back(static_cast<unsigned char*>(memory));
        sizes.push_back(size);
    }

    for (size_t allocation_index = 0; allocation_index < allocations.size(); allocation_index++) {
        unsigned char expected_byte = static_cast<unsigned char>(allocation_index % 251);
        for (size_t byte_index = 0; byte_index < sizes[allocation_index]; byte_index++) {
            CHECK(allocations[allocation_index][byte_index] == expected_byte);
        }
    }
    return true;
}

static bool test_whole_buffer_is_usable() {
    auto allocator = std::make_unique<BumpAllocator>();
    void* memory = allocator->allocate(BumpAllocator::capacity, 16);
    CHECK(memory != nullptr);
    std::memset(memory, 0xAB, BumpAllocator::capacity);
    CHECK(allocator->allocate(1, 1) == nullptr);
    return true;
}

static bool test_failed_allocation_changes_nothing() {
    auto allocator = std::make_unique<BumpAllocator>();
    CHECK(allocator->allocate(BumpAllocator::capacity + 1, 16) == nullptr);
    CHECK(allocator->allocate(BumpAllocator::capacity - 32, 16) != nullptr);

    // Exactly 32 bytes are left.
    CHECK(allocator->allocate(33, 16) == nullptr);
    CHECK(allocator->allocate(48, 16) == nullptr);
    void* memory = allocator->allocate(32, 16);
    CHECK(memory != nullptr);
    std::memset(memory, 0xAB, 32);
    CHECK(allocator->allocate(1, 1) == nullptr);
    return true;
}

static bool test_enormous_sizes_fail() {
    auto allocator = std::make_unique<BumpAllocator>();
    CHECK(allocator->allocate(16, 16) != nullptr);
    for (size_t bytes_below_maximum = 0; bytes_below_maximum < 128; bytes_below_maximum++) {
        CHECK(allocator->allocate(SIZE_MAX - bytes_below_maximum, 16) == nullptr);
    }
    CHECK(allocator->allocate(SIZE_MAX / 2, 16) == nullptr);
    CHECK(allocator->allocate(16, 16) != nullptr);
    return true;
}

static bool test_reset_reuses_the_buffer() {
    auto allocator = std::make_unique<BumpAllocator>();
    void* first_allocation = allocator->allocate(48, 16);
    CHECK(first_allocation != nullptr);
    for (int round = 0; round < 10; round++) {
        allocator->reset();
        CHECK(allocator->allocate(48, 16) == first_allocation);
        CHECK(allocator->allocate(BumpAllocator::capacity - 48, 16) != nullptr);
        CHECK(allocator->allocate(1, 1) == nullptr);
    }
    return true;
}

static bool test_two_allocators_are_independent() {
    auto first_allocator = std::make_unique<BumpAllocator>();
    auto second_allocator = std::make_unique<BumpAllocator>();
    CHECK(first_allocator->allocate(BumpAllocator::capacity, 16) != nullptr);
    void* memory = second_allocator->allocate(64, 16);
    CHECK(memory != nullptr);
    first_allocator->reset();
    CHECK(second_allocator->allocate(64, 16) != memory);
    return true;
}

static bool test_allocate_and_reset_never_use_the_heap() {
    auto allocator = std::make_unique<BumpAllocator>();
    size_t heap_allocation_count_before = heap_allocation_count;
    for (int round = 0; round < 10; round++) {
        for (int allocation_index = 0; allocation_index < 10000; allocation_index++) {
            CHECK(allocator->allocate(64, 16) != nullptr);
        }
        allocator->reset();
    }
    CHECK(heap_allocation_count == heap_allocation_count_before);
    return true;
}

// Only catches memory taken with new, not with malloc.
static bool test_destructor_frees_the_buffer() {
    size_t live_allocations_before = heap_allocation_count - heap_free_count;
    {
        auto allocator = std::make_unique<BumpAllocator>();
        CHECK(allocator->allocate(64, 16) != nullptr);
    }
    CHECK(heap_allocation_count - heap_free_count == live_allocations_before);
    return true;
}

static int failed_test_count = 0;

static void run_test(const char* test_name, bool (*test_function)()) {
    bool passed = test_function();
    std::printf("%s  %s\n", passed ? "PASS" : "FAIL", test_name);
    if (!passed) {
        failed_test_count++;
    }
}

int main() {
    run_test("one allocation", test_one_allocation);
    run_test("mixed alignments up to 4096", test_mixed_alignments);
    run_test("allocations do not overlap", test_allocations_do_not_overlap);
    run_test("whole buffer is usable", test_whole_buffer_is_usable);
    run_test("failed allocation changes nothing", test_failed_allocation_changes_nothing);
    run_test("enormous sizes fail", test_enormous_sizes_fail);
    run_test("reset reuses the buffer", test_reset_reuses_the_buffer);
    run_test("two allocators are independent", test_two_allocators_are_independent);
    run_test("allocate and reset never use the heap", test_allocate_and_reset_never_use_the_heap);
    run_test("destructor frees the buffer", test_destructor_frees_the_buffer);

    if (failed_test_count > 0) {
        std::printf("\n%d tests failed\n", failed_test_count);
        return 1;
    }
    std::printf("\nAll tests passed\n");
    return 0;
}
