#!/usr/bin/env bash
set -e

echo "Building FCFS Scheduler + Demand-Paging Memory Manager..."

SOURCES=(
    main.cpp
    scheduler.cpp
    process.cpp
    config.cpp
    instruction.cpp
    memory.cpp
    process_memory.cpp
    backing_store.cpp
)

if command -v xcrun >/dev/null 2>&1; then
    SDK_PATH="$(xcrun --sdk macosx --show-sdk-path)"
    xcrun --sdk macosx clang++ -std=c++17 \
        -isysroot "$SDK_PATH" \
        -isystem "$SDK_PATH/usr/include/c++/v1" \
        "${SOURCES[@]}" \
        -pthread \
        -o mco2
else
    g++ -std=c++17 -Wall -Wextra -g \
        "${SOURCES[@]}" \
        -pthread \
        -o mco2
fi

echo
echo "BUILD SUCCESSFUL."
echo

./mco2