param([string]$Version = "2.0.9")

# Clean up from previous builds
dotnet new uninstall KYH.Course.Templates
Remove-Item -Recurse -Force bin, obj -ErrorAction SilentlyContinue
Get-ChildItem "$env:LOCALAPPDATA\Microsoft\VisualStudio" -Recurse -Filter "templateEngineHost" -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force

# Build and install the new version of the template
dotnet pack -p:PackageVersion=$Version
dotnet new install ".\bin\Release\KYH.Course.Templates.$Version.nupkg"

Write-Host "`nKlart! Version $Version är installerad. Starta om Visual Studio." -ForegroundColor Green
Read-Host "Tryck Enter för att stänga"
