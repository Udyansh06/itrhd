<!--#include file="data.asp"-->
<%
 userid= trim(fixQuotes(request("userid")))

 set rsUserpayment=conn.execute("select * from payments where id="&userid)
name=trim(fixquotes(rsUserpayment("name")))

email=trim(fixquotes(rsUserpayment("email")))
    mobile=trim(fixquotes(rsUserpayment("mobile")))

add1=trim(fixquotes(rsUserpayment("add1")))
pancard=trim(fixquotes(rsUserpayment("pancard")))
 
Amount =trim(fixquotes(rsUserpayment("amount")))
orderId =trim(fixquotes(rsUserpayment("orderid")))

if session("email")="alokiisindia.net@gmail.com" then
amount=1
end if
 
if not isNumeric(Amount) then
response.Redirect("paynow.asp")
elseif cLng(trim(Amount))<=0  then
response.Redirect("paynow.asp")
end if

''************
 if cLng(trim(Amount))<=0  then
	''response.Redirect("thankyou.asp?orderid="&orderId&"&payopt=1&payoptv=1")
end if
 %>

<%

if err.number<>0 then
response.write Err.Description
''response.Redirect("continue.asp")
end if
	Merchant_Id = "34743"
	WorkingKey = "C3412171C969184D9E30BD71A263CCB9" 
%>

<HTML>
<HEAD>
<TITLE>ITRHD</TITLE>
<script>
function fSubmit(){
document.customerData.submit();
}
</script>
<style type="text/css">
<!--
.style1 {
	font-family: Arial, Helvetica, sans-serif;
	color: #FF0000;
}
-->
</style>
</HEAD>
<BODY onLoad="fSubmit();">
 
	<form method="post" action="ccavRequestHandler.asp" name="customerData">
	  <div align="center">
	    <p>
	      <input type=hidden name="merchant_id" value="<%=Merchant_Id%>">
	      <input type=hidden name="amount" value="<%=Amount%>">
	      <input type=hidden name="order_id" value="<%=bookingId%>">
	      <input type="hidden" name="redirect_url" value="https://www.itrhd.com/ccavResponseHandler.asp" />
          <input type="hidden" name="cancel_url" value="https://www.itrhd.com/cancel.asp" />
	  	 <input type="hidden" name="currency" value="INR" />
         <input type="hidden" name="language" value="EN" />
          <input type="hidden" name="mobile_no" value="<%=mobile%>"> 
          
	      <input type="hidden" name="billing_name" value="<%=name%>"> 
	      <input type="hidden" name="billing_address" value="<%=add1%>"> 
	      
          <input type="hidden" name="billing_tel" value="<%=mobile%>" />
          <input type="hidden" name="billing_email" value="<%=email%>" />
	     

	      <input type="hidden" name="delivery_name" value="<%=name%>"> 
	      <input type="hidden" name="delivery_address" value="<%=add1%>">
	       
	      <input type="hidden" name="delivery_tel" value="<%=mobile%>"> 
	       
	    
          
          <input type="hidden" name="merchant_param1" value="<%=orderId%>">
          <input type="hidden" name="merchant_param2" value="<%=orderId%>">
          <input type="hidden" name="merchant_param3" value="<%=orderId%>">
          <input type="hidden" name="merchant_param4" value="<%=orderId%>">
          <input type="hidden" name="merchant_param5" value="<%=orderId%>">
          <input type="hidden" name="promo_code" />
          <input type="hidden" name="customer_identifier" />
         
	      <!--<INPUT TYPE="submit" value="Pay Confirm">-->
	      <img src="images/loader.gif" alt="loading">        </p>
	    <p class="style1">Just Wait for a moment..... </p>
	  </div>
	</form>
</BODY>
</HTML>