<!-- #include file="data.asp" -->
<!--#include file="mailFunc.asp"-->

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
 <head>
  <title>ITRHD</title>
 </head>

 <body>
  <%
Dim strResponse,destURL,http_obj,decResponse
Dim objpairs,storage,k

strResponse = Request.Form("encResp")
destURL = "https://www.itrhd.com/CCAUtil.aspx?encResponse=" + strResponse + "&act=DEC"
set http_obj=Server.CreateObject("Msxml2.ServerXMLHTTP.6.0")
http_obj.open "GET", destURL , false
http_obj.setRequestHeader "Content-type", "application/x-www-form-urlencoded"
http_obj.send 

decResponse = http_obj.ResponseText

set objPairs = Server.CreateObject("Scripting.Dictionary")
storage = Split(decResponse,"&")

For Each Item in storage
    Dim temp
    temp = Split(item,"=")
    objPairs.add temp(0), temp(1)
Next
order_id = objPairs.Item("order_id")
tracking_id = objPairs.Item("tracking_id")
bank_ref_no = objPairs.Item("bank_ref_no")
order_status = objPairs.Item("order_status")
failure_message = objPairs.Item("failure_message")
status_message = objPairs.Item("status_message")
amount = objPairs.Item("amount")
merchant_param1 = objPairs.Item("merchant_param1")
orderId=merchant_param1
conn.execute("update payments set msg='"&fixquotes(decResponse)&"' where id="&orderid)

if order_status="Success"  then
set rsrsUser=conn.execute("select * from payments where Id="&orderId&"")
if cBool(trim(rsrsUser("status"))) then
response.Redirect("index.asp")
else
conn.execute("update payments set status=1 where id="&orderid)
end if
 name=trim((rsrsUser("name")))
 email=trim(rsUser("email"))
 mobile=trim((rsUser("mobile")))
 add1=trim((rsUser("add1")))
pancard=trim((rsUser("pancard")))
amount=trim((rsUser("amount")))
 orderid=rsTotal("orderid")
  txtMSG="<table border='0' cellpadding='4' cellspacing='1' width='600'><tr><td colspan=3><b><font face='Arial' color='#616161' size='2'>Donate Now ITRHD : </font></b></td></tr>"&_
    "<tr><td valign='top' width='25'><strong><font color='#616161' size='2' face='Arial'>OrderId</font></strong></td><td width='10' valign='top'><strong><b><font face='Arial' color='#616161' size='2'>:</font></b></strong></td><td bgcolor='#FFFFFF' valign='top'><font size='2' face='Arial'>"&orderid&"</font></td></tr>"&_

"<tr><td valign='top' width='25'><strong><font color='#616161' size='2' face='Arial'>Name</font></strong></td><td width='10' valign='top'><strong><b><font face='Arial' color='#616161' size='2'>:</font></b></strong></td><td bgcolor='#FFFFFF' valign='top'><font size='2' face='Arial'>"&name&"</font></td></tr>"&_
"<tr><td valign='top'><strong><font color='#616161' size='2' face='Arial'>Email</font></strong></td><td width='10' valign='top'><strong><b><font face='Arial' color='#616161' size='2'>:</font></b></strong></td><td bgcolor='#FFFFFF' valign='top'><font size='2' face='Arial'>"&email&"</font></td></tr>"&_
"<tr><td valign='top'><strong><font color='#616161' size='2' face='Arial'>Mobile</font></strong></td><td width='10' valign='top'><strong><b><font face='Arial' color='#616161' size='2'>:</font></b></strong></td><td bgcolor='#FFFFFF' valign='top'><font size='2' face='Arial'>"&mobile&"</font></td></tr>"&_
"<tr><td valign='top'><strong><font color='#616161' size='2' face='Arial'>Amount</font></strong></td><td width='10' valign='top'><strong><b><font face='Arial' color='#616161' size='2'>:</font></b></strong></td><td bgcolor='#FFFFFF' valign='top'><font size='2' face='Arial'>"&amount&"</font></td></tr>"&_

"</table>" 
	' call sendEMail("alokiisindia.net@gmail,com",email,"alokiisindia.net@gmail,com","alokiisindia.net@gmail,com","ITRHD Donation Process Initiated",txtMSG,"")
response.Redirect("thankyou.asp?bookingid="&order_id)
else

response.redirect("error.asp?status_message="&status_message&"&failure_message="&failure_message&"&order_status="&order_status&"&bank_ref_no="&bank_ref_no&"&tracking_id="&tracking_id&"&order_id="&order_id)

end if
  %>
 </body>
</html>