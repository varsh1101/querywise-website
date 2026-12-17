@echo off
title QueryWise
cd /d "%~dp0"
echo Starting QueryWise... keep this window open while you use the site.
where python >nul 2>nul && (python serve.py) || (py serve.py)
echo.
echo QueryWise stopped. If you saw an error above, copy it and send it to Claude.
pause
