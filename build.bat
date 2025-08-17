@echo off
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
cmake -G "Ninja" -DCMAKE_TOOLCHAIN_FILE="D:\Projects\blink_led\toolchain-arm-none-eabi.cmake" ..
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
