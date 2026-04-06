################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
CC_SRCS += \
../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/mnist_inference.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/tflm_port.cc 

C_SRCS += \
../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/main.c \
../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_hal_msp.c \
../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_it.c \
../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/syscalls.c \
../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/sysmem.c \
../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/system_stm32f7xx.c \
../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/uart_io.c 

C_DEPS += \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/main.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_hal_msp.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_it.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/syscalls.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/sysmem.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/system_stm32f7xx.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/uart_io.d 

CC_DEPS += \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/mnist_inference.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/tflm_port.d 

OBJS += \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/main.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/mnist_inference.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_hal_msp.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_it.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/syscalls.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/sysmem.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/system_stm32f7xx.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/tflm_port.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/uart_io.o 


# Each subdirectory must supply rules for building sources it contributes
MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/%.o MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/%.su MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/%.cyclo: ../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/%.c MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F767xx -c -I../Core/Inc -I../Drivers/STM32F7xx_HAL_Driver/Inc -I../Drivers/STM32F7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F7xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"
MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/%.o MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/%.su MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/%.cyclo: ../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/%.cc MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/subdir.mk
	arm-none-eabi-g++ "$<" -mcpu=cortex-m7 -std=gnu++14 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F767xx -DDTF_LITE_STATIC_MEMORY -c -I../Core/Inc -I../Drivers/STM32F7xx_HAL_Driver/Inc -I../Drivers/STM32F7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F7xx/Include -I../Drivers/CMSIS/Include -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite/micro" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/flatbuffers/include" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/gemmlowp" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/ruy" -O0 -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti -fno-use-cxa-atexit -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-lite-2f-micro-2f-Core-2f-Src

clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-lite-2f-micro-2f-Core-2f-Src:
	-$(RM) ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/main.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/main.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/main.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/main.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/mnist_inference.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/mnist_inference.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/mnist_inference.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/mnist_inference.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_hal_msp.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_hal_msp.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_hal_msp.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_hal_msp.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_it.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_it.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_it.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/stm32f7xx_it.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/syscalls.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/syscalls.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/syscalls.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/syscalls.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/sysmem.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/sysmem.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/sysmem.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/sysmem.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/system_stm32f7xx.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/system_stm32f7xx.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/system_stm32f7xx.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/system_stm32f7xx.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/tflm_port.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/tflm_port.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/tflm_port.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/tflm_port.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/uart_io.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/uart_io.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/uart_io.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Src/uart_io.su

.PHONY: clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-lite-2f-micro-2f-Core-2f-Src

