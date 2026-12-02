@echo off
chcp 65001 >nul
title Запуск сайту — Кіцмань (порт 8080)
cd /d "%~dp0"

set "PY_CMD="
where python >nul 2>nul && set "PY_CMD=python"
if "%PY_CMD%"=="" (
    where py >nul 2>nul && set "PY_CMD=py"
)

if "%PY_CMD%"=="" (
    echo [Помилка] Не знайдено Python для запуску локального вебсервера.
    echo Встановіть Python з https://www.python.org/ та спробуйте ще раз.
    pause
    exit /b 1
)

echo Запуск вебсайту на http://localhost:8080 ...
echo Щоб зупинити сервер, натисніть Ctrl+C або закрийте це вікно.
echo.

start /b "" cmd /c "timeout /t 1 /nobreak >nul & start "" "http://localhost:8080""
%PY_CMD% -m http.server 8080
