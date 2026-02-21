using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for mood
/// </summary>
public class mood
{
    public mood()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    #region Private Variables
    public int moodid;
    public string moodname;
    public string moodimage;
    public string status;
    public string createdon;
    public string createdby;
    public string querystring;
    #endregion
    public int MoodId
    {
        get { return moodid; }
        set { moodid = value; }
    }

    public string MoodName
    {
        get { return moodname; }
        set { moodname = value; }
    }
    public string MoodImage
    {
        get { return moodimage; }
        set { moodimage = value; }
    }
    public string Status
    {
        get { return status; }
        set { status = value; }
    }
    public string CreatedOn
    {
        get { return createdon; }
        set { createdon = value; }
    }
    public string CreatedBy
    {
        get { return createdby; }
        set { createdby = value; }
    }
    public string QueryString
    {
        get { return querystring; }
        set { querystring = value; }
    }

}