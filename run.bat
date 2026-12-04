@echo off
cd /d "%~dp0"
if not exist out mkdir out
echo Compiling Java files...
"C:\Program Files\Java\jdk-25.0.5.1\bin\javac.exe" -d out src\DBConnection.java src\PgServer.java
if errorlevel 1 (
    echo Compilation failed!
    pause
    exit /b 1
)
echo Starting PG Accommodation Manager...
echo Open http://localhost:8080 in your browser. Press Ctrl+C to stop.
"C:\Program Files\Java\jdk-25.0.5.1\bin\java.exe" -cp "out;lib\mysql-connector-j-9.5.0.jar" PgServer
pause
