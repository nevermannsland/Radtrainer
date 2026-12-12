@echo off
REM Startet die Radtrainer-App lokal und oeffnet sie in Google Chrome.
cd /d "%~dp0"
set PORT=8765
set PY=
where py >nul 2>nul && set PY=py
if not defined PY (where python >nul 2>nul && set PY=python)
if not defined PY goto direct
netstat -an | find ":%PORT% " | find "LISTENING" >nul || start "Radtrainer-Server" /min %PY% -m http.server %PORT% --bind 127.0.0.1
timeout /t 2 >nul
start "" chrome "http://localhost:%PORT%/"
goto :eof
:direct
echo Python wurde nicht gefunden - die App wird direkt geoeffnet.
start "" chrome "%~dp0index.html"
