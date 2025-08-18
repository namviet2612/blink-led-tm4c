@echo off
SET PROJECT_ROOT=D:\Projects
SET PROJECT_NAME=blink_led
SET PROJECT_PATH="%PROJECT_ROOT%\%PROJECT_NAME%"
echo Project path: %PROJECT_PATH%
SET COMPILER_PATH="%PROJECT_ROOT%\tools\gcc\14_3_rel1\bin"
echo Build option: %1
echo Creating build directory...
if exist build (
    echo Build directory already exists. Deleting it...
    rmdir /s /q build
) else (
    echo Build directory does not exist. Creating a new one...
)
mkdir build
cd build
echo Build directory created successfully.
cmake -G "Ninja" -DCMAKE_TOOLCHAIN_FILE="%PROJECT_PATH%\toolchain-arm-none-eabi.cmake" -DCMAKE_C_COMPILER="%COMPILER_PATH%\arm-none-eabi-gcc.exe" -DCMAKE_ASM_COMPILER="%COMPILER_PATH%\arm-none-eabi-gcc.exe"  ..
if %ERRORLEVEL% neq 0 (
    echo CMake configuration failed. Please check the output for errors.
    call :goToPreviousDir
    exit /b %ERRORLEVEL%
)
cmake --build .
if %ERRORLEVEL% neq 0 (
    echo Build failed. Please check the output for errors.
    call :goToPreviousDir
    exit /b %ERRORLEVEL%
)
echo Build completed successfully.
call :goToPreviousDir
exit /b

:goToPreviousDir
echo Going back to the previous directory...
cd ..
