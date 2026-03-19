@echo off
chcp 65001 >nul
echo ========================================
echo Building VideoDownloader.exe - Enhanced Edition
echo ========================================
echo.

REM Удаляем старые сборки
if exist "build" rmdir /S /Q "build"
if exist "dist" rmdir /S /Q "dist"
if exist "*.spec" del /Q *.spec

echo Cleaning old builds... Done
echo.

REM Устанавливаем/обновляем зависимости
echo Installing dependencies...
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python -m pip install --upgrade pyinstaller
echo.

echo Building with PyInstaller...
echo.

REM Получаем путь к Python для правильной сборки
for /f "tokens=*" %%i in ('python -c "import sys; print(sys.base_prefix)"') do set PYTHON_PATH=%%i
echo Python path: %PYTHON_PATH%
echo.

REM Собираем с улучшенными настройками
python -m PyInstaller --windowed ^
    --name "VideoDownloader" ^
    --add-data "themes.py;." ^
    --hidden-import=tkinterdnd2 ^
    --hidden-import=tkinterdnd2.TkinterDnD ^
    --hidden-import=PIL ^
    --hidden-import=PIL.Image ^
    --hidden-import=PIL.ImageTk ^
    --hidden-import=PIL.ImageDraw ^
    --hidden-import=yt_dlp ^
    --hidden-import=plyer ^
    --hidden-import=plyer.platforms.win.notification ^
    --hidden-import=pystray ^
    --hidden-import=pystray._win32 ^
    --hidden-import=schedule ^
    --hidden-import=sqlite3 ^
    --hidden-import=multiprocessing ^
    --collect-all tkinterdnd2 ^
    --collect-all plyer ^
    --collect-all pystray ^
    --collect-submodules PIL ^
    --collect-submodules yt_dlp ^
    --noupx ^
    --clean ^
    main.py

echo.
if exist "dist\VideoDownloader\VideoDownloader.exe" (
    echo ========================================
    echo Build successful!
    echo ========================================
    echo.
    echo EXE location: dist\VideoDownloader\VideoDownloader.exe
    echo.
    echo You can now run: dist\VideoDownloader\VideoDownloader.exe
    echo.
    echo NOTE: Распространяйте всю папку dist\VideoDownloader\
    echo.
    echo ========================================
    echo TROUBLESHOOTING:
    echo ========================================
    echo Если при запуске возникает ошибка "Failed to load Python DLL":
    echo 1. Установите Visual C++ Redistributable 2015-2022:
    echo    https://aka.ms/vs/17/release/vc_redist.x64.exe
    echo 2. Перезагрузите компьютер
    echo 3. Запустите сборку заново
    echo.
) else (
    echo ========================================
    echo Build failed!
    echo ========================================
    echo Please check the error messages above
    echo.
    echo Common solutions:
    echo 1. Make sure Python is in PATH
    echo 2. Try: pip install --upgrade pyinstaller
    echo 3. Run as Administrator
)

pause
