################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
CC_SRCS += \
../MicroTFLib/tf-tree/tensorflow/compiler/mlir/lite/core/api/error_reporter.cc 

CC_DEPS += \
./MicroTFLib/tf-tree/tensorflow/compiler/mlir/lite/core/api/error_reporter.d 

OBJS += \
./MicroTFLib/tf-tree/tensorflow/compiler/mlir/lite/core/api/error_reporter.o 


# Each subdirectory must supply rules for building sources it contributes
MicroTFLib/tf-tree/tensorflow/compiler/mlir/lite/core/api/%.o MicroTFLib/tf-tree/tensorflow/compiler/mlir/lite/core/api/%.su MicroTFLib/tf-tree/tensorflow/compiler/mlir/lite/core/api/%.cyclo: ../MicroTFLib/tf-tree/tensorflow/compiler/mlir/lite/core/api/%.cc MicroTFLib/tf-tree/tensorflow/compiler/mlir/lite/core/api/subdir.mk
	arm-none-eabi-g++ "$<" -mcpu=cortex-m7 -std=gnu++14 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F767xx -DTF_LITE_STATIC_MEMORY -c -I../Core/Inc -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft/tools" -I../Drivers/STM32F7xx_HAL_Driver/Inc -I../Drivers/STM32F7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F7xx/Include -I../Drivers/CMSIS/Include -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite/micro" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/flatbuffers/include" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/gemmlowp" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/ruy" -O0 -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti -fno-use-cxa-atexit -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-compiler-2f-mlir-2f-lite-2f-core-2f-api

clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-compiler-2f-mlir-2f-lite-2f-core-2f-api:
	-$(RM) ./MicroTFLib/tf-tree/tensorflow/compiler/mlir/lite/core/api/error_reporter.cyclo ./MicroTFLib/tf-tree/tensorflow/compiler/mlir/lite/core/api/error_reporter.d ./MicroTFLib/tf-tree/tensorflow/compiler/mlir/lite/core/api/error_reporter.o ./MicroTFLib/tf-tree/tensorflow/compiler/mlir/lite/core/api/error_reporter.su

.PHONY: clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-compiler-2f-mlir-2f-lite-2f-core-2f-api

