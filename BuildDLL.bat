@echo off
echo Building SageHRMIS Database Connector...

cd /d "%~dp0SageHRMIS.DatabaseConnector"

echo Restoring NuGet packages...
dotnet restore

echo Building project...
dotnet build --configuration Release --no-restore

if %ERRORLEVEL% EQU 0 (
    echo.
    echo Build successful!
    echo DLL location: bin\Release\net6.0\SageHRMIS.DatabaseConnector.dll
    echo.
    echo Copy this DLL to your Business Central Add-ins folder.
    echo Typical location: C:\Program Files\Microsoft Dynamics 365 Business Central\XXX\Service\Add-ins\
) else (
    echo.
    echo Build failed! Please check the errors above.
)

pause
