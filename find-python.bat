@echo off
rem Sets PY (python.exe) and PYW (pythonw.exe) to full paths, for start.bat / restart.bat.
rem 1) a uv-managed Python ("uv python find --managed-python"), 2) a working "python" on PATH
rem (python.org / Store), 3) any other Python that uv can find.
rem uv's shims in %USERPROFILE%\.local\bin are blocked by Smart App Control, so the real exe is used.
set "PY="
set "PYW="
for /f "delims=" %%i in ('uv python find --managed-python 2^>nul') do set "PY=%%i"
rem if uv's python.exe cannot run (e.g. blocked), fall through to the next candidate
if defined PY "%PY%" -c "" >nul 2>&1 || set "PY="
if not defined PY for /f "tokens=1* delims=|" %%a in ('python -c "import sys;print('ok|'+sys.executable)" 2^>nul') do if "%%a"=="ok" set "PY=%%b"
if not defined PY for /f "delims=" %%i in ('uv python find 2^>nul') do set "PY=%%i"
if not defined PY (
  echo Python 3.9+ was not found. Install it with: uv python install  ^(or from python.org^)
  exit /b 1
)
for %%f in ("%PY%") do set "PYW=%%~dpfpythonw.exe"
if not exist "%PYW%" set "PYW=%PY%"
rem uv's pythonw.exe is unsigned and may be blocked; then use python.exe (rinari.pyw relaunches itself hidden)
"%PYW%" -c "" >nul 2>&1 || set "PYW=%PY%"
exit /b 0
