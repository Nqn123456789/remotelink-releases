@echo off
chcp 65001 >nul
where javaw >nul 2>&1
if errorlevel 1 (
  echo Chua cai Java. Hay cai "Temurin JRE" tai https://adoptium.net roi chay lai file nay.
  pause
  exit /b
)
if exist "%~dp0RemoteLink-Laptop.jar.new" move /Y "%~dp0RemoteLink-Laptop.jar.new" "%~dp0RemoteLink-Laptop.jar" >nul
start "" javaw -jar "%~dp0RemoteLink-Laptop.jar"
