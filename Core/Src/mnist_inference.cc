/**
 * @file  mnist_inference.cc
 * @brief TFLM inference wrapper for the MNIST CNN model.
 *
 * Model ops used (all present in the MicroMutableOpResolver below):
 *   CONV_2D, MAX_POOL_2D, RESHAPE, FULLY_CONNECTED, SOFTMAX
 *
 * Input tensor : int8  [1, 28, 28, 1]
 * Output tensor: int8  [1, 10]
 *
 * The public API is pure C (extern "C") so main.c can call it directly.
 */

#include "mnist_inference.h"
#include "mnist_model.h"       /* mnist_model_data[], MNIST_INPUT_* constants */

#include "tensorflow/lite/micro/micro_interpreter.h"
#include "tensorflow/lite/micro/micro_mutable_op_resolver.h"
#include "tensorflow/lite/micro/system_setup.h"
#include "tensorflow/lite/schema/schema_generated.h"

#include <cstdio>
#include <cstdint>
#include <climits>

/* ---- Arena --------------------------------------------------------------- */
/* 100 KB — TFLM needs scratch buffers for Conv2D in addition to activations.
   The printed "Arena used" value after init tells you the actual minimum. */
static constexpr int kArenaSize = 100 * 1024;
alignas(16) static uint8_t tensor_arena[kArenaSize];

/* ---- TFLM objects (static storage, no heap needed) ----------------------- */
static const tflite::Model        *s_model      = nullptr;
static tflite::MicroInterpreter   *s_interpreter = nullptr;
static TfLiteTensor               *s_input       = nullptr;
static TfLiteTensor               *s_output      = nullptr;

/* Op resolver — size covers all ops the model uses:
   CONV_2D, MAX_POOL_2D, RESHAPE, FULLY_CONNECTED, SOFTMAX,
   SHAPE, STRIDED_SLICE, PACK  (Flatten is lowered to these by TFLite) */
using MnistOpResolver = tflite::MicroMutableOpResolver<8>;
static MnistOpResolver s_resolver;

/* ---- Public API ---------------------------------------------------------- */

extern "C" int MNIST_Init(void)
{
    tflite::InitializeTarget();

    /* Parse the flatbuffer */
    s_model = tflite::GetModel(mnist_model_data);
    if (s_model->version() != TFLITE_SCHEMA_VERSION)
    {
        printf("MNIST model schema version mismatch (%lu != %d)\r\n",
               (unsigned long)s_model->version(), TFLITE_SCHEMA_VERSION);
        return -1;
    }

    /* Register all ops the model needs.
       Keras Flatten() is lowered by TFLite to SHAPE+STRIDED_SLICE+PACK+RESHAPE. */
    s_resolver.AddConv2D();
    s_resolver.AddMaxPool2D();
    s_resolver.AddShape();
    s_resolver.AddStridedSlice();
    s_resolver.AddPack();
    s_resolver.AddReshape();
    s_resolver.AddFullyConnected();
    s_resolver.AddSoftmax();

    /* Static-local interpreter — constructor runs once, avoids placement-new
       and any alignment/size mismatch issues. */
    static tflite::MicroInterpreter interpreter(
        s_model, s_resolver, tensor_arena, kArenaSize);
    s_interpreter = &interpreter;
    auto t = s_interpreter->AllocateTensors();
    if (t!= kTfLiteOk)
    {
        printf("MNIST AllocateTensors() failed — try increasing kArenaSize\r\n");
        return -2;
    }

    s_input  = s_interpreter->input(0);
    s_output = s_interpreter->output(0);

    printf("MNIST model ready.  Arena used: %u / %u bytes\r\n",
           (unsigned)s_interpreter->arena_used_bytes(), kArenaSize);

    return 0;
}

extern "C" int MNIST_Infer(const uint8_t *pixels_uint8,
                           int           *out_digit,
                           int8_t        *out_confidence)
{
    if (!s_interpreter || !s_input || !s_output)
        return -1;

    /* Quantise uint8 pixels [0,255] → int8.
       The model was trained on float inputs normalised to [0,1].
       TFLite quantisation formula: q = float_val / scale + zero_point
       where float_val = pixel / 255.0, scale ≈ 1/255, zero_point = -128.
       So: q = (pixel / 255.0) / (1/255.0) + (-128) = pixel - 128           */
    int8_t *input_data = s_input->data.int8;
    for (int i = 0; i < 28 * 28; ++i)
    {
        int32_t q = (int32_t)pixels_uint8[i] + MNIST_INPUT_ZERO_POINT;
        if (q >  127) q =  127;
        if (q < -128) q = -128;
        input_data[i] = (int8_t)q;
    }

    /* Run inference */
    if (s_interpreter->Invoke() != kTfLiteOk)
    {
        printf("MNIST Invoke() failed\r\n");
        return -2;
    }

    /* Find argmax in the int8 output scores */
    const int8_t *scores = s_output->data.int8;
    int   best_class = 0;
    int8_t best_score = scores[0];

    for (int i = 1; i < 10; ++i)
    {
        if (scores[i] > best_score)
        {
            best_score = scores[i];
            best_class = i;
        }
    }

    *out_digit      = best_class;
    *out_confidence = best_score;
    return 0;
}
