@echo off
REM Starts a local preview of the site at http://localhost:1313
REM Double-click this file, or run it from a terminal. Press Ctrl+C to stop.
REM Hugo runs inside Ubuntu (WSL) because Windows Smart App Control blocks hugo.exe.
cd /d "%~dp0"
echo Starting preview... open http://localhost:1313 in your browser.
wsl -d Ubuntu --cd "%~dp0." -- bash -lc "hugo server --poll 700ms --disableFastRender --bind 0.0.0.0 --baseURL http://localhost:1313/"
pause
