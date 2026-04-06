################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
S_SRCS += \
../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Startup/startup_stm32f767zitx.s 

S_DEPS += \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Startup/startup_stm32f767zitx.d 

OBJS += \
./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Startup/startup_stm32f767zitx.o 


# Each subdirectory must supply rules for building sources it contributes
MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Startup/%.o: ../MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Startup/%.s MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Startup/subdir.mk
	arm-none-eabi-gcc -mcpu=cortex-m7 -g3 -DDEBUG -c -x assembler-with-cpp -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@" "$<"

clean: clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-lite-2f-micro-2f-Core-2f-Startup

clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-lite-2f-micro-2f-Core-2f-Startup:
	-$(RM) ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Startup/startup_stm32f767zitx.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/Core/Startup/startup_stm32f767zitx.o

.PHONY: clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-lite-2f-micro-2f-Core-2f-Startup

