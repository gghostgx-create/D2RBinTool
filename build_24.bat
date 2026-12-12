@echo off
setlocal
cd /d "%~dp0"
if not exist build_24 mkdir build_24
cl.exe /nologo /std:c++17 /EHsc /O2 /W3 ^
    /Fe:build_24\d2datatables.exe /Fo:build_24\ ^
    src_24\main.cpp src_24\excel_engine.cpp src_24\tables.cpp src_24\idx_defaults.cpp src_24\calc_compiler.cpp src_24\decompiler.cpp /I src_24
if errorlevel 1 exit /b 1
echo Built build_24\d2datatables.exe
