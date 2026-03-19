@echo off
chcp 65001 >nul
echo ========================================
echo Building VideoDownloader.exe using SPEC file
echo (More reliable build method)
echo ========================================
echo.

REM Удаляем старые сборки
if exist "build" rmdir /S /Q "build"
if exist "dist" rmdir /S /Q "dist"

echo Cleaning old builds... Done
echo.

REM Устанавливаем/обновляем зависимости
echo Installing dependencies...
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python -m pip install --upgrade pyinstaller
echo.

echo Building with spec file...
echo.

REM Сборка через spec файл
python -m PyInstaller --clean VideoDownloader.spec

echo.
if exist "dist\VideoDownloader\VideoDownloader.exe" (
    echo ========================================
    echo BUILD SUCCESSFUL!
    echo ========================================
    echo.
    echo EXE location: dist\VideoDownloader\VideoDownloader.exe
    echo.
    echo IMPORTANT: Распространяйте ВСЮ папку dist\VideoDownloader\
    echo.
) else (
    echo ========================================
    echo Build failed!
    echo ========================================
    echo.
    echo Try alternative solutions:
    echo 1. Run: pip uninstall pyinstaller ^&^& pip install pyinstaller
    echo 2. Install Visual C++ Build Tools
    echo 3. Run as Administrator
)

pause
