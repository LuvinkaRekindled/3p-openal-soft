@echo off
rem Builds OpenAL Soft (Release, x64) the way the package in this repository was built.
rem Usage: build.bat <openal-soft source folder> <build folder>
rem The DLL records only the file name of its PDB (/PDBALTPATH). Source paths can still appear inside it, so build from a folder whose name you do not mind publishing.
setlocal
if "%~2"=="" (echo Usage: build.bat ^<source folder^> ^<build folder^> & exit /b 1)
set VS=C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools
if not exist "%VS%" set VS=C:\Program Files\Microsoft Visual Studio\2022\Community
call "%VS%\VC\Auxiliary\Build\vcvars64.bat" >nul
set PATH=%VS%\Common7\IDE\CommonExtensions\Microsoft\CMake\CMake\bin;%VS%\Common7\IDE\CommonExtensions\Microsoft\CMake\Ninja;%PATH%
cmake -S "%~1" -B "%~2" -G "Ninja Multi-Config" -DCMAKE_BUILD_TYPE=Release -DALSOFT_UTILS=OFF -DALSOFT_NO_CONFIG_UTIL=ON -DALSOFT_EXAMPLES=OFF -DALSOFT_TESTS=OFF "-DCMAKE_SHARED_LINKER_FLAGS=/DEBUG:FULL /PDBALTPATH:%%_PDB%%" || exit /b 1
cmake --build "%~2" --config Release || exit /b 1
echo BUILD_OK
