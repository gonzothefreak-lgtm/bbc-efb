@echo off
setlocal EnableExtensions DisableDelayedExpansion
pushd "%~dp0" || exit /b 1

set "BBC_CHECK_ONLY="
if /i "%~1"=="--check" set "BBC_CHECK_ONLY=1"
set "BBC_PYTHON=%LOCALAPPDATA%\Python\pythoncore-3.12-64\python.exe"
if not exist "%BBC_PYTHON%" set "BBC_PYTHON=%USERPROFILE%\AppData\Local\Python\pythoncore-3.12-64\python.exe"
set "BBC_DEPS=%CD%\.concept-deps-py312"
set "PYTHONPATH=%CD%;%BBC_DEPS%"

if not exist "%BBC_PYTHON%" (
    echo Could not find Python 3.12 at "%BBC_PYTHON%".
    goto :failed
)
if not exist "%BBC_DEPS%\PyInstaller\__main__.py" (
    echo Could not find the workspace PyInstaller files in "%BBC_DEPS%".
    goto :failed
)
for %%F in (
    "windows_package\launch_efb.py"
    "bbc_efb\assets\recorder-corner-icon.png"
    "bbc_efb\assets\aircraft-artwork-placeholder.png"
    "%BBC_DEPS%\PySide6\plugins\platforms\qwindows.dll"
) do (
    if not exist "%%~F" (
        echo Could not find "%%~F".
        goto :failed
    )
)

echo Checking the BBC EFB launcher, dependencies and artwork...
"%BBC_PYTHON%" -B "windows_package\launch_efb.py" --help >nul
if errorlevel 1 goto :failed
"%BBC_PYTHON%" -B -m PyInstaller --version
if errorlevel 1 goto :failed
if defined BBC_CHECK_ONLY (
    echo Preflight passed. No package was built.
    popd
    exit /b 0
)

rem Use a fresh output and work folder for every build.
set "BBC_BUILD_NUMBER=1"
:choose_folder
set "BBC_BUILD_ID=C0.1-%BBC_BUILD_NUMBER%"
if not exist "dist\%BBC_BUILD_ID%" if not exist "build\%BBC_BUILD_ID%" goto :build
set /a BBC_BUILD_NUMBER+=1 >nul
goto :choose_folder

:build
echo Building BBC EFB into dist\%BBC_BUILD_ID%...
"%BBC_PYTHON%" -B -m PyInstaller ^
    --name "BBC EFB" --onedir --windowed --noupx ^
    --distpath "dist\%BBC_BUILD_ID%" ^
    --workpath "build\%BBC_BUILD_ID%\work" ^
    --specpath "build\%BBC_BUILD_ID%" ^
    --paths "%CD%" ^
    --exclude-module bbc_core.simulated ^
    --add-data "%CD%\bbc_efb\assets\recorder-corner-icon.png:bbc_efb/assets" ^
    --add-data "%CD%\bbc_efb\assets\aircraft-artwork-placeholder.png:bbc_efb/assets" ^
    "windows_package\launch_efb.py"
if errorlevel 1 goto :failed
set "BBC_OUTPUT=dist\%BBC_BUILD_ID%\BBC EFB"
for %%F in (
    "%BBC_OUTPUT%\BBC EFB.exe"
    "%BBC_OUTPUT%\_internal\bbc_efb\assets\recorder-corner-icon.png"
    "%BBC_OUTPUT%\_internal\bbc_efb\assets\aircraft-artwork-placeholder.png"
    "%BBC_OUTPUT%\_internal\PySide6\plugins\platforms\qwindows.dll"
) do (
    if not exist "%%~F" (
        echo Missing package file "%%~F".
        goto :failed
    )
)

echo.
echo Build ready: "%CD%\%BBC_OUTPUT%\BBC EFB.exe"
echo Keep the BBC EFB folder together when moving or copying it.
popd
pause
exit /b 0

:failed
echo.
echo Build or preflight failed. See the message above.
popd
if not defined BBC_CHECK_ONLY pause
exit /b 1
