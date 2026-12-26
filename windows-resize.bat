@echo off
net accounts /lockoutthreshold:0
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp" /v UserAuthentication /t REG_DWORD /d 0 /f
mode con cp select=437 >nul

for /f "tokens=2" %%a in ('echo list vol ^| diskpart ^| findstr /i "\<@installer_part_label@\>"') do (echo select vol %%a & echo delete partition) | diskpart
(echo select vol %SystemDrive% & echo extend) | diskpart
del "%~f0"
