@echo off
REM Build Flutter Windows puis creation de l'installeur .exe (setup)
REM L'utilisateur n'a qu'a lancer le .exe genere : tout est installe (app, menu Demarrer, desinstallateur).
REM A executer depuis la racine du projet : packaging\build_windows_setup.bat
REM Necessite : Flutter, Inno Setup 6 (https://jrsoftware.org/isdownload.php)

cd /d "%~dp0\.."
call flutter pub get
call flutter build windows --release

set ISCC=
for %%I in ("C:\Program Files (x86)\Inno Setup 6\ISCC.exe" "C:\Program Files\Inno Setup 6\ISCC.exe") do if exist %%I set ISCC=%%I
if "%ISCC%"=="" (
  echo Inno Setup 6 non trouve. Installez-le depuis https://jrsoftware.org/isdownload.php
  echo Puis relancez ce script, ou executez manuellement : "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" packaging\pnjdr.iss
  exit /b 1
)

"%ISCC%" packaging\pnjdr.iss
if %ERRORLEVEL% equ 0 (
  echo.
  echo Installeur cree : dist\pnjdr_1.0.0_windows_x64_setup.exe
  echo Pour l'utilisateur : double-clic sur le .exe, Suivant ^> Suivant ^> Installer.
) else (
  exit /b 1
)
