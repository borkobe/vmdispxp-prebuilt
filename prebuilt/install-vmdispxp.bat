@echo off
setlocal
set BASE=%~dp0
md C:\vmdispxp 2>nul
copy /y "%BASE%driver\qemump.sys" C:\vmdispxp\ >nul
copy /y "%BASE%driver\qemudisp.dll" C:\vmdispxp\ >nul
copy /y "%BASE%driver\fvm3dx.inf" C:\vmdispxp\ >nul
copy /y "%BASE%driver\fvm3dx-qmfxgl32.inf" C:\vmdispxp\ >nul
if exist "%BASE%icd\qmfxgl32.dll" copy /y "%BASE%icd\qmfxgl32.dll" C:\WINDOWS\SYSTEM32\qmfxgl32.dll >nul
reg add "HKLM\SOFTWARE\Microsoft\Driver Signing" /v Policy /t REG_BINARY /d 00 /f >nul 2>&1
"%BASE%tools\instdrv.exe" C:\vmdispxp\fvm3dx-qmfxgl32.inf
if errorlevel 1 exit /b %errorlevel%
reg add "HKLM\Software\Microsoft\Windows\CurrentVersion\OpenGLdrivers" /v "FVM3DX" /t REG_SZ /d "qmfxgl32.dll" /f >nul
reg add "HKLM\Software\Microsoft\Windows NT\CurrentVersion\OpenGLdrivers\FVM3DX" /v "DLL" /t REG_SZ /d "qmfxgl32.dll" /f >nul
reg add "HKLM\Software\Microsoft\Windows NT\CurrentVersion\OpenGLdrivers\FVM3DX" /v "Flags" /t REG_DWORD /d 3 /f >nul
reg add "HKLM\Software\Microsoft\Windows NT\CurrentVersion\OpenGLdrivers\FVM3DX" /v "Version" /t REG_DWORD /d 2 /f >nul
reg add "HKLM\Software\Microsoft\Windows NT\CurrentVersion\OpenGLdrivers\FVM3DX" /v "DriverVersion" /t REG_DWORD /d 1 /f >nul
reg add "HKCU\Control Panel\Desktop" /v "DragFullWindows" /t REG_SZ /d "1" /f >nul
"%BASE%tools\MODES.EXE" 1024 768 32
echo Done. Verify with: sc query qemump
