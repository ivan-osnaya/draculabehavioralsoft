@echo off
py -m pip install --upgrade pip
py -m pip install -r requirements.txt
py -m PyInstaller --noconfirm --clean --windowed ^
  --name BehavioralAnalysisSuite ^
  --collect-all PySide6 ^
  --collect-all cv2 ^
  --collect-all matplotlib ^
  app.py

set ISCC=C:\Program Files (x86)\Inno Setup 6\ISCC.exe

if not exist "%ISCC%" (
  echo Inno Setup 6 was not found.
  echo Install Inno Setup 6, then run this file again.
  pause
  exit /b 1
)

"%ISCC%" installer.iss
echo Installer: installer_output\BehavioralAnalysisSuiteSetup.exe
pause
