@echo off
title Cleanup
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0cleanup.ps1"
timeout /t 2 >nul
exit /b 0