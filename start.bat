@echo off
cd /d "%~dp0"
where ffmpeg >nul 2>&1 || (echo Install FFmpeg and add to PATH & pause & exit /b 1)
py -3 -m venv .venv || exit /b 1
call .venv\Scripts\activate.bat
python -m pip install -r requirements.txt || exit /b 1
python -m uvicorn backend.app:app --host 0.0.0.0 --port 8000
pause
