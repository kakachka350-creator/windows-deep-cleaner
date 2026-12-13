@echo off
chcp 65001 >nul
title Deep Cleaner - Disk D:

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process -FilePath \"%~f0\" -Verb RunAs"
    exit /b
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "if(!(Test-Path 'D:\')){Write-Host 'Drive D: not found!' -ForegroundColor Red; exit}; $b=(Get-PSDrive D).Free; Write-Host 'Cleaning Disk D: (Steam Cache, Downloading, Temp, Logs)...' -ForegroundColor Cyan; $p=@('D:\Steam\steamapps\downloading\*','D:\SteamLibrary\steamapps\downloading\*','D:\Steam\steamapps\temp\*','D:\SteamLibrary\steamapps\temp\*','D:\Steam\steamapps\shadercache\*','D:\SteamLibrary\steamapps\shadercache\*','D:\Steam\appcache\httpcache\*','D:\Steam\logs\*','D:\Steam\dumps\*','D:\msdownld.tmp','D:\Temp\*','D:\tmp\*'); foreach($x in $p){Remove-Item $x -Recurse -Force -EA SilentlyContinue}; if(Test-Path 'D:\mine'){Get-ChildItem 'D:\mine' -Include 'crash-reports','logs' -Directory -Recurse -EA SilentlyContinue | ForEach-Object{Remove-Item (Join-Path $_.FullName '*') -Recurse -Force -EA SilentlyContinue}}; Clear-RecycleBin -DriveLetter D -Force -EA SilentlyContinue; $f=[math]::Round(((Get-PSDrive D).Free - $b)/1GB,2); Write-Host ('Done! Freed on D: ' + $f + ' GB') -ForegroundColor Green"
pause
