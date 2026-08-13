@echo off
chcp 65001 >nul
title Проверка каталога из сети
powershell -ExecutionPolicy Bypass -NoProfile -File "%~dp0ПРОВЕРКА_КАТАЛОГА_СЕТЬ.ps1"
echo.
pause