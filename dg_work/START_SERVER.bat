@echo off
cd /d "%~dp0"
echo Compiling Doorstep Guard...
javac Server.java
if errorlevel 1 (
  echo Compilation failed. Install Java JDK 17 or newer and check the error above.
  pause
  exit /b 1
)
echo Starting Doorstep Guard at http://localhost:8091
java Server
pause
