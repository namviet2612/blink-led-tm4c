cmake_minimum_required(VERSION 3.13)
project(blink_led C ASM)

#set(CMAKE_TOOLCHAIN_FILE ${CMAKE_SOURCE_DIR}/toolchain-arm-none-eabi.cmake)
message(STATUS "The value of CMAKE_TOOLCHAIN_FILE is: ${CMAKE_TOOLCHAIN_FILE}")

add_executable(tm4c123.elf
    src/main.c
    src/startup_gcc.c
    ${CMAKE_SOURCE_DIR}/../lib/ti/driverlib/sysctl.c
    ${CMAKE_SOURCE_DIR}/../lib/ti/driverlib/gpio.c
    ${CMAKE_SOURCE_DIR}/../lib/ti/driverlib/interrupt.c
    ${CMAKE_SOURCE_DIR}/../lib/ti/driverlib/cpu.c
)

target_include_directories(tm4c123.elf PRIVATE
    ${CMAKE_SOURCE_DIR}/../lib/ti
)