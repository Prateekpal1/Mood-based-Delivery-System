using System;
using System.Collections.Generic;
using System.Data.Common;
using System.Data;
using System.Linq;
using System.Web;
using Microsoft.Practices.EnterpriseLibrary.Data;
using System.Data.SqlClient;
using System.Drawing;

/// <summary>
/// Summary description for DataObject
/// </summary>
public class DataObject
{
    public DataObject()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    #region Get Admin By ID
    public DataTable GetAdminByID(int AdminID)
    {
        DataTable dt = new DataTable();
        try
        {
            string _Proc = "SELECT AdminName, EmailId, MobileNo,Password,Profile,Address FROM tbl_Admin WHERE AdminId=@AdminId"; // You can create a stored procedure or use a query
            Database objDatabase = DatabaseFactory.CreateDatabase();
            DbCommand objDBCommand = objDatabase.GetSqlStringCommand(_Proc);
            objDatabase.AddInParameter(objDBCommand, "@AdminID", DbType.Int32, AdminID);

            dt = objDatabase.ExecuteDataSet(objDBCommand).Tables[0];

            if (dt.Rows.Count == 0)
            {
                HttpContext.Current.Trace.Warn("DB Debug", "No admin data found.");
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine(ex.ToString());
        }
        return dt;
    }
    #endregion

    #region Admin Login
    public DataTable AdminLogin(Admin a)
    {
        DataTable dt = new DataTable();
        try
        {
            string _Proc = "proc_Admin";
            Database objDatabase = DatabaseFactory.CreateDatabase();
            DbCommand objDBCommand = objDatabase.GetStoredProcCommand(_Proc);
            objDatabase.AddInParameter(objDBCommand, "@EmailId", DbType.String, a.EmailId);
            objDatabase.AddInParameter(objDBCommand, "@Password", DbType.String, a.Password);
            dt = objDatabase.ExecuteDataSet(objDBCommand).Tables[0];
        }
        catch (Exception ex)
        {
            HttpContext.Current.Trace.Warn("Login Error", ex.Message);
        }
        return dt;
    }
    #endregion

    #region Change Admin Password
    public int ChangeAdminPassword(Admin a)
    {
        int result = 0;
        try
        {
            string _Proc = "UPDATE tbl_Admin SET [Password]=@Password WHERE AdminId=@AdminId";

            Database objDatabase = DatabaseFactory.CreateDatabase();
            DbCommand objDBCommand = objDatabase.GetSqlStringCommand(_Proc);

            objDatabase.AddInParameter(objDBCommand, "@Password", DbType.String, a.Password);
            objDatabase.AddInParameter(objDBCommand, "@AdminId", DbType.Int32, a.AdminId);

            result = objDatabase.ExecuteNonQuery(objDBCommand);
        }
        catch (Exception ex)
        {
            Console.WriteLine(ex.ToString());
        }
        return result;
    }
    #endregion

    #region Manage Users
    public int ManageUser(user u)
    {
        int result = 0;
        try
        {
            string _Proc = "IUD_User";
            Database objDatabase = DatabaseFactory.CreateDatabase();
            DbCommand objDBCommand = objDatabase.GetStoredProcCommand(_Proc);

            objDatabase.AddInParameter(objDBCommand, "@UserID", DbType.Int32, u.UserID);
            objDatabase.AddInParameter(objDBCommand, "@FullName", DbType.String, u.FullName);
            objDatabase.AddInParameter(objDBCommand, "@Email", DbType.String, u.Email);
            objDatabase.AddInParameter(objDBCommand, "@Mobile", DbType.String, u.Mobile);
            objDatabase.AddInParameter(objDBCommand, "@Password", DbType.String, u.Password);
            objDatabase.AddInParameter(objDBCommand, "@DeliveryAddress", DbType.String, u.DeliveryAddress);
            objDatabase.AddInParameter(objDBCommand, "@Profile", DbType.String, u.Profile);
            objDatabase.AddInParameter(objDBCommand, "@ReferralCode", DbType.String, u.ReferralCode);
            objDatabase.AddInParameter(objDBCommand, "@CreatedBy", DbType.String, u.CreatedBy);
            objDatabase.AddInParameter(objDBCommand, "@CreatedOn", DbType.String, u.CreatedOn);
            objDatabase.AddInParameter(objDBCommand, "@QueryString", DbType.String, u.QueryString);
            result = objDatabase.ExecuteNonQuery(objDBCommand);
        }
        catch (Exception ex)
        {
            HttpContext.Current.Trace.Warn("BlogSubCategory Error", ex.Message);
        }
        return result;
    }
    #endregion

    #region View Users
    public DataTable ViewUsers(user u)
    {
        DataTable dt = new DataTable();
        try
        {
            string _Proc = "proc_ShowUsers";
            Database objDatabase = DatabaseFactory.CreateDatabase();
            DbCommand objDBCommand = objDatabase.GetStoredProcCommand(_Proc);
            dt = objDatabase.ExecuteDataSet(objDBCommand).Tables[0];
            if (dt.Rows.Count == 0)
            {
                HttpContext.Current.Trace.Warn("DB Debug", "Not data found .");
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine(ex.ToString());
        }
        return dt;
    }
    #endregion

    #region Manage Mood
    public int ManageMood(mood m)
    {
        int result = 0;
        try
        {
            string _Proc = "proc_Mood"; // your stored procedure name
            Database objDatabase = DatabaseFactory.CreateDatabase();
            DbCommand objDBCommand = objDatabase.GetStoredProcCommand(_Proc);

            objDatabase.AddInParameter(objDBCommand, "@MoodId", DbType.Int32, m.MoodId);
            objDatabase.AddInParameter(objDBCommand, "@MoodName", DbType.String, m.MoodName);
            objDatabase.AddInParameter(objDBCommand, "@MoodImage", DbType.String, m.MoodImage);
            objDatabase.AddInParameter(objDBCommand, "@Status", DbType.String, m.Status);
            objDatabase.AddInParameter(objDBCommand, "@CreatedBy", DbType.String, m.CreatedBy);
            objDatabase.AddInParameter(objDBCommand, "@CreatedOn", DbType.String, m.CreatedOn);
            objDatabase.AddInParameter(objDBCommand, "@QueryString", DbType.String, m.QueryString);

            result = objDatabase.ExecuteNonQuery(objDBCommand);
        }
        catch (Exception ex)
        {
            HttpContext.Current.Trace.Warn("ManageMood Error", ex.Message);
        }
        return result;
    }
    #endregion

    #region View Mood
    public DataTable ViewMood(mood m)
    {
        DataTable dt = new DataTable();
        try
        {
            string _Proc = "proc_ShowMood";  // Stored procedure name
            Database objDatabase = DatabaseFactory.CreateDatabase();
            DbCommand objDBCommand = objDatabase.GetStoredProcCommand(_Proc);

            dt = objDatabase.ExecuteDataSet(objDBCommand).Tables[0];

            if (dt.Rows.Count == 0)
            {
                HttpContext.Current.Trace.Warn("DB Debug", "No mood data found.");
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine(ex.ToString());
        }
        return dt;
    }
    #endregion

    #region View Mood by ID
    public DataTable ViewMoodById(int m)
    {
        DataTable dt = new DataTable();
        try
        {
            string _Proc = "select * from tbl_Mood where MoodId="+m+"";  // Stored procedure name
            Database objDatabase = DatabaseFactory.CreateDatabase();
            DbCommand objDBCommand = objDatabase.GetSqlStringCommand(_Proc);


            dt = objDatabase.ExecuteDataSet(objDBCommand).Tables[0];

            if (dt.Rows.Count == 0)
            {
                HttpContext.Current.Trace.Warn("DB Debug", "No mood data found.");
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine(ex.ToString());
        }
        return dt;
    }
    #endregion

    #region Manage Food
    public int ManageFood(Food f)
    {
        int result = 0;
        try
        {
            string _Proc = "proc_ManageFood"; // Stored Procedure Name
            Database objDatabase = DatabaseFactory.CreateDatabase();
            DbCommand objDBCommand = objDatabase.GetStoredProcCommand(_Proc);

            // Add parameters
            objDatabase.AddInParameter(objDBCommand, "@QueryType", DbType.String, f.QueryType);
            objDatabase.AddInParameter(objDBCommand, "@FoodId", DbType.Int32, f.FoodId);
            objDatabase.AddInParameter(objDBCommand, "@MoodId", DbType.Int32, f.MoodId);
            objDatabase.AddInParameter(objDBCommand, "@FoodName", DbType.String, f.FoodName);
            objDatabase.AddInParameter(objDBCommand, "@FoodImage", DbType.String, f.FoodImage);
            objDatabase.AddInParameter(objDBCommand, "@Time", DbType.String, f.Time);
            objDatabase.AddInParameter(objDBCommand, "@Quantity", DbType.String, f.Quantity);
            objDatabase.AddInParameter(objDBCommand, "@Price", DbType.Decimal, f.Price);
            objDatabase.AddInParameter(objDBCommand, "@Discount", DbType.Decimal, f.Discount);
            objDatabase.AddInParameter(objDBCommand, "@CreatedBy", DbType.String, f.CreatedBy);

            // Execute SP
            result = objDatabase.ExecuteNonQuery(objDBCommand);
        }
        catch (Exception ex)
        {
            HttpContext.Current.Trace.Warn("ManageFood Error", ex.Message);
        }
        return result;
    }
    #endregion

    #region View Food with Mood
    public DataTable ViewFood(Food f)
    {
        DataTable dt = new DataTable();
        try
        {
            string _Proc = "proc_ViewFood"; // Stored procedure name
            Database objDatabase = DatabaseFactory.CreateDatabase();
            DbCommand objDBCommand = objDatabase.GetStoredProcCommand(_Proc);
            dt = objDatabase.ExecuteDataSet(objDBCommand).Tables[0];
        }
        catch (Exception ex)
        {
            HttpContext.Current.Trace.Warn("ViewFood Error", ex.Message);
        }
        return dt;
    }
    #endregion

    #region View Food by ID
    public DataTable ViewFoodById(int m)
    {
        DataTable dt = new DataTable();
        try
        {
            string _Proc = "select * from tbl_Food where FoodId=" + m + "";  // Stored procedure name
            Database objDatabase = DatabaseFactory.CreateDatabase();
            DbCommand objDBCommand = objDatabase.GetSqlStringCommand(_Proc);


            dt = objDatabase.ExecuteDataSet(objDBCommand).Tables[0];

            if (dt.Rows.Count == 0)
            {
                HttpContext.Current.Trace.Warn("DB Debug", "No mood data found.");
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine(ex.ToString());
        }
        return dt;
    }
    #endregion

    #region View Food by MoodId
    public DataTable ViewFoodByMoodId(int MoodId)
    {
        DataTable dt = new DataTable();
        try
        {
            string _Proc = "ViewFoodByMoodId";

            Database objDatabase = DatabaseFactory.CreateDatabase();
            DbCommand objDBCommand = objDatabase.GetStoredProcCommand(_Proc);
            objDatabase.AddInParameter(objDBCommand, "@MoodId", DbType.Int32, MoodId);

            dt = objDatabase.ExecuteDataSet(objDBCommand).Tables[0];
        }
        catch (Exception ex)
        {
            Console.WriteLine(ex.ToString());
        }
        return dt;
    }
    #endregion



}