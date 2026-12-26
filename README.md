# Bump (arena) allocator

Hand out memory from one 64 MB buffer. Individual allocations are never freed; `reset()` makes the whole buffer available again.

## Requirements

- **`allocate(size, alignment)`:** returns unused, aligned memory. `alignment` is a power of two, up to 4096.
- **Out of space:** returns `nullptr` and leaves the allocator unchanged, so a smaller request can still succeed
- **`reset()`:** makes the whole buffer available again
- **Speed:** 1 million allocations of 16 to 64 bytes, 16-byte aligned, in under 5 ms
- **No heap use** in `allocate` or `reset`; the constructor may use it

## What to do

1. **Design (5 min).** Before coding, choose your data members and where the 64 MB lives. Note anything the requirements leave open and what you'd ask an interviewer.
2. **Implement (20 min).** Fill in the class in `bump_allocator.h`, then run `make test`.
3. **Measure (10 min).** Predict the time per allocation, run `make benchmark`, and explain any gap.
4. **Explain (10 min).** Answer the follow-ups aloud.

## Commands

| Command | What it does |
|---|---|
| `make test` | Checks correctness, with address and undefined behavior sanitizers |
| `make benchmark` | Times 1 million allocations at `-O3`; passes if the median of 21 runs is under 5 ms |
| `make assembly` | Writes the benchmark's assembly to `bump_allocator.s` |
| `make clean` | Removes build output |

The benchmark also shows the time when each allocation is written to. Those lines aren't graded, but be ready to explain why they differ.

This kit is set up for macOS on Apple Silicon and uses Apple's `clang++`. If it's missing, run `xcode-select --install`.

For steadier timings, plug in your Mac, turn off Low Power Mode and close heavy apps.

## Files

| File | Purpose |
|---|---|
| `bump_allocator.h` | **Your code goes here** |
| `test_bump_allocator.cpp` | Correctness tests |
| `benchmark_bump_allocator.cpp` | Timing against the 5 ms limit |

## Follow-ups (after your code works)

- `allocate` returns `nullptr` when the arena runs out. What else could it do, and when would you choose that?
- How do you round up for alignment without a branch?
- After a reset, what happens to objects that have destructors?
- Why are back-to-back bump allocations friendly to the cache and the prefetcher?
