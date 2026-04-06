################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../MicroTFLib/tf-tree/third_party/kissfft/tools/kiss_fftr.c 

C_DEPS += \
./MicroTFLib/tf-tree/third_party/kissfft/tools/kiss_fftr.d 

OBJS += \
./MicroTFLib/tf-tree/third_party/kissfft/tools/kiss_fftr.o 


# Each subdirectory must supply rules for building sources it contributes
MicroTFLib/tf-tree/third_party/kissfft/tools/%.o MicroTFLib/tf-tree/third_party/kissfft/tools/%.su MicroTFLib/tf-tree/third_party/kissfft/tools/%.cyclo: ../MicroTFLib/tf-tree/third_party/kissfft/tools/%.c MicroTFLib/tf-tree/third_party/kissfft/tools/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F767xx -c -I../Core/Inc -I../Drivers/STM32F7xx_HAL_Driver/Inc -I../Drivers/STM32F7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F7xx/Include -I../Drivers/CMSIS/Include -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-MicroTFLib-2f-tf-2d-tree-2f-third_party-2f-kissfft-2f-tools

clean-MicroTFLib-2f-tf-2d-tree-2f-third_party-2f-kissfft-2f-tools:
	-$(RM) ./MicroTFLib/tf-tree/third_party/kissfft/tools/kiss_fftr.cyclo ./MicroTFLib/tf-tree/third_party/kissfft/tools/kiss_fftr.d ./MicroTFLib/tf-tree/third_party/kissfft/tools/kiss_fftr.o ./MicroTFLib/tf-tree/third_party/kissfft/tools/kiss_fftr.su

.PHONY: clean-MicroTFLib-2f-tf-2d-tree-2f-third_party-2f-kissfft-2f-tools

