#include "bump_allocator.h"

#include <algorithm>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <memory>
#include <random>
#include <vector>

static const int allocation_count = 1000000;
static const int run_count = 21;
static const size_t allocation_alignment = 16;
static const double budget_milliseconds = 5.0;

// Storing a result here stops the compiler from deleting the timed loop.
static volatile uintptr_t address_sum_result = 0;

// Resets the allocator, makes 1 million allocations, and returns the time in milliseconds.
static double time_allocations(BumpAllocator& allocator, const std::vector<unsigned>& sizes, bool write_to_memory) {
    allocator.reset();
    uintptr_t address_sum = 0;

    auto start_time = std::chrono::steady_clock::now();
    for (unsigned size : sizes) {
        void* memory = allocator.allocate(size, allocation_alignment);
        if (memory == nullptr) {
            std::printf("allocate returned nullptr. Get `make test` passing first.\n");
            std::exit(1);
        }
        address_sum += reinterpret_cast<uintptr_t>(memory);
        if (write_to_memory) {
            *static_cast<unsigned*>(memory) = size;
        }
    }
    std::chrono::duration<double, std::milli> elapsed = std::chrono::steady_clock::now() - start_time;

    address_sum_result = address_sum;
    return elapsed.count();
}

static double median_time(BumpAllocator& allocator, const std::vector<unsigned>& sizes, bool write_to_memory) {
    std::vector<double> run_times;
    for (int run_index = 0; run_index < run_count; run_index++) {
        run_times.push_back(time_allocations(allocator, sizes, write_to_memory));
    }
    std::sort(run_times.begin(), run_times.end());
    return run_times[run_times.size() / 2];
}

int main() {
    std::printf("%d allocations of 16 to 64 bytes, %.0f ms budget\n\n", allocation_count, budget_milliseconds);

    // Choose the sizes ahead of time so random number generation isn't timed.
    std::mt19937 random_generator(12345);
    std::vector<unsigned> sizes;
    for (int allocation_index = 0; allocation_index < allocation_count; allocation_index++) {
        sizes.push_back(16 + random_generator() % 49);
    }

    auto allocator = std::make_unique<BumpAllocator>();
    double first_write_time = time_allocations(*allocator, sizes, true);
    double write_time = median_time(*allocator, sizes, true);
    double allocate_time = median_time(*allocator, sizes, false);
    bool passed = allocate_time < budget_milliseconds;

    // 1 ms for 1 million allocations is 1 ns each, so both units share the same number.
    std::printf("allocate only                %6.2f ms   %s\n\n", allocate_time, passed ? "PASS" : "FAIL");
    std::printf("For comparison (not graded):\n");
    std::printf("allocate and write           %6.2f ms\n", write_time);
    std::printf("allocate and write, 1st run  %6.2f ms\n", first_write_time);
    return passed ? 0 : 1;
}
