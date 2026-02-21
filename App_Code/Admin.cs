using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Admin
/// </summary>
public class Admin
{
    public Admin()
    {
        //
        // TODO: Add constructor logic here
        //
    }


    private int _AdminId;
    private string _AdminName, _Address, _MobileNo, _EmailId, _Password, _Createdby,_Profile, _Createdon, _QueryString;

    public int AdminId
    {
        get { return _AdminId; }
        set { _AdminId = value; }
    }
    public string AdminName
    {
        get { return _AdminName; }
        set { _AdminName = value; }
    }

    public string Address
    {
        get { return _Address; }
        set { _Address = value; }
    }

    public string MobileNo
    {
        get { return _MobileNo; }
        set { _MobileNo = value; }
    }

    public string EmailId
    {
        get { return _EmailId; }
        set { _EmailId = value; }
    }

    public string Password
    {
        get { return _Password; }
        set { _Password = value; }
    }
    public string Profile
    {
        get { return _Profile; }
        set { _Profile = value; }
    }

    public string CreatedBy
    {
        get { return _Createdby; }
        set { _Createdby = value; }
    }

    public string CreatedOn
    {
        get { return _Createdon; }
        set { _Createdon = value; }
    }

    public string QueryString
    {
        get { return _QueryString; }
        set { _QueryString = value; }
    }


}