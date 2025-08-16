using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public static class Db
{
    static string ConnStr
    {
        get { return ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString; }
    }

    public static int ExecNonQuery(string sql, params SqlParameter[] ps)
    {
        using (var con = new SqlConnection(ConnStr))
        using (var cmd = new SqlCommand(sql, con))
        {
            if (ps != null) cmd.Parameters.AddRange(ps);
            con.Open();
            return cmd.ExecuteNonQuery();
        }
    }

    public static object ExecScalar(string sql, params SqlParameter[] ps)
    {
        using (var con = new SqlConnection(ConnStr))
        using (var cmd = new SqlCommand(sql, con))
        {
            if (ps != null) cmd.Parameters.AddRange(ps);
            con.Open();
            return cmd.ExecuteScalar();
        }
    }

    public static DataTable Query(string sql, params SqlParameter[] ps)
    {
        using (var con = new SqlConnection(ConnStr))
        using (var cmd = new SqlCommand(sql, con))
        {
            if (ps != null) cmd.Parameters.AddRange(ps);
            using (var da = new SqlDataAdapter(cmd))
            {
                var dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }
    }
}
