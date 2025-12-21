@echo off
set "ME=%~dpnx0"
set "ARG=%*"
if not "%~1" == "ADMINMODE" (
  powershell "start-process -FilePath $env:ME -ArgumentList ('ADMINMODE '+$env:ARG) -verb runas"
  exit /b
)

set "BP=%~dp0Commander-API-Screen-BP"
set "RP=%~dp0Commander-API-Screen-RP"
set "BP_LINK=%~dp0..\development_behavior_packs\Commander-API-Screen-BP"
set "RP_LINK=%~dp0..\development_resource_packs\Commander-API-Screen-RP"

if exist "%BP_LINK%" rmdir "%BP_LINK%"
if exist "%RP_LINK%" rmdir "%RP_LINK%"

mklink /D "%BP_LINK%" "%BP%"
mklink /D "%RP_LINK%" "%RP%"