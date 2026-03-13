using System;
using System.Data;
using System.Data.SqlClient;
using System.Data.SqlTypes;
using Microsoft.SqlServer.Server;

public partial class UserDefinedFunctions
{
    [Microsoft.SqlServer.Server.SqlFunction]
    public static SqlInt32 Sum2Int(SqlInt32 x , SqlInt32 y)
    {
        try
        {
            // Put your code here
            return x + y;
        }
        catch (Exception ex)
        {
            SqlContext.Pipe.Send(ex.Message);
            return 0;
        }
        
    }
}
