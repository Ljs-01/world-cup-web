@echo off
chcp 65001 >nul
title 2026 Football Prediction Platform
cd /d "%~dp0"
setlocal enabledelayedexpansion

echo ========================================
echo   2026 Football Prediction Platform
echo ========================================
echo.

echo [Pre] Cleaning residual processes...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0cleanup.ps1"
echo.

echo [1/4] Checking Docker availability...
docker ps >nul 2>&1
if %ERRORLEVEL% equ 0 (
    echo   Docker already running.
    goto :docker_start_services
)

echo   Docker not running, attempting to start Docker Desktop...
set DOCKER_PATH=
if exist "C:\Program Files\Docker\Docker\Docker Desktop.exe" (
    set "DOCKER_PATH=C:\Program Files\Docker\Docker\Docker Desktop.exe"
) else if exist "C:\Program Files (x86)\Docker\Docker\Docker Desktop.exe" (
    set "DOCKER_PATH=C:\Program Files (x86)\Docker\Docker\Docker Desktop.exe"
) else if exist "%LOCALAPPDATA%\Docker\Docker Desktop.exe" (
    set "DOCKER_PATH=%LOCALAPPDATA%\Docker\Docker Desktop.exe"
)

if "!DOCKER_PATH!"=="" (
    echo   Docker Desktop not found, switching to local mode...
    goto :local_start
)

echo   Starting Docker Desktop...
start "" "!DOCKER_PATH!"
echo   Waiting for Docker daemon to be ready (max 120 seconds)...
set /a wait_count=0
:docker_wait
timeout /t 5 /nobreak >nul
set /a wait_count+=5
docker ps >nul 2>&1
if !ERRORLEVEL! equ 0 (
    echo   Docker daemon is ready after !wait_count! seconds.
    goto :docker_start_services
)
if !wait_count! geq 120 (
    echo   Docker startup timeout, switching to local mode...
    goto :local_start
)
echo   Waited !wait_count! seconds...
goto :docker_wait

:docker_start_services
echo [2/4] Starting Docker services...
docker compose up -d
if !ERRORLEVEL! equ 0 (
    echo   Docker services started successfully.
    set DOCKER_OK=1
) else (
    echo   Docker service startup failed, switching to local mode...
    set DOCKER_OK=0
    goto :local_start
)

echo [3/4] Waiting for services to be ready...
set /a count=0
:waitloop
timeout /t 3 /nobreak >nul
set /a count+=3
powershell -NoProfile -Command "try { $r = Invoke-WebRequest -Uri 'http://localhost' -UseBasicParsing -TimeoutSec 5; exit 0 } catch { exit 1 }" >nul 2>&1
if !ERRORLEVEL! equ 0 goto :ready
if !count! geq 120 (
    echo   Timeout reached, opening browser anyway...
    goto :open
)
echo   Waited !count! seconds...
goto :waitloop

:ready
echo [4/4] Services ready, opening browser...
start http://localhost
goto :done

:open
echo [4/4] Opening browser...
start http://localhost
goto :done

:local_start
echo.
echo   ============================================
echo   WARNING: Running in local mode!
echo   Make sure MySQL (port 3306) and Redis (port 6379) are running locally.
echo   If not, please start Docker Desktop manually and re-run this script.
echo   ============================================
echo.
echo [2/4] Starting backend (Spring Boot)...
start "Football-Backend" cmd /c "cd /d %~dp0backend && mvn spring-boot:run > %~dp0backend.log 2>&1"
echo   Backend starting...

echo [3/4] Starting frontend (Vite)...
start "Football-Frontend" cmd /c "cd /d %~dp0frontend && npm run dev > %~dp0frontend.log 2>&1"
echo   Frontend starting...

echo   Waiting for frontend (max 60 seconds)...
set /a count=0
:local_wait
timeout /t 3 /nobreak >nul
set /a count+=3
powershell -NoProfile -Command "try { $r = Invoke-WebRequest -Uri 'http://localhost:5173' -UseBasicParsing -TimeoutSec 5; exit 0 } catch { exit 1 }" >nul 2>&1
if !ERRORLEVEL! equ 0 (
    echo   Frontend is ready after !count! seconds.
    goto :open_local
)
if !count! geq 60 (
    echo   Timeout, check backend.log and frontend.log for errors.
    goto :open_local
)
echo   Waited !count! seconds...
goto :local_wait

:open_local
echo [4/4] Opening browser...
start http://localhost:5173
goto :done

:done
echo.
echo ========================================
echo   Platform started!
if "%DOCKER_OK%"=="1" (
    echo   Web:    http://localhost
    echo   API:    http://localhost:8080
) else (
    echo   Web:    http://localhost:5173
    echo   API:    http://localhost:8080
)
echo   Close this window to stop all services.
echo ========================================
pause

echo.
echo Stopping all services...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0cleanup.ps1"
docker compose down >nul 2>&1
echo Stopped.
exit