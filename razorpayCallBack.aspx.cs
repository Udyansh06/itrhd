using Razorpay.Api;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class razorpayCallBack : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["iis_laundry"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            string paymentId = Request.Form["razorpay_payment_id"];
            string orderId = Request.Form["razorpay_order_id"];
            string signature = Request.Form["razorpay_signature"];

            string key = "rzp_live_wxfph24C8UXvNY";
            string secret = "NRrC0UA4qczXBJfoUhvLCbX9";

            RazorpayClient client = new RazorpayClient(key, secret);

            Dictionary<string, string> attributes = new Dictionary<string, string>();

            attributes.Add("razorpay_payment_id", paymentId);
            attributes.Add("razorpay_order_id", orderId);
            attributes.Add("razorpay_signature", signature);

            Utils.verifyPaymentSignature(attributes);
            pTxnId.InnerText = paymentId;
            pOrderId.InnerText = orderId;
            string str = "select orderid from payments where paymentid='" + pOrderId.InnerText + "'";
            
            SqlCommand cmd = new SqlCommand(str, con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            if (dt.Rows.Count > 0)
            {
                string strupdate = "update payments set status=1,msg='Orderid="+ pOrderId.InnerText + "Paymentid="+ pTxnId.InnerText + "'  where paymentid='" + pOrderId.InnerText + "'";
               
            SqlCommand cmdupdate = new SqlCommand(strupdate, con);
 con.Open();
              int i=  cmdupdate.ExecuteNonQuery();
con.Close();
 
                if (i > 0) { 
                Response.Redirect("razorpaycallbak.asp?order_id=" + dt.Rows[0]["orderid"] + "");
                }
                else
                {
                    Response.Redirect("paynow.asp");
                }
            }
                h1Message.InnerText = "Transaction Successfull";
        }
        catch (Exception)
        {
            h1Message.InnerText = "Transaction Unsuccessfull";
             
        }
    }
}