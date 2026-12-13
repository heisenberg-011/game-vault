@echo off
rem Double-click to start Game Vault from any drive letter.
cd /d "%~dp0"
start "" "%~dp0nwjs\nw.exe" "%~dp0launcher"
