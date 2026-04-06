#!/bin/bash
# build_tflm_lib.sh
# Compiles all TFLM source files into MicroTFLib/libtflm.a using the
# STM32CubeIDE ARM toolchain.  Run this once (or after updating tf-tree).
# The resulting library is then linked by the STM32CubeIDE project.

set -e

# ── Toolchain ────────────────────────────────────────────────────────────────
TOOLCHAIN_BIN="/opt/st/stm32cubeide_1.18.1/plugins/com.st.stm32cube.ide.mcu.externaltools.gnu-tools-for-stm32.13.3.rel1.linux64_1.0.0.202410170706/tools/bin"
CXX="${TOOLCHAIN_BIN}/arm-none-eabi-g++"
AR="${TOOLCHAIN_BIN}/arm-none-eabi-ar"

# ── Paths ────────────────────────────────────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TFTREE="${SCRIPT_DIR}/MicroTFLib/tf-tree"
OUT_DIR="${SCRIPT_DIR}/MicroTFLib/build_obj"
LIB_OUT="${SCRIPT_DIR}/MicroTFLib/libtflm.a"

# ── Compiler flags (must match the CubeIDE project flags from CLAUDE.txt) ───
CXXFLAGS=(
    -mcpu=cortex-m7
    -std=gnu++14
    -g3
    -DDEBUG
    -DUSE_HAL_DRIVER
    -DSTM32F767xx
    -DTF_LITE_STATIC_MEMORY
    -ffunction-sections
    -fdata-sections
    -fno-exceptions
    -fno-rtti
    -fno-use-cxa-atexit
    -Wall
    --specs=nano.specs
    -mfpu=fpv5-d16
    -mfloat-abi=hard
    -mthumb
    # Include paths
    -I"${TFTREE}"
    -I"${TFTREE}/tensorflow/lite"
    -I"${TFTREE}/third_party/flatbuffers/include"
    -I"${TFTREE}/third_party/gemmlowp"
    -I"${TFTREE}/third_party/kissfft"
    -I"${TFTREE}/third_party/ruy"
)

# ── Files provided by tflm_port.cc — must NOT be in the library ─────────────
EXCLUDE=(
    "tensorflow/lite/micro/debug_log.cc"       # DebugLog / DebugVsnprintf
    "tensorflow/lite/micro/system_setup.cc"    # InitializeTarget
    "tensorflow/lite/micro/micro_time.cc"      # ticks_per_second / GetCurrentTimeTicks
    # Test / host-only infrastructure
    "tensorflow/lite/micro/test_helpers.cc"
    "tensorflow/lite/micro/test_helper_custom_ops.cc"
    "tensorflow/lite/micro/fake_micro_context.cc"
    "tensorflow/lite/micro/mock_micro_graph.cc"
    "tensorflow/lite/micro/kernels/kernel_runner.cc"
    # Ethos-U NPU (not on this board)
    "tensorflow/lite/micro/kernels/ethosu.cc"
)

# ── Collect sources ──────────────────────────────────────────────────────────
# Include the main tensorflow tree; skip signal/ (not needed for MNIST)
mapfile -d '' ALL_SOURCES < <(find "${TFTREE}/tensorflow" -name "*.cc" -print0 | sort -z)

SOURCES=()
for src in "${ALL_SOURCES[@]}"; do
    rel="${src#${TFTREE}/}"
    skip=0
    for ex in "${EXCLUDE[@]}"; do
        if [[ "$rel" == "$ex" ]]; then
            skip=1; break
        fi
    done
    # Skip *_test.cc files
    if [[ "$rel" == *_test.cc ]]; then
        skip=1
    fi
    if [[ $skip -eq 0 ]]; then
        SOURCES+=("$src")
    fi
done

echo "Found ${#SOURCES[@]} source files to compile."

# ── Compile ──────────────────────────────────────────────────────────────────
mkdir -p "${OUT_DIR}"
OBJ_FILES=()

for src in "${SOURCES[@]}"; do
    # Derive a flat object filename from the relative path
    rel="${src#${TFTREE}/}"
    obj="${OUT_DIR}/$(echo "$rel" | tr '/' '_').o"
    OBJ_FILES+=("$obj")

    if [[ "$src" -nt "$obj" ]]; then
        echo "  CC  $rel"
        "${CXX}" "${CXXFLAGS[@]}" -c "$src" -o "$obj" 2>&1 || {
            echo "ERROR compiling $rel" >&2
            exit 1
        }
    fi
done

# ── Archive ──────────────────────────────────────────────────────────────────
echo "Archiving ${#OBJ_FILES[@]} objects → ${LIB_OUT}"
"${AR}" rcs "${LIB_OUT}" "${OBJ_FILES[@]}"

echo ""
echo "Done: ${LIB_OUT}"
echo ""
echo "In STM32CubeIDE → Project Properties → C/C++ Build → Settings:"
echo "  MCU G++ Linker → Libraries → Library search path: add  ../MicroTFLib"
echo "  MCU G++ Linker → Libraries → Libraries (-l):     add  tflm"
