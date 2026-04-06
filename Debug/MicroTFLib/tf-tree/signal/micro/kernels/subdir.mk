################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
CC_SRCS += \
../MicroTFLib/tf-tree/signal/micro/kernels/delay.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/energy.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_common.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_kernel.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/filter_bank.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_log.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_spectral_subtraction.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root_common.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/framer.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/irfft.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/overlap_add.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/pcan.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/rfft.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/stacker.cc \
../MicroTFLib/tf-tree/signal/micro/kernels/window.cc 

CC_DEPS += \
./MicroTFLib/tf-tree/signal/micro/kernels/delay.d \
./MicroTFLib/tf-tree/signal/micro/kernels/energy.d \
./MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_common.d \
./MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_kernel.d \
./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank.d \
./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_log.d \
./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_spectral_subtraction.d \
./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root.d \
./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root_common.d \
./MicroTFLib/tf-tree/signal/micro/kernels/framer.d \
./MicroTFLib/tf-tree/signal/micro/kernels/irfft.d \
./MicroTFLib/tf-tree/signal/micro/kernels/overlap_add.d \
./MicroTFLib/tf-tree/signal/micro/kernels/pcan.d \
./MicroTFLib/tf-tree/signal/micro/kernels/rfft.d \
./MicroTFLib/tf-tree/signal/micro/kernels/stacker.d \
./MicroTFLib/tf-tree/signal/micro/kernels/window.d 

OBJS += \
./MicroTFLib/tf-tree/signal/micro/kernels/delay.o \
./MicroTFLib/tf-tree/signal/micro/kernels/energy.o \
./MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_common.o \
./MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_kernel.o \
./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank.o \
./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_log.o \
./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_spectral_subtraction.o \
./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root.o \
./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root_common.o \
./MicroTFLib/tf-tree/signal/micro/kernels/framer.o \
./MicroTFLib/tf-tree/signal/micro/kernels/irfft.o \
./MicroTFLib/tf-tree/signal/micro/kernels/overlap_add.o \
./MicroTFLib/tf-tree/signal/micro/kernels/pcan.o \
./MicroTFLib/tf-tree/signal/micro/kernels/rfft.o \
./MicroTFLib/tf-tree/signal/micro/kernels/stacker.o \
./MicroTFLib/tf-tree/signal/micro/kernels/window.o 


# Each subdirectory must supply rules for building sources it contributes
MicroTFLib/tf-tree/signal/micro/kernels/%.o MicroTFLib/tf-tree/signal/micro/kernels/%.su MicroTFLib/tf-tree/signal/micro/kernels/%.cyclo: ../MicroTFLib/tf-tree/signal/micro/kernels/%.cc MicroTFLib/tf-tree/signal/micro/kernels/subdir.mk
	arm-none-eabi-g++ "$<" -mcpu=cortex-m7 -std=gnu++14 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F767xx -DDTF_LITE_STATIC_MEMORY -c -I../Core/Inc -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft/tools" -I../Drivers/STM32F7xx_HAL_Driver/Inc -I../Drivers/STM32F7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F7xx/Include -I../Drivers/CMSIS/Include -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite/micro" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/flatbuffers/include" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/gemmlowp" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/ruy" -O0 -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti -fno-use-cxa-atexit -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-MicroTFLib-2f-tf-2d-tree-2f-signal-2f-micro-2f-kernels

clean-MicroTFLib-2f-tf-2d-tree-2f-signal-2f-micro-2f-kernels:
	-$(RM) ./MicroTFLib/tf-tree/signal/micro/kernels/delay.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/delay.d ./MicroTFLib/tf-tree/signal/micro/kernels/delay.o ./MicroTFLib/tf-tree/signal/micro/kernels/delay.su ./MicroTFLib/tf-tree/signal/micro/kernels/energy.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/energy.d ./MicroTFLib/tf-tree/signal/micro/kernels/energy.o ./MicroTFLib/tf-tree/signal/micro/kernels/energy.su ./MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_common.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_common.d ./MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_common.o ./MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_common.su ./MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_kernel.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_kernel.d ./MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_kernel.o ./MicroTFLib/tf-tree/signal/micro/kernels/fft_auto_scale_kernel.su ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank.d ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank.o ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank.su ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_log.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_log.d ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_log.o ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_log.su ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_spectral_subtraction.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_spectral_subtraction.d ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_spectral_subtraction.o ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_spectral_subtraction.su ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root.d ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root.o ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root.su ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root_common.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root_common.d ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root_common.o ./MicroTFLib/tf-tree/signal/micro/kernels/filter_bank_square_root_common.su ./MicroTFLib/tf-tree/signal/micro/kernels/framer.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/framer.d ./MicroTFLib/tf-tree/signal/micro/kernels/framer.o ./MicroTFLib/tf-tree/signal/micro/kernels/framer.su ./MicroTFLib/tf-tree/signal/micro/kernels/irfft.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/irfft.d ./MicroTFLib/tf-tree/signal/micro/kernels/irfft.o ./MicroTFLib/tf-tree/signal/micro/kernels/irfft.su ./MicroTFLib/tf-tree/signal/micro/kernels/overlap_add.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/overlap_add.d ./MicroTFLib/tf-tree/signal/micro/kernels/overlap_add.o ./MicroTFLib/tf-tree/signal/micro/kernels/overlap_add.su ./MicroTFLib/tf-tree/signal/micro/kernels/pcan.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/pcan.d ./MicroTFLib/tf-tree/signal/micro/kernels/pcan.o ./MicroTFLib/tf-tree/signal/micro/kernels/pcan.su ./MicroTFLib/tf-tree/signal/micro/kernels/rfft.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/rfft.d ./MicroTFLib/tf-tree/signal/micro/kernels/rfft.o ./MicroTFLib/tf-tree/signal/micro/kernels/rfft.su ./MicroTFLib/tf-tree/signal/micro/kernels/stacker.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/stacker.d ./MicroTFLib/tf-tree/signal/micro/kernels/stacker.o ./MicroTFLib/tf-tree/signal/micro/kernels/stacker.su ./MicroTFLib/tf-tree/signal/micro/kernels/window.cyclo ./MicroTFLib/tf-tree/signal/micro/kernels/window.d ./MicroTFLib/tf-tree/signal/micro/kernels/window.o ./MicroTFLib/tf-tree/signal/micro/kernels/window.su

.PHONY: clean-MicroTFLib-2f-tf-2d-tree-2f-signal-2f-micro-2f-kernels

