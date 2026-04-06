################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
CC_SRCS += \
../MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/common.cc \
../MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/portable_tensor_utils.cc \
../MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/quantization_util.cc \
../MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/runtime_shape.cc \
../MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_ctypes.cc \
../MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_utils.cc 

CC_DEPS += \
./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/common.d \
./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/portable_tensor_utils.d \
./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/quantization_util.d \
./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/runtime_shape.d \
./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_ctypes.d \
./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_utils.d 

OBJS += \
./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/common.o \
./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/portable_tensor_utils.o \
./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/quantization_util.o \
./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/runtime_shape.o \
./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_ctypes.o \
./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_utils.o 


# Each subdirectory must supply rules for building sources it contributes
MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/%.o MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/%.su MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/%.cyclo: ../MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/%.cc MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/subdir.mk
	arm-none-eabi-g++ "$<" -mcpu=cortex-m7 -std=gnu++14 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F767xx -DTF_LITE_STATIC_MEMORY -c -I../Core/Inc -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft/tools" -I../Drivers/STM32F7xx_HAL_Driver/Inc -I../Drivers/STM32F7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F7xx/Include -I../Drivers/CMSIS/Include -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite/micro" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/flatbuffers/include" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/gemmlowp" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/ruy" -O0 -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti -fno-use-cxa-atexit -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-lite-2f-kernels-2f-internal

clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-lite-2f-kernels-2f-internal:
	-$(RM) ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/common.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/common.d ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/common.o ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/common.su ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/portable_tensor_utils.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/portable_tensor_utils.d ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/portable_tensor_utils.o ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/portable_tensor_utils.su ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/quantization_util.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/quantization_util.d ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/quantization_util.o ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/quantization_util.su ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/runtime_shape.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/runtime_shape.d ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/runtime_shape.o ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/runtime_shape.su ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_ctypes.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_ctypes.d ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_ctypes.o ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_ctypes.su ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_utils.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_utils.d ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_utils.o ./MicroTFLib/tf-tree/tensorflow/lite/kernels/internal/tensor_utils.su

.PHONY: clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-lite-2f-kernels-2f-internal

