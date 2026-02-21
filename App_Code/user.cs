using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for user
/// </summary>h
public class user
{
    public user()
    {
        //
        // TODO: Add constructor logic here
        //
    }

    private int _UserID;
    private string _FullName, _Email, _Mobile, _Password, _DeliveryAddress, _Profile, _ReferralCode, _CreatedOn, _CreatedBy, _QueryString;

    public int UserID
    {
        get { return _UserID; }
        set { _UserID = value; }
    }
    public string FullName
    {
        get { return _FullName; }
        set { _FullName = value; }
    }

    public string Email
    {
        get { return _Email; }
        set { _Email = value; }
    }

    public string Mobile
    {
        get { return _Mobile; }
        set { _Mobile = value; }
    }

    public string Password
    {
        get { return _Password; }
        set { _Password = value; }
    }

    public string DeliveryAddress
    {
        get { return _DeliveryAddress; }
        set { _DeliveryAddress = value; }
    }
    public string Profile
    {
        get { return _Profile; }
        set { _Profile = value; }
    }

    public string ReferralCode
    {
        get { return _ReferralCode; }
        set { _ReferralCode = value; }
    }

    public string CreatedOn
    {
        get { return _CreatedOn; }
        set { _CreatedOn = value; }
    }

    public string CreatedBy
    {
        get { return _CreatedBy; }
        set { _CreatedBy = value; }
    }
    public string QueryString
    {
        get { return _QueryString; }
        set { _QueryString = value; }
    }
}