@echo off
rem Start Rina-Chan Board and open it in the browser (press Ctrl+C in this window to quit).
rem Prefers a uv-managed Python, then python.org / Store Python (see find-python.bat).
cd /d "%~dp0"
call "%~dp0find-python.bat" || (pause & exit /b 1)
"%PY%" -m rinari %*
if errorlevel 1 pause
