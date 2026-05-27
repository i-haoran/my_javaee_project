$JAVA_DIR = "D:\java环境"

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Educational Administration System" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Use cmd to bypass PowerShell encoding issues with Chinese paths
$env:JAVA_HOME = $JAVA_DIR

Write-Host "[1/5] Checking Java..." -ForegroundColor Yellow
$test = cmd /c ("`"" + $JAVA_DIR + "\bin\java`" -version 2>&1")
if ($LASTEXITCODE -ne 0) {
    Write-Host "[FAIL] Java not found at $JAVA_DIR" -ForegroundColor Red
    Write-Host "Try: Rename D:\java环境 to D:\jdk26, then update this script." -ForegroundColor Yellow
    pause
    exit 1
}
Write-Host "[OK] Java detected" -ForegroundColor Green

Write-Host "[2/5] Checking Maven..." -ForegroundColor Yellow
$mvnHome = "D:\apache-maven-3.9.16-bin\apache-maven-3.9.16"
if (Test-Path "$mvnHome\bin\mvn.cmd") {
    $env:Path = "$mvnHome\bin;$env:Path"
    Write-Host "[OK] Maven ready" -ForegroundColor Green
} else {
    $mvnCmd = Get-Command mvn -ErrorAction SilentlyContinue
    if (-not $mvnCmd) {
        Write-Host "[FAIL] Maven not found at $mvnHome" -ForegroundColor Red
        Write-Host "Update the path in this script if Maven is elsewhere." -ForegroundColor Yellow
        pause
        exit 1
    }
    Write-Host "[OK] Maven ready" -ForegroundColor Green
}

Write-Host "[3/5] Setting up MySQL..." -ForegroundColor Yellow
$mysqlHome = "D:\MySQL\MySQL Server 8.0"
$mysqlBin = "$mysqlHome\bin"

if (-not (Test-Path "$mysqlHome\data\mysql")) {
    Write-Host "Initializing MySQL..." -ForegroundColor Yellow
    cmd /c ("`"" + $mysqlBin + "\mysqld`" --initialize-insecure --user=mysql 2>&1")
    if ($LASTEXITCODE -ne 0) {
        Write-Host "[FAIL] MySQL init failed." -ForegroundColor Red
        Write-Host "Run CMD as Admin, then:" -ForegroundColor Yellow
        Write-Host "  cd /d `"$mysqlHome`"" -ForegroundColor Yellow
        Write-Host "  mkdir data" -ForegroundColor Yellow
        Write-Host "  bin\\mysqld --initialize-insecure --user=mysql" -ForegroundColor Yellow
        Write-Host "Then retry this script." -ForegroundColor Yellow
        pause
        exit 1
    }
    Write-Host "[OK] MySQL initialized" -ForegroundColor Green
}

Write-Host "[4/5] Starting MySQL..." -ForegroundColor Yellow
$mysqlOk = $false
try {
    $r = cmd /c ("`"" + $mysqlBin + "\mysql`" -u root -e "SELECT 1" 2>nul")
    if ($LASTEXITCODE -eq 0) { $mysqlOk = $true }
} catch {}

if (-not $mysqlOk) {
    Write-Host "Starting MySQL service..." -ForegroundColor Yellow
    try { cmd /c "net start MySQL 2>nul" } catch {}
    Start-Sleep -Seconds 3
    try {
        $r = cmd /c ("`"" + $mysqlBin + "\mysql`" -u root -e "SELECT 1" 2>nul")
        if ($LASTEXITCODE -eq 0) { $mysqlOk = $true }
    } catch {}
}

if ($mysqlOk) {
    cmd /c ("`"" + $mysqlBin + "\mysqladmin`" -u root password root 2>nul")
    $pwd = "root"
} else {
    try {
        $r = cmd /c ("`"" + $mysqlBin + "\mysql`" -u root -proot -e "SELECT 1" 2>nul")
        if ($LASTEXITCODE -eq 0) {
            $pwd = "root"
            $mysqlOk = $true
        }
    } catch {}
}

if (-not $mysqlOk) {
    $pwd = Read-Host "Enter MySQL root password"
}
Write-Host "[OK] MySQL ready" -ForegroundColor Green

Write-Host "[5/5] Initialize database..." -ForegroundColor Yellow
$sqlFile = Join-Path (Split-Path $PSCommandPath) "sql\init.sql"
$sqlContent = Get-Content $sqlFile -Raw
$pwdArg = ""
if ($pwd -eq "root") {
    $pwdArg = "-proot"
} elseif ($pwd) {
    $pwdArg = "-p$pwd"
}
# Pipe SQL content to mysql via stdin via cmd
$tmpFile = [System.IO.Path]::GetTempFileName()
[System.IO.File]::WriteAllText($tmpFile, $sqlContent, [System.Text.Encoding]::UTF8)
cmd /c ("`"" + $mysqlBin + "\mysql`" -u root $pwdArg < `"$tmpFile`" 2>nul")
Remove-Item $tmpFile -Force
Write-Host "[OK] Database ready" -ForegroundColor Green

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Starting server..." -ForegroundColor Green
Write-Host "  Visit: http://localhost:8080/edu-admin/" -ForegroundColor Green
Write-Host "  Login: admin / 123456" -ForegroundColor Green
Write-Host "  Press Ctrl+C to stop" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

cmd /c "mvn tomcat7:run -DskipTests"
pause
