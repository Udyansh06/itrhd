<%@ Page Language="C#" AutoEventWireup="true" CodeFile="razorpaycheckout.aspx.cs" Inherits="razorpaycheckout" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script> 
        <script type="text/javascript">
             $(document).ready(function () {
                 $(".razorpay-payment-button").submit();
             }); 
 $(".close").click(function(){
  alert("The paragraph was clicked.");
            });
            function ref() {
location.reload()
            }
       </script>
</head>
<body>  
    <form action="razorpayCallBack.aspx" method="post" style="display:none;">
        <script
            src="https://checkout.razorpay.com/v1/checkout.js"
            data-key="rzp_live_wxfph24C8UXvNY"
            data-amount="<%=amount%>"
            data-name="<%=name%>"
            data-description="ITRHD"
            data-order_id="<%=orderId%>"
            data-image="img/logo.jpg"
            data-button="Pay with Razorpay"
            data-prefill.name="<%=name%>"
            data-prefill.email="<%=email%>"
            data-prefill.contact="<%=contact%>"
            data-notes.bookingidnot="<%=bookingidnot%>"
            data-theme.color="#233f1c">
        </script>
        
          
    </form>
<h3   style="text-align:center; margin-top:300px;"> <img src="images/loader.jpg" alt="loading">        </p>
	    <p class="style1">Just Wait for a moment..... </p></h3> 
         <h3   style="text-align:center; margin-top:50px;">  <a href="javascript:;">Back to itrhd.com</a></h3> 

</body>
</html>
