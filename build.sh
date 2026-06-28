#!/bin/bash
set -e

cmake -S . -B build/linux
cmake --build build/linux -j

cmake -S . -B build/windows -DCMAKE_TOOLCHAIN_FILE=toolchain-mingw.cmake
cmake --build build/windows -j