using Razorpay.Api;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class razorpaycheckout : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["iis_laundry"].ConnectionString);

    public string orderId;
    public string bookingid;
    public string amount;
    public string contact;
    public string name;
    public string product;
    public string email;
    public string curr;
    public string bookingidnot;
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
           if (Request.QueryString["bookingid"] != "" && Request.QueryString["bookingid"] != null)
            {
            string str = "select * from payments where orderid='" + Request.QueryString["bookingid"] + "'";
            SqlCommand cmd = new SqlCommand(str, con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            if (dt.Rows.Count > 0)
            {
                 
                    email = dt.Rows[0]["email"].ToString();
                    if (email == "alokiisindia.net@gmail.com")
                {
                    amount = (1 * 100).ToString();
                }
                else { 
                amount = (Convert.ToInt32(dt.Rows[0]["amount"]) * 100).ToString();
                }
                contact = dt.Rows[0]["mobile"].ToString();
                name = dt.Rows[0]["name"].ToString();
                    product = "ITRHD";
                bookingid = dt.Rows[0]["orderid"].ToString();
                 bookingidnot= dt.Rows[0]["orderid"].ToString();    
                Dictionary<string, object> input = new Dictionary<string, object>();
                input.Add("amount", amount);
                input.Add("currency", "INR");
                input.Add("payment_capture", 1);

                string key = "rzp_live_wxfph24C8UXvNY";
                string secret = "NRrC0UA4qczXBJfoUhvLCbX9";

                RazorpayClient client = new RazorpayClient(key, secret);

                ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
                Razorpay.Api.Order order = client.Order.Create(input);
                orderId = order["id"].ToString();

                SqlCommand cmdupdate = new SqlCommand("update payments set paymentid='" + orderId + "' where orderid='" + bookingid + "' ", con);
                con.Open();
                cmdupdate.ExecuteNonQuery();
                con.Close();
            }
            else
            {
                Response.Redirect("paynow.asp");
            }
              }
            else
            {
                Response.Redirect("paynow.asp");
            }
        }
        catch (Exception ex)
        {

            throw ex;
        }
    }
}