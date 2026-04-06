################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
CC_SRCS += \
../MicroTFLib/tf-tree/signal/src/circular_buffer.cc \
../MicroTFLib/tf-tree/signal/src/energy.cc \
../MicroTFLib/tf-tree/signal/src/fft_auto_scale.cc \
../MicroTFLib/tf-tree/signal/src/filter_bank.cc \
../MicroTFLib/tf-tree/signal/src/filter_bank_log.cc \
../MicroTFLib/tf-tree/signal/src/filter_bank_spectral_subtraction.cc \
../MicroTFLib/tf-tree/signal/src/filter_bank_square_root.cc \
../MicroTFLib/tf-tree/signal/src/irfft_float.cc \
../MicroTFLib/tf-tree/signal/src/irfft_int16.cc \
../MicroTFLib/tf-tree/signal/src/irfft_int32.cc \
../MicroTFLib/tf-tree/signal/src/log.cc \
../MicroTFLib/tf-tree/signal/src/max_abs.cc \
../MicroTFLib/tf-tree/signal/src/msb_32.cc \
../MicroTFLib/tf-tree/signal/src/msb_64.cc \
../MicroTFLib/tf-tree/signal/src/overlap_add.cc \
../MicroTFLib/tf-tree/signal/src/pcan_argc_fixed.cc \
../MicroTFLib/tf-tree/signal/src/rfft_float.cc \
../MicroTFLib/tf-tree/signal/src/rfft_int16.cc \
../MicroTFLib/tf-tree/signal/src/rfft_int32.cc \
../MicroTFLib/tf-tree/signal/src/square_root_32.cc \
../MicroTFLib/tf-tree/signal/src/square_root_64.cc \
../MicroTFLib/tf-tree/signal/src/window.cc 

CC_DEPS += \
./MicroTFLib/tf-tree/signal/src/circular_buffer.d \
./MicroTFLib/tf-tree/signal/src/energy.d \
./MicroTFLib/tf-tree/signal/src/fft_auto_scale.d \
./MicroTFLib/tf-tree/signal/src/filter_bank.d \
./MicroTFLib/tf-tree/signal/src/filter_bank_log.d \
./MicroTFLib/tf-tree/signal/src/filter_bank_spectral_subtraction.d \
./MicroTFLib/tf-tree/signal/src/filter_bank_square_root.d \
./MicroTFLib/tf-tree/signal/src/irfft_float.d \
./MicroTFLib/tf-tree/signal/src/irfft_int16.d \
./MicroTFLib/tf-tree/signal/src/irfft_int32.d \
./MicroTFLib/tf-tree/signal/src/log.d \
./MicroTFLib/tf-tree/signal/src/max_abs.d \
./MicroTFLib/tf-tree/signal/src/msb_32.d \
./MicroTFLib/tf-tree/signal/src/msb_64.d \
./MicroTFLib/tf-tree/signal/src/overlap_add.d \
./MicroTFLib/tf-tree/signal/src/pcan_argc_fixed.d \
./MicroTFLib/tf-tree/signal/src/rfft_float.d \
./MicroTFLib/tf-tree/signal/src/rfft_int16.d \
./MicroTFLib/tf-tree/signal/src/rfft_int32.d \
./MicroTFLib/tf-tree/signal/src/square_root_32.d \
./MicroTFLib/tf-tree/signal/src/square_root_64.d \
./MicroTFLib/tf-tree/signal/src/window.d 

OBJS += \
./MicroTFLib/tf-tree/signal/src/circular_buffer.o \
./MicroTFLib/tf-tree/signal/src/energy.o \
./MicroTFLib/tf-tree/signal/src/fft_auto_scale.o \
./MicroTFLib/tf-tree/signal/src/filter_bank.o \
./MicroTFLib/tf-tree/signal/src/filter_bank_log.o \
./MicroTFLib/tf-tree/signal/src/filter_bank_spectral_subtraction.o \
./MicroTFLib/tf-tree/signal/src/filter_bank_square_root.o \
./MicroTFLib/tf-tree/signal/src/irfft_float.o \
./MicroTFLib/tf-tree/signal/src/irfft_int16.o \
./MicroTFLib/tf-tree/signal/src/irfft_int32.o \
./MicroTFLib/tf-tree/signal/src/log.o \
./MicroTFLib/tf-tree/signal/src/max_abs.o \
./MicroTFLib/tf-tree/signal/src/msb_32.o \
./MicroTFLib/tf-tree/signal/src/msb_64.o \
./MicroTFLib/tf-tree/signal/src/overlap_add.o \
./MicroTFLib/tf-tree/signal/src/pcan_argc_fixed.o \
./MicroTFLib/tf-tree/signal/src/rfft_float.o \
./MicroTFLib/tf-tree/signal/src/rfft_int16.o \
./MicroTFLib/tf-tree/signal/src/rfft_int32.o \
./MicroTFLib/tf-tree/signal/src/square_root_32.o \
./MicroTFLib/tf-tree/signal/src/square_root_64.o \
./MicroTFLib/tf-tree/signal/src/window.o 


# Each subdirectory must supply rules for building sources it contributes
MicroTFLib/tf-tree/signal/src/%.o MicroTFLib/tf-tree/signal/src/%.su MicroTFLib/tf-tree/signal/src/%.cyclo: ../MicroTFLib/tf-tree/signal/src/%.cc MicroTFLib/tf-tree/signal/src/subdir.mk
	arm-none-eabi-g++ "$<" -mcpu=cortex-m7 -std=gnu++14 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F767xx -DDTF_LITE_STATIC_MEMORY -c -I../Core/Inc -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft/tools" -I../Drivers/STM32F7xx_HAL_Driver/Inc -I../Drivers/STM32F7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F7xx/Include -I../Drivers/CMSIS/Include -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite/micro" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/flatbuffers/include" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/gemmlowp" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/ruy" -O0 -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti -fno-use-cxa-atexit -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-MicroTFLib-2f-tf-2d-tree-2f-signal-2f-src

clean-MicroTFLib-2f-tf-2d-tree-2f-signal-2f-src:
	-$(RM) ./MicroTFLib/tf-tree/signal/src/circular_buffer.cyclo ./MicroTFLib/tf-tree/signal/src/circular_buffer.d ./MicroTFLib/tf-tree/signal/src/circular_buffer.o ./MicroTFLib/tf-tree/signal/src/circular_buffer.su ./MicroTFLib/tf-tree/signal/src/energy.cyclo ./MicroTFLib/tf-tree/signal/src/energy.d ./MicroTFLib/tf-tree/signal/src/energy.o ./MicroTFLib/tf-tree/signal/src/energy.su ./MicroTFLib/tf-tree/signal/src/fft_auto_scale.cyclo ./MicroTFLib/tf-tree/signal/src/fft_auto_scale.d ./MicroTFLib/tf-tree/signal/src/fft_auto_scale.o ./MicroTFLib/tf-tree/signal/src/fft_auto_scale.su ./MicroTFLib/tf-tree/signal/src/filter_bank.cyclo ./MicroTFLib/tf-tree/signal/src/filter_bank.d ./MicroTFLib/tf-tree/signal/src/filter_bank.o ./MicroTFLib/tf-tree/signal/src/filter_bank.su ./MicroTFLib/tf-tree/signal/src/filter_bank_log.cyclo ./MicroTFLib/tf-tree/signal/src/filter_bank_log.d ./MicroTFLib/tf-tree/signal/src/filter_bank_log.o ./MicroTFLib/tf-tree/signal/src/filter_bank_log.su ./MicroTFLib/tf-tree/signal/src/filter_bank_spectral_subtraction.cyclo ./MicroTFLib/tf-tree/signal/src/filter_bank_spectral_subtraction.d ./MicroTFLib/tf-tree/signal/src/filter_bank_spectral_subtraction.o ./MicroTFLib/tf-tree/signal/src/filter_bank_spectral_subtraction.su ./MicroTFLib/tf-tree/signal/src/filter_bank_square_root.cyclo ./MicroTFLib/tf-tree/signal/src/filter_bank_square_root.d ./MicroTFLib/tf-tree/signal/src/filter_bank_square_root.o ./MicroTFLib/tf-tree/signal/src/filter_bank_square_root.su ./MicroTFLib/tf-tree/signal/src/irfft_float.cyclo ./MicroTFLib/tf-tree/signal/src/irfft_float.d ./MicroTFLib/tf-tree/signal/src/irfft_float.o ./MicroTFLib/tf-tree/signal/src/irfft_float.su ./MicroTFLib/tf-tree/signal/src/irfft_int16.cyclo ./MicroTFLib/tf-tree/signal/src/irfft_int16.d ./MicroTFLib/tf-tree/signal/src/irfft_int16.o ./MicroTFLib/tf-tree/signal/src/irfft_int16.su ./MicroTFLib/tf-tree/signal/src/irfft_int32.cyclo ./MicroTFLib/tf-tree/signal/src/irfft_int32.d ./MicroTFLib/tf-tree/signal/src/irfft_int32.o ./MicroTFLib/tf-tree/signal/src/irfft_int32.su ./MicroTFLib/tf-tree/signal/src/log.cyclo ./MicroTFLib/tf-tree/signal/src/log.d ./MicroTFLib/tf-tree/signal/src/log.o ./MicroTFLib/tf-tree/signal/src/log.su ./MicroTFLib/tf-tree/signal/src/max_abs.cyclo ./MicroTFLib/tf-tree/signal/src/max_abs.d ./MicroTFLib/tf-tree/signal/src/max_abs.o ./MicroTFLib/tf-tree/signal/src/max_abs.su ./MicroTFLib/tf-tree/signal/src/msb_32.cyclo ./MicroTFLib/tf-tree/signal/src/msb_32.d ./MicroTFLib/tf-tree/signal/src/msb_32.o ./MicroTFLib/tf-tree/signal/src/msb_32.su ./MicroTFLib/tf-tree/signal/src/msb_64.cyclo ./MicroTFLib/tf-tree/signal/src/msb_64.d ./MicroTFLib/tf-tree/signal/src/msb_64.o ./MicroTFLib/tf-tree/signal/src/msb_64.su ./MicroTFLib/tf-tree/signal/src/overlap_add.cyclo ./MicroTFLib/tf-tree/signal/src/overlap_add.d ./MicroTFLib/tf-tree/signal/src/overlap_add.o ./MicroTFLib/tf-tree/signal/src/overlap_add.su ./MicroTFLib/tf-tree/signal/src/pcan_argc_fixed.cyclo ./MicroTFLib/tf-tree/signal/src/pcan_argc_fixed.d ./MicroTFLib/tf-tree/signal/src/pcan_argc_fixed.o ./MicroTFLib/tf-tree/signal/src/pcan_argc_fixed.su ./MicroTFLib/tf-tree/signal/src/rfft_float.cyclo ./MicroTFLib/tf-tree/signal/src/rfft_float.d ./MicroTFLib/tf-tree/signal/src/rfft_float.o ./MicroTFLib/tf-tree/signal/src/rfft_float.su ./MicroTFLib/tf-tree/signal/src/rfft_int16.cyclo ./MicroTFLib/tf-tree/signal/src/rfft_int16.d ./MicroTFLib/tf-tree/signal/src/rfft_int16.o ./MicroTFLib/tf-tree/signal/src/rfft_int16.su ./MicroTFLib/tf-tree/signal/src/rfft_int32.cyclo ./MicroTFLib/tf-tree/signal/src/rfft_int32.d ./MicroTFLib/tf-tree/signal/src/rfft_int32.o ./MicroTFLib/tf-tree/signal/src/rfft_int32.su ./MicroTFLib/tf-tree/signal/src/square_root_32.cyclo ./MicroTFLib/tf-tree/signal/src/square_root_32.d ./MicroTFLib/tf-tree/signal/src/square_root_32.o ./MicroTFLib/tf-tree/signal/src/square_root_32.su ./MicroTFLib/tf-tree/signal/src/square_root_64.cyclo ./MicroTFLib/tf-tree/signal/src/square_root_64.d ./MicroTFLib/tf-tree/signal/src/square_root_64.o ./MicroTFLib/tf-tree/signal/src/square_root_64.su ./MicroTFLib/tf-tree/signal/src/window.cyclo ./MicroTFLib/tf-tree/signal/src/window.d ./MicroTFLib/tf-tree/signal/src/window.o ./MicroTFLib/tf-tree/signal/src/window.su

.PHONY: clean-MicroTFLib-2f-tf-2d-tree-2f-signal-2f-src

