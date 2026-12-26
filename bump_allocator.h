#pragma once

#include <cstddef>
#include <cstdint>
#include <cstdlib>

// Hands out memory from one 64 MB buffer. Memory is only given back all at
// once, by reset(). The functions are defined in this header so the compiler
// can inline them.
class BumpAllocator {
 public:
  static constexpr size_t capacity = 64 * 1024 * 1024;

  BumpAllocator() {
    buffer = malloc(capacity);
    cursor = reinterpret_cast<uintptr_t>(buffer);
  }

  ~BumpAllocator() { free(buffer); }

  // Returns the address of size unused bytes, aligned to alignment (a power of
  // two, up to 4096). Returns nullptr if they don't fit, and leaves the
  // allocator unchanged.
  void* allocate(size_t size, size_t alignment) {
    uintptr_t aligned_cursor = cursor;
    if (cursor % alignment != 0) {
      aligned_cursor += alignment - (cursor % alignment);
    }

    const size_t bytes_used =
        aligned_cursor - reinterpret_cast<uintptr_t>(buffer);
    if (bytes_used > capacity) return nullptr;

    const size_t bytes_left = capacity - bytes_used;
    if (size > bytes_left) return nullptr;

    cursor = aligned_cursor + size;

    return reinterpret_cast<void*>(aligned_cursor);
  }

  // Makes the whole buffer available again.
  void reset() { cursor = reinterpret_cast<uintptr_t>(buffer); }

 private:
  void* buffer;
  uintptr_t cursor;
};
