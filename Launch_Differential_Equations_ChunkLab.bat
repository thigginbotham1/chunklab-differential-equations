@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Update_ChunkLab.ps1" >nul 2>&1
start "" "%~dp0index.html"

