@echo off
cd /d "%~dp0"
echo Abriendo http://localhost:5000 ... No cierres esta ventana mientras uses la aplicacion.
start "" /b cmd /c "timeout /t 3 /nobreak >nul & start http://localhost:5000"
rem "flask run" solo escucha en este equipo y sin modo debug
".venv\Scripts\python.exe" -m flask --app app run --port 5000
pause
