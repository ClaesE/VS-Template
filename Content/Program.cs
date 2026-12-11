using System.Diagnostics;

//#if (UseProgramMain)
namespace ConsoleApplication1;

class Program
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
//#else
Console.WriteLine("Hello, World!");

if (Debugger.IsAttached)
{
    Console.Write("\n\nTryck på en tangent för att stänga fönstret...");
    Console.ReadKey();
}
//#endif
