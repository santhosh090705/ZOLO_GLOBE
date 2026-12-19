@echo off
setlocal
cd /d "%~dp0"
where npm.cmd >nul 2>&1
if errorlevel 1 (
  echo Install Node.js LTS with npm, then run START.bat again.
  goto failed
)
if not exist "node_modules\.bin\next.cmd" (
  call npm.cmd ci
  if errorlevel 1 goto failed
)
echo Open the Local URL printed by Next.js in your browser.
call npm.cmd run dev -- --hostname 127.0.0.1
if errorlevel 1 goto failed
exit /b 0
:failed
pause
exit /b 1
