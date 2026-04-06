################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
CC_SRCS += \
../MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_float.cc \
../MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int16.cc \
../MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int32.cc 

CC_DEPS += \
./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_float.d \
./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int16.d \
./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int32.d 

OBJS += \
./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_float.o \
./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int16.o \
./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int32.o 


# Each subdirectory must supply rules for building sources it contributes
MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/%.o MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/%.su MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/%.cyclo: ../MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/%.cc MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/subdir.mk
	arm-none-eabi-g++ "$<" -mcpu=cortex-m7 -std=gnu++14 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F767xx -DDTF_LITE_STATIC_MEMORY -c -I../Core/Inc -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft/tools" -I../Drivers/STM32F7xx_HAL_Driver/Inc -I../Drivers/STM32F7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F7xx/Include -I../Drivers/CMSIS/Include -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite/micro" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/flatbuffers/include" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/gemmlowp" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/ruy" -O0 -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti -fno-use-cxa-atexit -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-MicroTFLib-2f-tf-2d-tree-2f-signal-2f-src-2f-kiss_fft_wrappers

clean-MicroTFLib-2f-tf-2d-tree-2f-signal-2f-src-2f-kiss_fft_wrappers:
	-$(RM) ./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_float.cyclo ./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_float.d ./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_float.o ./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_float.su ./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int16.cyclo ./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int16.d ./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int16.o ./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int16.su ./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int32.cyclo ./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int32.d ./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int32.o ./MicroTFLib/tf-tree/signal/src/kiss_fft_wrappers/kiss_fft_int32.su

.PHONY: clean-MicroTFLib-2f-tf-2d-tree-2f-signal-2f-src-2f-kiss_fft_wrappers

