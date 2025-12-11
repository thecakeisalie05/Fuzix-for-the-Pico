#!/bin/bash
set -e

# Adjust this if your toolchain is in a different folder
export PICO_TOOLCHAIN_PATH="$HOME/FUZIX/Kernel/platform/platform-rpipico/gcc-arm-none-eabi-10.3-2021.10"
export PATH="$PICO_TOOLCHAIN_PATH/bin:$PATH"

echo "Toolchain path: $PICO_TOOLCHAIN_PATH"
which arm-none-eabi-gcc || { echo "ERROR: arm-none-eabi-gcc not found"; exit 1; }

echo "Cleaning old build directory..."
rm -rf build
mkdir build
cd build

echo "Re-configuring CMake..."
cmake \
    -DPICO_BOARD=pico \
    -DPICO_SDK_FETCH_FROM_GIT=on \
    -DPICO_TOOLCHAIN_PATH="$PICO_TOOLCHAIN_PATH" \
    -DTOTALMEM=160 \
    ..

echo "Building FUZIX for RP2040..."
make -j$(nproc)

echo "============================================================"
echo " Build complete."
echo " Flash the UF2 or upload via picotool as usual."
echo "============================================================"
