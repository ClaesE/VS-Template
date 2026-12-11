$versionFile = Join-Path $PSScriptRoot "version.txt"

# Läs in nuvarande version (starta på 2.0.8 om filen inte finns än)
if (Test-Path $versionFile) {
    $current = [version](Get-Content $versionFile -Raw).Trim()
} else {
    $current = [version]"2.0.8"
}

# Räkna upp sista siffran (Build) med 1
$nextVersion = "$($current.Major).$($current.Minor).$($current.Build + 1)"

Write-Host "Bygger och installerar version $nextVersion..." -ForegroundColor Cyan

# Städa befintlig version
dotnet new uninstall KYH.Course.Templates
Remove-Item -Recurse -Force bin, obj -ErrorAction SilentlyContinue
Get-ChildItem "$env:LOCALAPPDATA\Microsoft\VisualStudio" -Recurse -Filter "templateEngineHost" -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force

# Bygg och installera ny version
dotnet pack -p:PackageVersion=$nextVersion

if ($LASTEXITCODE -eq 0) {
    dotnet new install ".\bin\Release\KYH.Course.Templates.$nextVersion.nupkg"
    Set-Content -Path $versionFile -Value $nextVersion
    Write-Host "`nKlart! Version $nextVersion är packad, installerad och sparad." -ForegroundColor Green
} else {
    Write-Host "`nNågot gick fel vid dotnet pack. Versionen räknades inte upp." -ForegroundColor Red
}

Read-Host "Tryck Enter för att stänga"
