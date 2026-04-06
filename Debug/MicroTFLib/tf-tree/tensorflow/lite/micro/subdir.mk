################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
CC_SRCS += \
../MicroTFLib/tf-tree/tensorflow/lite/micro/flatbuffer_utils.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/hexdump.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/memory_helpers.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocation_info.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocator.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/micro_context.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_context.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_graph.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/micro_log.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/micro_op_resolver.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/micro_profiler.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/micro_resource_variable.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/micro_utils.cc \
../MicroTFLib/tf-tree/tensorflow/lite/micro/recording_micro_allocator.cc 

CC_DEPS += \
./MicroTFLib/tf-tree/tensorflow/lite/micro/flatbuffer_utils.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/hexdump.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/memory_helpers.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocation_info.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocator.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_context.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_context.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_graph.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_log.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_op_resolver.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_profiler.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_resource_variable.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_utils.d \
./MicroTFLib/tf-tree/tensorflow/lite/micro/recording_micro_allocator.d 

OBJS += \
./MicroTFLib/tf-tree/tensorflow/lite/micro/flatbuffer_utils.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/hexdump.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/memory_helpers.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocation_info.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocator.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_context.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_context.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_graph.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_log.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_op_resolver.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_profiler.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_resource_variable.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_utils.o \
./MicroTFLib/tf-tree/tensorflow/lite/micro/recording_micro_allocator.o 


# Each subdirectory must supply rules for building sources it contributes
MicroTFLib/tf-tree/tensorflow/lite/micro/%.o MicroTFLib/tf-tree/tensorflow/lite/micro/%.su MicroTFLib/tf-tree/tensorflow/lite/micro/%.cyclo: ../MicroTFLib/tf-tree/tensorflow/lite/micro/%.cc MicroTFLib/tf-tree/tensorflow/lite/micro/subdir.mk
	arm-none-eabi-g++ "$<" -mcpu=cortex-m7 -std=gnu++14 -g3 -DDEBUG -DUSE_HAL_DRIVER -DSTM32F767xx -DTF_LITE_STATIC_MEMORY -c -I../Core/Inc -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft/tools" -I../Drivers/STM32F7xx_HAL_Driver/Inc -I../Drivers/STM32F7xx_HAL_Driver/Inc/Legacy -I../Drivers/CMSIS/Device/ST/STM32F7xx/Include -I../Drivers/CMSIS/Include -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/tensorflow/lite/micro" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/flatbuffers/include" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/gemmlowp" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/kissfft" -I"/home/santourh/STM32CubeIDE/workspace_1.18.1/tfl-micro-stm32f7/MicroTFLib/tf-tree/third_party/ruy" -O0 -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti -fno-use-cxa-atexit -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-lite-2f-micro

clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-lite-2f-micro:
	-$(RM) ./MicroTFLib/tf-tree/tensorflow/lite/micro/flatbuffer_utils.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/flatbuffer_utils.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/flatbuffer_utils.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/flatbuffer_utils.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/hexdump.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/hexdump.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/hexdump.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/hexdump.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/memory_helpers.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/memory_helpers.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/memory_helpers.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/memory_helpers.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocation_info.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocation_info.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocation_info.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocation_info.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocator.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocator.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocator.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_allocator.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_context.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_context.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_context.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_context.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_context.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_context.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_context.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_context.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_graph.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_graph.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_graph.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_interpreter_graph.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_log.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_log.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_log.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_log.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_op_resolver.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_op_resolver.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_op_resolver.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_op_resolver.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_profiler.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_profiler.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_profiler.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_profiler.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_resource_variable.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_resource_variable.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_resource_variable.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_resource_variable.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_utils.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_utils.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_utils.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/micro_utils.su ./MicroTFLib/tf-tree/tensorflow/lite/micro/recording_micro_allocator.cyclo ./MicroTFLib/tf-tree/tensorflow/lite/micro/recording_micro_allocator.d ./MicroTFLib/tf-tree/tensorflow/lite/micro/recording_micro_allocator.o ./MicroTFLib/tf-tree/tensorflow/lite/micro/recording_micro_allocator.su

.PHONY: clean-MicroTFLib-2f-tf-2d-tree-2f-tensorflow-2f-lite-2f-micro

