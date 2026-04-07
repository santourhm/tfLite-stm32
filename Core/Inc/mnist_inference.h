#ifndef INC_MNIST_INFERENCE_H_
#define INC_MNIST_INFERENCE_H_

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/**
 * @brief  Initialise the MNIST TFLM interpreter (call once after UART init).
 *         Loads the flatbuffer, sets up the op resolver, allocates tensors.
 * @return 0 on success, non-zero on failure.
 */
int MNIST_Init(void);

/**
 * @brief  Run inference on one 28×28 grayscale image (MLP, QAT INT8).
 *
 * @param  pixels_uint8   Pointer to 784 bytes (28*28), pixel values 0-255,
 *                        row-major, top-left to bottom-right.
 * @param  out_digit      Receives the predicted digit 0-9.
 * @param  out_confidence Receives the raw int8 score of the winning class
 *                        (dequantise with MNIST_OUTPUT_SCALE / ZERO_POINT
 *                         if you need a probability).
 * @return 0 on success, non-zero on inference error.
 */
int MNIST_Infer(const uint8_t *pixels_uint8,
                int           *out_digit,
                int8_t        *out_confidence);

#ifdef __cplusplus
}
#endif

#endif /* INC_MNIST_INFERENCE_H_ */
