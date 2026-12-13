@echo off
chcp 65001 >nul
title Deep Cleaner - Disk C:

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process -FilePath \"%~f0\" -Verb RunAs"
    exit /b
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "$b=(Get-PSDrive C).Free; Write-Host 'Cleaning Disk C: (Windows, Browsers, GPU Cache, Dev Cache)...' -ForegroundColor Cyan; $p=@(\"$env:TEMP\*\",'C:\Windows\Temp\*','C:\Windows\Prefetch\*','C:\Windows\SoftwareDistribution\Download\*','C:\Windows\Logs\CBS\*',\"$env:LOCALAPPDATA\CrashDumps\*\",\"$env:LOCALAPPDATA\D3DSCache\*\",\"$env:LOCALAPPDATA\NVIDIA\DXCache\*\",\"$env:LOCALAPPDATA\NVIDIA\GLCache\*\",'C:\ProgramData\NVIDIA Corporation\Downloader\*',\"$env:LOCALAPPDATA\pip\cache\*\",\"$env:LOCALAPPDATA\npm-cache\*\",\"$env:LOCALAPPDATA\NuGet\v3-cache\*\",\"$env:APPDATA\discord\Cache\*\",\"$env:APPDATA\discord\Code Cache\*\",\"$env:APPDATA\discord\GPUCache\*\",\"$env:APPDATA\TikTok LIVE Studio\Cache\*\",\"$env:APPDATA\TikTok LIVE Studio\Code Cache\*\",\"$env:APPDATA\TikTok LIVE Studio\GPUCache\*\",\"$env:APPDATA\TikTok LIVE Studio\Service Worker\CacheStorage\*\",\"$env:APPDATA\BytertcLog\*\",\"$env:LOCALAPPDATA\Bytedance\*\"); foreach($x in $p){Remove-Item $x -Recurse -Force -EA SilentlyContinue}; $br=@(\"$env:LOCALAPPDATA\Google\Chrome\User Data\",\"$env:LOCALAPPDATA\Opera Software\Opera GX Stable\",\"$env:LOCALAPPDATA\Yandex\YandexBrowser\User Data\",\"$env:LOCALAPPDATA\Microsoft\Edge\User Data\"); $cf=@('Cache','Code Cache','GPUCache','Media Cache','DawnCache','DawnGraphiteCache','DawnWebGPUCache','Service Worker\CacheStorage','Service Worker\ScriptCache','ShaderCache','GrShaderCache'); foreach($x in $br){if(Test-Path $x){foreach($c in $cf){Remove-Item \"$x\$c\*\" -Recurse -Force -EA SilentlyContinue; Remove-Item \"$x\Default\$c\*\" -Recurse -Force -EA SilentlyContinue; Remove-Item \"$x\Profile *\$c\*\" -Recurse -Force -EA SilentlyContinue}}}; Clear-RecycleBin -DriveLetter C -Force -EA SilentlyContinue; $f=[math]::Round(((Get-PSDrive C).Free - $b)/1GB,2); Write-Host ('Done! Freed on C: ' + $f + ' GB') -ForegroundColor Green"
pause
