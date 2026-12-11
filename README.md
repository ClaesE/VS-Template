# VS-Template
A Visual Studio console project template for C# that adds a pause prompt at exit when debugging.

## Install the template (Students)

1. Download [KYH.Course.Templates.nupkg](https://github.com/ClaesE/VS-Template/releases/latest/download/KYH.Course.Templates.nupkg).
2. Run this in PowerShell or Terminal:
```powershell
dotnet new install "$HOME\Downloads\KYH.Course.Templates.nupkg"
```
*(Add `--force` at the end if updating an older version.)*

3. Restart Visual Studio and choose **Console App (KYH)** when creating a new project.

## What you get
Your `Program.cs` includes a debug check at the end (both with and without top-level statements):
```csharp
using System.Diagnostics;

Console.WriteLine("Hello, World!");

if (Debugger.IsAttached)
{
    Console.Write("\n\nTryck på en tangent för att stänga fönstret...");
    Console.ReadKey();
}
```

## Build from source
Double-click `ByggMall.bat` to auto-increment `version.txt`, pack, and install locally via `ByggMall.ps1`. Pushing changes to `master` triggers GitHub Actions to publish a new release automatically.

If you decide to update the version number from 2.0.x to say 2.1.0, you need to edit the `version.txt` file manually.

## Remove the template
```powershell
dotnet new uninstall KYH.Course.Templates
```
