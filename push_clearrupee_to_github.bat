@echo off
title Push ClearRupee Website to GitHub Pages
cd /d "%~dp0"
echo ====================================================
echo   Publishing ClearRupee + Cuelinks to valyriancipher/clearrupee
echo ====================================================
if not exist ".git" (
  git init
  git branch -M main
  git remote add origin https://github.com/valyriancipher/clearrupee.git
)
git add .
git commit -m "" --allow-empty-message 2>nul
git push -u origin main --force
echo.
echo Done! Live URL: https://valyriancipher.github.io/clearrupee/
pause
