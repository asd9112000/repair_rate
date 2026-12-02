CXX ?= g++
.PHONY: snapshots
snapshots: build/generate_snapshots
	./build/generate_snapshots
build/generate_snapshots: generate_snapshots.cpp ../../src/SharedCollectorRecam.cpp
	mkdir -p build
	$(CXX) -std=c++17 -O2 -ffunction-sections -fdata-sections -MMD -MP $< -Wl,--gc-sections -o $@
-include build/generate_snapshots.d
