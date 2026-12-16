@echo off
REM Starts a local preview of the site at http://localhost:1313
REM Double-click this file, or run it from a terminal. Press Ctrl+C to stop.
REM If Hugo is in the Tools\hugo folder of your user profile, it runs directly.
REM Otherwise it runs inside Ubuntu (WSL), for laptops where Windows Smart App
REM Control blocks hugo.exe.
cd /d "%~dp0"
echo Starting preview... open http://localhost:1313 in your browser.
if exist "%USERPROFILE%\Tools\hugo\hugo.exe" goto native
wsl -d Ubuntu --cd "%~dp0." -- bash -lc "hugo server --poll 700ms --disableFastRender --bind 0.0.0.0 --baseURL http://localhost:1313/"
goto end
:native
"%USERPROFILE%\Tools\hugo\hugo.exe" server --disableFastRender --bind 127.0.0.1 --baseURL http://localhost:1313/
:end
pause
