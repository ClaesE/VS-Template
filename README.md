# VS-Template
A little program to create a Visual Studio template for Console applications with a little pause code at the end.

## What you get
You get a new project template in Visual Studio, called **Console App (KYH)**. When you use it, you will get a slightly modified Program.cs, as compared to the standard Microsoft template:
### `Program.cs` with Top Level Statements
```csharp
using System.Diagnostics;

Console.WriteLine("Hello, World!");

if (Debugger.IsAttached)
{
    Console.Write("\n\nTryck på en tangent för att stänga fönstret...");
    Console.ReadKey();
}
```

### `Program.cs` without Top Level Statements
```csharp
using System.Diagnostics;

namespace ConsoleApplication1;

internal class Program
{
    static void Main(string[] args)
    {
        Console.WriteLine("Hello, World!");

        if (Debugger.IsAttached)
        {
            Console.Write("\n\nTryck på en tangent för att stänga fönstret...");
            Console.ReadKey();
        }
    }
}
```
## Why would I want this?
I teach C# programming and create **a lot** of console applications. I just got tired of cutting-and-pasting the same boilerplate code every time. So, I spent an afternoon putting this together. Hopefully it will prove useful to somebody.

## Create the template
Run these commands in a Powershell window, from the same directory as the `TemplatePack.csproj` is stored.
```powershell
<# 
If you have built and tested several times, you might want to clean up. 
Otherwise, just skip these three lines:
#>
dotnet new uninstall KYH.Course.Templates
Remove-Item -Recurse -Force bin, obj
Get-ChildItem "$env:LOCALAPPDATA\Microsoft\VisualStudio" -Recurse -Filter "templateEngineHost" -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force

# Here's where the actual work is done
dotnet pack -p:PackageVersion=2.0.8
dotnet new install .\bin\Release\KYH.Course.Templates.2.0.8.nupkg
```
Or do it the easy way: double click on `ByggMall.bat`. It will run the `ByggMall.ps1` which does all the work.

## Remove the template
Should you ever need to remove the template from your Visual Studio, just do
```powershell
dotnet new uninstall KYH.Course.Templates
```

## Language
Yes, the screen dialogue is in Swedish. So sue me...