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

        type("System.Collections.Generic.List`1"; "System.Collections.Generic.List`1")
        {
        }
        
    }

  

    assembly(SageConnector)
    {
        Version = '1.0.0.0';
        Culture = 'neutral';
        //namespace.classname
        type("SageConnector.SageDatabaseConnector"; "SageConnector.SageDatabaseConnector")
        {
        }
      
    }
    assembly(Microsoft.Data.SqlClient)
    {
       // Version = '5.22.24240.6';
        Culture = 'neutral';
        type("Microsoft.Data.SqlClient.SqlConnection"; "Microsoft.Data.SqlClient.SqlConnection")
        {
        }
    }
}
