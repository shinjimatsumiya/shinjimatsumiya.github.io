@echo off
cd /d "%~dp0"
REM Get the latest files from GitHub first, so an old local copy never overwrites the site.
git pull
if errorlevel 1 (
  echo.
  echo git pull failed. Nothing was published. Please check the message above.
  pause
  exit /b 1
)
quarto render cv/cv.qmd
copy /Y docs\cv\Matsumiya_CV.pdf files\Matsumiya_CV.pdf
quarto publish gh-pages --no-prompt
pause
