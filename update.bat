@echo off
REM Обновление Addu 152-FZ Toolkit
REM Двойной клик по этому файлу — скачиваются последние изменения с GitHub.

cd /d "%~dp0"

echo.
echo === Addu 152-FZ Toolkit: обновление ===
echo.

where git >nul 2>nul
if errorlevel 1 (
    echo ОШИБКА: Git не установлен.
    echo.
    echo Скачай и установи Git for Windows со стандартными настройками:
    echo   https://git-scm.com/download/win
    echo.
    echo После установки запусти этот файл заново.
    echo.
    pause
    exit /b 1
)

if not exist ".git" (
    echo ОШИБКА: эта папка не подключена к GitHub.
    echo.
    echo Возможно, ты распаковал toolkit из ZIP-архива вместо клонирования.
    echo Для автоматических обновлений папка должна быть клонирована через git.
    echo.
    echo Что сделать:
    echo   1. Закрой это окно.
    echo   2. Удали текущую папку C:\addu\addu-152fz-toolkit
    echo   3. Открой PowerShell и выполни:
    echo        cd C:\addu
    echo        git clone https://github.com/StanislavKlodt/addu-152fz-toolkit.git
    echo   4. Запусти update.bat из новой папки.
    echo.
    pause
    exit /b 1
)

echo Проверяю обновления...
git fetch origin main
git pull origin main

echo.
echo === Готово ===
echo.
echo Если Claude Code сейчас открыт — закрой его и открой заново,
echo чтобы новые версии skill'ов подцепились.
echo.
pause
