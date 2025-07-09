// DotNet assemblies for Sage HRMIS integration
// Currently using simplified approach without external DLLs
// These can be uncommented when implementing full database connectivity

dotnet
{
    assembly("mscorlib")
    {
        Culture = 'neutral';
        PublicKeyToken = 'b77a5c561934e089';
        Version = '4.0.0.0';
        
        type("System.DateTime"; "System.DateTime")
        {
        }
        
        type("System.String"; "System.String")
        {
        }
        
        type("System.Exception"; "System.Exception")
        {
        }
        
        type("System.Convert"; "System.Convert")
        {
        }
        
        type("System.Int32"; "System.Int32")
        {
        }
        
        type("System.Decimal"; "System.Decimal")
        {
        }
        
        type("System.Boolean"; "System.Boolean")
        {
        }
    }
}
