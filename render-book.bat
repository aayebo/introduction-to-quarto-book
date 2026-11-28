@echo off
cd /d "%~dp0"
where quarto >nul 2>&1
if errorlevel 1 (
  echo Quarto was not found. Install Quarto and reopen this file.
  pause
  exit /b 1
)
call quarto render
if errorlevel 1 (
  echo Rendering failed. Please capture the error above.
  pause
  exit /b 1
)
if not exist "docs\index.html" (
  echo Expected output docs\index.html was not found.
  pause
  exit /b 1
)
type nul > "docs\.nojekyll"
echo Render complete. Open docs\index.html or run preview-book.bat.
pause
