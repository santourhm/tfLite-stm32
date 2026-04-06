/**
 * @file  tflm_port.cc
 * @brief Platform-specific implementations required by TFLite Micro.
 *
 * Three things must be provided by the target:
 *   1. DebugLog / DebugVsnprintf   — TFLM error/log output
 *   2. tflite::GetCurrentTimeTicks / ticks_per_second  — optional profiling
 *   3. tflite::InitializeTarget    — one-time target init (empty here)
 */

#include <cstdarg>
#include <cstdio>
#include <cstdint>

#include "tensorflow/lite/micro/debug_log.h"
#include "tensorflow/lite/micro/micro_time.h"
#include "tensorflow/lite/micro/system_setup.h"

/* HAL provides HAL_GetTick() which returns milliseconds since boot */
#include "main.h"

/* ---- 1. Debug log -------------------------------------------------------- */

extern "C" void DebugLog(const char *format, va_list args)
{
    /* Forward to the UART-backed printf we set up in uart_io.c */
    vprintf(format, args);
}

extern "C" int DebugVsnprintf(char *buffer, size_t buf_size,
                              const char *format, va_list vlist)
{
    return vsnprintf(buffer, buf_size, format, vlist);
}

/* ---- 2. Timing ----------------------------------------------------------- */

namespace tflite {

uint32_t ticks_per_second()
{
    return 1000u;   /* HAL_GetTick() counts milliseconds */
}

uint32_t GetCurrentTimeTicks()
{
    return HAL_GetTick();
}

/* ---- 3. Target init ------------------------------------------------------ */

void InitializeTarget()
{
    /* Nothing extra needed — peripherals are initialised in main(). */
}

}  // namespace tflite
