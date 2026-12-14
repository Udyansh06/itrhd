<!--#include file="data.asp" -->

<%
 if session("email")="valid" then
session.Contents.Remove("email")
else
 response.Redirect("/")
 
end if
orderId=trim(fixquotes(request("orderId")))
 
set rsOrderuser=conn.execute("select * from payments where orderid='"&orderId&"'")
  if not rsOrderuser.eof then
    name=rsOrderuser("name")
    email=rsOrderuser("email")
    mobile=rsOrderuser("mobile")
     add1=rsOrderuser("add1")
      pancard=rsOrderuser("pancard")
    amount=rsOrderuser("amount")
    orderid=rsOrderuser("orderid")
    else
    response.Redirect("/")
    end if
%>
 <!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
<title>Thank you</title>
<link rel="stylesheet" type="text/css" href="css/font-awesome.min.css"/>
<link rel="stylesheet" type="text/css" href="css/owl.carousel.css"/>
<link rel="stylesheet" type="text/css" href="css/jquery-ui.css"/>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css"/>
<link rel="stylesheet" type="text/css" href="style.css"/>
<link rel="stylesheet" type="text/css" href="css/responsive.css"/>
<script type="text/javascript">  
        function PrintDiv() {  
            var divContents = document.getElementById("printdivcontent").innerHTML;  
            var printWindow = window.open('', '', 'height=500,width=800');  
            printWindow.document.write('<html><head><title>itrhddonationrec</title>');  
            printWindow.document.write('</head><body >');  
            printWindow.document.write(divContents);  
            printWindow.document.write('</body></html>');  
            printWindow.document.close();  
            printWindow.print();  
        }  
    </script> 
<script type = "text/javascript" >  
   window.history.forward();
    function noBack()
    {
        window.history.forward();
    }
</script> 
</head>
<body onLoad="noBack();" onpageshow="if (event.persisted) noBack();" onUnload="">
<div class="overlay-menu1"></div>
<div class="overlay-menu2"></div>
<div class="full-wraper">
<!--#include file="inc-header.asp"--> 
<!--Banner-->
<div class="container">
  <div class="page-header">
    <nav class="breadcrumb"> <a class="breadcrumb-item" href="/">Home</a><span class="breadcrumb-item active">Thank you</span></nav>
  </div>
  <div class="row">
    <h1 class="page-heading">Thank you</h1>
    <div class="col-lg-12">
      <div class="col-lg-6 address" id="printdivcontent" >
        <table style="color: green;">
          <tr><td><h4>Your donation has been received successfully.</h4></td></tr>
 </table>
        <table>
           
           <tr><td>Order Id :-</td><td><%=orderid %></td></tr>
           <tr><td>Name :-</td><td><%=name %></td></tr>
           <tr><td>Email :-</td><td><%=email %></td></tr>
           <tr><td>Mobile :-</td><td><%=mobile %></td></tr>
           <tr><td>Pan card no :-</td><td><%=pancard %></td></tr>
           <tr><td>Amount :-</td><td>Rs<%=amount %></td></tr>
           <tr><td>Address :-</td><td><%=add1 %></td></tr>
 
       </table>
       
      </div>
<br>
 <div class="clearfix"></div>
       <div> <input type="button" onclick="PrintDiv();" value="Print" />  </div>
      <div class="clearfix"></div>
    </div>
  </div>
  <!--#include file="inc-footer.asp"--> 
</div>
<script type="text/javascript" src="js/jquery-2.1.4.min.js"></script> 
<script type="text/javascript" src="js/owl.carousel.min.js"></script> 
    <script src="js/validate.js"></script>

<script type="text/javascript" src="js/jquery-ui.js"></script> 
<script><!--#include file="js/inc-script.js"--></script>
    
</body>
</html>

