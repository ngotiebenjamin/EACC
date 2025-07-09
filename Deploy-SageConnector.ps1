# PowerShell script to build and deploy Sage HRMIS Database Connector
# Run this script as Administrator

param(
    [string]$BCServicePath = "C:\Program Files\Microsoft Dynamics 365 Business Central\220\Service",
    [switch]$RestartService = $false
)

Write-Host "Sage HRMIS Database Connector Deployment Script" -ForegroundColor Green
Write-Host "================================================" -ForegroundColor Green

# Check if running as administrator
$currentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Error "This script must be run as Administrator!"
    exit 1
}

# Set paths
$ProjectRoot = $PSScriptRoot
$DLLProject = Join-Path $ProjectRoot "SageHRMIS.DatabaseConnector"
$BuildOutput = Join-Path $DLLProject "bin\Release\net6.0"
$DLLFile = Join-Path $BuildOutput "SageHRMIS.DatabaseConnector.dll"
$AddInsPath = Join-Path $BCServicePath "Add-ins"

Write-Host "Project Root: $ProjectRoot" -ForegroundColor Yellow
Write-Host "DLL Project: $DLLProject" -ForegroundColor Yellow
Write-Host "Add-ins Path: $AddInsPath" -ForegroundColor Yellow

# Check if DLL project exists
if (-not (Test-Path $DLLProject)) {
    Write-Error "DLL project not found at: $DLLProject"
    exit 1
}

# Check if Add-ins folder exists
if (-not (Test-Path $AddInsPath)) {
    Write-Error "Business Central Add-ins folder not found at: $AddInsPath"
    Write-Host "Please specify the correct BC service path using -BCServicePath parameter" -ForegroundColor Yellow
    exit 1
}

# Build the DLL
Write-Host "`nBuilding the DLL..." -ForegroundColor Cyan
Set-Location $DLLProject

Write-Host "Restoring NuGet packages..." -ForegroundColor Yellow
dotnet restore
if ($LASTEXITCODE -ne 0) {
    Write-Error "NuGet restore failed!"
    exit 1
}

Write-Host "Building project..." -ForegroundColor Yellow
dotnet build --configuration Release --no-restore
if ($LASTEXITCODE -ne 0) {
    Write-Error "Build failed!"
    exit 1
}

# Check if DLL was created
if (-not (Test-Path $DLLFile)) {
    Write-Error "DLL was not created at: $DLLFile"
    exit 1
}

Write-Host "Build successful!" -ForegroundColor Green

# Copy DLL to Add-ins folder
Write-Host "`nDeploying DLL..." -ForegroundColor Cyan
try {
    Copy-Item $DLLFile $AddInsPath -Force
    Write-Host "DLL copied to: $AddInsPath" -ForegroundColor Green
    
    # Copy dependencies if they exist
    $dependencies = @("Microsoft.Data.SqlClient.dll", "System.Data.Common.dll")
    foreach ($dep in $dependencies) {
        $depPath = Join-Path $BuildOutput $dep
        if (Test-Path $depPath) {
            Copy-Item $depPath $AddInsPath -Force
            Write-Host "Dependency copied: $dep" -ForegroundColor Green
        }
    }
}
catch {
    Write-Error "Failed to copy DLL: $($_.Exception.Message)"
    exit 1
}

# Restart BC service if requested
if ($RestartService) {
    Write-Host "`nRestarting Business Central Service..." -ForegroundColor Cyan
    
    $serviceName = "MicrosoftDynamicsNavServer*"
    $services = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
    
    if ($services) {
        foreach ($service in $services) {
            Write-Host "Stopping service: $($service.Name)" -ForegroundColor Yellow
            Stop-Service $service.Name -Force
            
            Write-Host "Starting service: $($service.Name)" -ForegroundColor Yellow
            Start-Service $service.Name
            
            Write-Host "Service restarted: $($service.Name)" -ForegroundColor Green
        }
    } else {
        Write-Warning "No Business Central services found with pattern: $serviceName"
    }
}

Write-Host "`nDeployment completed successfully!" -ForegroundColor Green
Write-Host "DLL Location: $AddInsPath\SageHRMIS.DatabaseConnector.dll" -ForegroundColor Green

# Show next steps
Write-Host "`nNext Steps:" -ForegroundColor Cyan
Write-Host "1. Compile and publish your AL extension" -ForegroundColor White
Write-Host "2. Open 'Sage HRMIS Setup' in Business Central" -ForegroundColor White
Write-Host "3. Configure database connection (Server: 172.16.1.230, DB: SAGEHRMIS)" -ForegroundColor White
Write-Host "4. Test the connection" -ForegroundColor White
Write-Host "5. Create the integration table" -ForegroundColor White
Write-Host "6. Enable integration and test with sample data" -ForegroundColor White

Write-Host "`nFor manual service restart, run:" -ForegroundColor Yellow
Write-Host ".\Deploy-SageConnector.ps1 -RestartService" -ForegroundColor White

Set-Location $ProjectRoot
