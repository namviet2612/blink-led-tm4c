set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)

set(CMAKE_C_COMPILER "D:/Projects/gcc/14_3_rel1/bin/arm-none-eabi-gcc.exe")
set(CMAKE_ASM_COMPILER "D:/Projects/gcc/14_3_rel1/bin/arm-none-eabi-gcc.exe")

set(CMAKE_C_FLAGS "-mcpu=cortex-m4 -mthumb -Wall -O2 -ffreestanding -Dgcc")
set(CMAKE_EXE_LINKER_FLAGS "-T${CMAKE_SOURCE_DIR}/src/project.ld -nostartfiles")

set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)