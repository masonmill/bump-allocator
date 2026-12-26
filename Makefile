CXX = clang++
COMMON_FLAGS = -std=c++17 -Wall -Wextra -Wno-unused-parameter -g
TEST_FLAGS = $(COMMON_FLAGS) -O1 -fsanitize=address,undefined
BENCHMARK_FLAGS = $(COMMON_FLAGS) -O3

.PHONY: all test benchmark assembly clean

all: test benchmark

# Correctness tests, with checks for out-of-bounds access and undefined behavior
test: test_bump_allocator
	./test_bump_allocator

# Timing at -O3 against the 5 ms budget
benchmark: benchmark_bump_allocator
	./benchmark_bump_allocator

# Writes the benchmark's assembly, with allocate inlined, to bump_allocator.s
assembly:
	$(CXX) $(BENCHMARK_FLAGS) -g0 -S benchmark_bump_allocator.cpp -o bump_allocator.s

test_bump_allocator: test_bump_allocator.cpp bump_allocator.h
	$(CXX) $(TEST_FLAGS) test_bump_allocator.cpp -o test_bump_allocator

benchmark_bump_allocator: benchmark_bump_allocator.cpp bump_allocator.h
	$(CXX) $(BENCHMARK_FLAGS) benchmark_bump_allocator.cpp -o benchmark_bump_allocator

clean:
	rm -rf test_bump_allocator benchmark_bump_allocator bump_allocator.s *.dSYM
