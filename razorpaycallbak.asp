<!-- #include file="data.asp" -->
 <!-- #include file="mailFunc.asp" -->

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>Response handler</title>
</head>

<body>
<%
if session("email")="valid" then
session.Contents.Remove("email")
else
 response.Redirect("/")
 
end if
     order_id=trim(fixquotes(request("order_id")))
 
      set rsgetresult=conn.execute("select * from payments where orderid='"&order_id&"'")
     if not rsgetresult.eof then
    name=rsgetresult("name")
    email=rsgetresult("email")
    mobile=rsgetresult("mobile")
    amount=rsgetresult("amount")
    pancard=rsgetresult("pancard")
    add1=rsgetresult("add1")
 str="<table width='750' border='0' align='center' cellpadding='0' cellspacing='0' style='border:1px solid #ccc; padding:15px;'><tr>  <td width='250' colspan='3'><p style='font-size:28px; color:#000000; margin:0 0 0px 0px; font-family:'Times New Roman', Times, serif; font-weight:700; padding-bottom:5px;'><img src='https://www.itrhd.com/img/logo.jpg'  width='100'  alt='' /></p>   <p style='font-size:28px; color:#000000; margin:0 0 0px 0px; font-family:'Times New Roman', Times, serif; font-weight:700; padding-bottom:10px;'><em>Dear "&name&", </em></p>"
str1=str&"<p style='font-family:Arial, Helvetica, sans-serif; font-size:12px; padding-bottom:5px;'>We want to express our sincere gratitude for your support. Your donation of Rs "&amount&" will help in conserving and nurturing the rural heritage that plays a significant role in the economic development of the rural areas.  <br><br>Making a donation is an effective way to ensure the livelihood of the residents in their traditional habitat and increase the pride & self-confidence of the entire community.<br /><br />We thank you for your generosity and trust in our work.<br /><br />With best regards.<br />S.K. Misra, Chairman <br /><a href='https://www.itrhd.com/'>www.itrhd.com</a>  </p>"
strEmail=str1

 
if name<>""  and email<>""  then
call sendEMail("acapoor2@gmail.com",email ,"acapoor2@gmail.com","jagmohan.tyagi@gmail.com,stuti@iisindia.net","Donation received on  ITRHD Website",strEmail,"")
    'jagmohan.tyagi@gmail.com
 

end if
    end if
 Response.Redirect("thankyou.asp?orderId="&order_id&"")
    %>
</body>
</html>
