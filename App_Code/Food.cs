using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

/// <summary>
/// Summary description for Food
/// </summary>
public class Food
{
        public Food()
        {
            //
            // TODO: Add constructor logic here
            //
        }

        #region Private Variables
        public int foodid;
        public string foodname;
        public string foodimage;
        public string time;
        public string quantity;
        public decimal price;
        public decimal discount;
        public int moodid;
        public string moodname;
        public string createdon;
        public string createdby;
        public string querytype;
        #endregion

        #region Public Properties
        public int FoodId
        {
            get { return foodid; }
            set { foodid = value; }
        }

        public string FoodName
        {
            get { return foodname; }
            set { foodname = value; }
        }

        public string FoodImage
        {
            get { return foodimage; }
            set { foodimage = value; }
        }

        public string Time
        {
            get { return time; }
            set { time = value; }
        }

        public string Quantity
        {
            get { return quantity; }
            set { quantity = value; }
        }

        public decimal Price
        {
            get { return price; }
            set { price = value; }
        }

        public decimal Discount
        {
            get { return discount; }
            set { discount = value; }
        }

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

        public string QueryType
        {
            get { return querytype; }
            set { querytype = value; }
        }
        #endregion

}