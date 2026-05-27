@echo off
title Edu Admin System

set MYSQL_PORT=3307
set MYSQL_DATADIR=D:\MySQL\MySQL Server 8.0\Data

echo ============================================
echo   Educational Administration System
echo ============================================
echo.

echo [1/5] Checking Java...

for /f "delims=" %%i in ('dir /b D:\java* 2^>nul') do set JAVA_HOME=D:\%%i
if not defined JAVA_HOME (
    echo [FAIL] Java not found under D:\java*
    pause
    exit /b 1
)

"%JAVA_HOME%\bin\java" -version >nul 2>&1
if errorlevel 1 (
    echo [FAIL] Java not found at %JAVA_HOME%
    pause
    exit /b 1
)
echo [OK] Java ready at %JAVA_HOME%
set PATH=%JAVA_HOME%\bin;%PATH%

echo [2/5] Checking Maven...

set MAVEN_HOME=
if exist "D:\apache-maven-3.9.16-bin\apache-maven-3.9.16\bin\mvn.cmd" set MAVEN_HOME=D:\apache-maven-3.9.16-bin\apache-maven-3.9.16
if "%MAVEN_HOME%"=="" if exist "D:\apache-maven-3.9.16\bin\mvn.cmd" set MAVEN_HOME=D:\apache-maven-3.9.16
if "%MAVEN_HOME%"=="" if exist "D:\apache-maven-3.9\bin\mvn.cmd" set MAVEN_HOME=D:\apache-maven-3.9
if "%MAVEN_HOME%"=="" (
    where mvn >nul 2>nul
    if errorlevel 1 (
        echo [FAIL] Maven not found
        pause
        exit /b 1
    )
)
if not "%MAVEN_HOME%"=="" set PATH=%PATH%;%MAVEN_HOME%\bin
echo [OK] Maven ready

echo [3/5] Setting up MySQL...

set MYSQL_HOME=
if exist "D:\MySQL\MySQL Server 8.0\bin\mysql.exe" set MYSQL_HOME=D:\MySQL\MySQL Server 8.0
if "%MYSQL_HOME%"=="" if exist "D:\MySQL\bin\mysql.exe" set MYSQL_HOME=D:\MySQL

if "%MYSQL_HOME%"=="" (
    echo [WARN] MySQL not found. Skip auto-start.
    goto START_SERVER
)

echo [4/5] Checking MySQL connection...

"%MYSQL_HOME%\bin\mysql" -u root -proot -P %MYSQL_PORT% -e "SELECT 1" >nul 2>nul
if not errorlevel 1 goto DB_READY

echo [INFO] MySQL not responding on port %MYSQL_PORT%, attempting to start...

start "" /B "%MYSQL_HOME%\bin\mysqld" --no-defaults --port=%MYSQL_PORT% --datadir="%MYSQL_DATADIR%"

echo [INFO] Waiting for MySQL to start...
for /l %%i in (1,1,15) do (
    "%MYSQL_HOME%\bin\mysql" -u root -proot -P %MYSQL_PORT% -e "SELECT 1" >nul 2>nul
    if not errorlevel 1 goto DB_READY
    ping -n 2 127.0.0.1 >nul
)

echo [WARN] MySQL did not start. Starting server anyway...
goto START_SERVER

:DB_READY
echo [OK] MySQL connected on port %MYSQL_PORT%
echo [5/5] Initializing database...
"%MYSQL_HOME%\bin\mysql" -u root -proot -P %MYSQL_PORT% < "%~dp0sql\init.sql" >nul 2>nul
echo [OK] Database ready

:START_SERVER
echo.
echo ============================================
echo  Starting server...
echo  Visit: http://localhost:8080/edu-admin/
echo  Login: admin / 123456
echo  Press Ctrl+C to stop
echo ============================================
echo.

"%MAVEN_HOME%\bin\mvn.cmd" jetty:run -DskipTests
pause
