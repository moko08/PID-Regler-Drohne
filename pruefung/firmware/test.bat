@echo off
rem Baut den Firmware-Test am PC und laesst ihn fuer beide Lagerungen laufen. Braucht die Visual Studio Build Tools (C++).
setlocal
for /f "usebackq delims=" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set VS=%%i
if not defined VS echo Visual Studio Build Tools nicht gefunden& exit /b 1
call "%VS%\VC\Auxiliary\Build\vcvars64.bat" >nul 2>nul
cd /d "%~dp0"
if not exist build mkdir build
rem Name, Lagerung, Schub (K) und Kippen (KIPP) je Traegheit
call :lauf Kugel         1 629 110 || exit /b 1
call :lauf Gimbal_Rollen 2 534 131 || exit /b 1
call :lauf Gimbal_Nicken 2 488 120 || exit /b 1
echo Alles gut.
exit /b 0

:lauf
echo.
echo ===== %1
cl /nologo /std:c++20 /utf-8 /EHsc /O2 /W3 /wd4244 /wd4305 /wd4267 /D_CRT_SECURE_NO_WARNINGS /D_USE_MATH_DEFINES /DLAGERUNG=%2 /DMODELL_K=%3 /DMODELL_KIPP=%4 /Imock /I. /I..\..\firmware\include test.cpp /Fobuild\%1.obj /Febuild\%1.exe >build\%1.log || (type build\%1.log & exit /b 1)
cd build
.\%1.exe
set F=%errorlevel%
cd ..
exit /b %F%
