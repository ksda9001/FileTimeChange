@echo off
:: 调用 PowerShell 脚本，临时绕过执行策略
powershell -ExecutionPolicy Bypass -File "%~dp0SetFileTime.ps1" %*
pause
