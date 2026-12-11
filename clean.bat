@echo off
setlocal DisableDelayedExpansion
call "%~dp0..\tools\launch-python.bat" "%~dp0..\tools\component.py" car-assets clean %*
exit /b %errorlevel%
