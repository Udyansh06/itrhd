<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
<title>Indian Trust for Rural Heritage and Development (ITRHD)</title>
<link rel="stylesheet" type="text/css" href="css/font-awesome.min.css"/>
<link rel="stylesheet" type="text/css" href="css/owl.carousel.css"/>
<link rel="stylesheet" type="text/css" href="css/jquery-ui.css"/>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css"/>
<link rel="stylesheet" type="text/css" href="style.css"/>
<link rel="stylesheet" type="text/css" href="css/responsive.css"/>
</head>
<body>
<div class="overlay-menu1"></div>
<div class="overlay-menu2"></div>
<div class="full-wraper">
<!--#include file="inc-header.asp"--> 
<!--Banner-->
<div class="container">
  <div class="page-header">
    <nav class="breadcrumb"> <a class="breadcrumb-item" href="/">Home</a><span class="breadcrumb-item active">Online Donation Now</span></nav>
  </div>
  <div class="row">
    <h1 class="page-heading">Online Donation Now</h1>
    <div class="col-lg-12">
      <div class="col-lg-12 address">
        
        <h2>Pay Now</h2>
        <form name="formp" action="donations-next.asp" method="post" onsubmit="return validate()">
          <div class="form-group">
            <label for="exampleInputEmail1">Name*</label>
            <input type="text" class="form-control" id="txtname" name="txtname" aria-describedby="emailHelp" placeholder="Enter Name" />
          </div>
          <div class="form-group">
            <label for="exampleInputEmail1">Email address*</label>
            <input type="text" class="form-control" id="txtEmail" name="txtEmail" aria-describedby="emailHelp" placeholder="Enter email" />
          </div>
          <div class="form-group">
            <label for="exampleInputEmail1">Mobile Number*</label>
            <input type="text" class="form-control" id="txtMobile" name="txtMobile" aria-describedby="emailHelp" placeholder="Enter Number" />
          </div>
             <div class="form-group">
            <label for="exampleInputEmail1">Pan Card Number</label>
            <input type="text" class="form-control" id="txtpancardno" name="txtpancardno" aria-describedby="emailHelp" placeholder="Enter Pan Card Number"  />
          </div>
             <div class="form-group">
            <label for="exampleInputEmail1">Address*</label>
            <input type="text" class="form-control" id="txtaddress" name="txtaddress" aria-describedby="emailHelp" placeholder="Enter Address"  />
          </div>
             <div class="form-group">
            <label for="exampleInputEmail1">Amount INR*</label>
            <input type="text" class="form-control" id="txtamount" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;" name="txtamount" aria-describedby="emailHelp" placeholder="Enter Amount"  />
          </div>
         <!-- <div class="form-group">
            <label for="exampleTextarea">Note*</label>
            <textarea class="form-control" id="txtMessage" name="txtMessage" rows="3" placeholder="Enter Note"></textarea>
          </div>-->
             <div class="form-group">
            <label for="exampleTextarea">Verification Code</label>
         <img src="aspcaptcha.asp" border="0">
          </div>
             <div class="form-group">
            <label for="exampleTextarea">Please enter above code</label>
         <input name="strCAPTCHA" type="text" class="inp form-control" id="strCAPTCHA" size="10" style="width:70px;">
          </div>
            <input type="submit" name="btnsubmit" class="btn btn-primary" value="Submit" class="d_btn" />
           <p>*All fields are mandatory.</p>
             <div id="lblprocess4"></div>
        </form>
      </div>
    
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
     <script>
function validate()
{
        var fieldval,fieldName;	 	
	fieldval = document.formp.txtname;
	fieldName = "Name";
	if(fieldval.value=="")
	{
 alert("Please Enter " + fieldName + " !.. ");
	fieldval.style.border='1px solid #a21f3b';
	fieldval.focus();
	return false;
	}
	else 
	{
	fieldval.style.border='none';	
	}
fieldval = document.formp.txtEmail;
        fieldName = "Email";
if(fieldval.value=="")
	{
	    alert("Please Enter " + fieldName + " !.. ");
	fieldval.style.border='1px solid #a21f3b';	
	fieldval.focus();
	return false;
	}
	else 
	{
	fieldval.style.border='none';	
	}

if (IsEmail(fieldval.value) == "") {
	    alert("Invalid E-mail ID");
		fieldval.style.border='1px solid #a21f3b';
	    fieldval.focus();
	    return false;
	}
	else 
	{
	fieldval.style.border='none';	
	}
 

	 fieldval = document.formp.txtMobile;
	fieldName = "Mobile";
	if(fieldval.value=="")
	{
	    alert("Please Enter " + fieldName + " !.. ");
	fieldval.style.border='1px solid #a21f3b';	
	fieldval.focus();
	return false;
	}
	else 
	{
	fieldval.style.border='none';	
	}
	
	 if (Ismobie(fieldval.value) == "") {
	   alert("InValide Mobile Number");
		fieldval.style.border='1px solid #a21f3b';
	    fieldval.focus();
	    return false;
	}
	else 
	{
	fieldval.style.border='none';	
	}
	
//       if(document.getElementById("txtpancardno").value=="")
//	{
//		alert("Please enter your pancard");
//		document.getElementById("txtpancardno").style.border='1px solid #a21f3b';
//		document.getElementById("txtpancardno").focus();
//		return false;
//	}
//	else
//	{
//		document.getElementById("txtpancardno").style.border='none';
//	}
	 
	if(document.getElementById("txtaddress").value=="")
	{
		 alert("Please enter your address");
		document.getElementById("txtaddress").style.border='1px solid #a21f3b';
		document.getElementById("txtaddress").focus();
		return false;
	}
	else
	{
		document.getElementById("txtaddress").style.border='none';
	}
	
	if(document.getElementById("txtamount").value=="")
	{
		 alert("Please enter amount.");
		document.getElementById("txtamount").style.border='1px solid #a21f3b';
		document.getElementById("txtamount").focus();
		return false;
	}
	else
	{
		document.getElementById("txtamount").style.border='none';
	}	
	
      

    if(document.getElementById("strCAPTCHA").value=="")
	{
		alert("Please enter CAPTCHA.");
		document.getElementById("strCAPTCHA").style.border='1px solid #a21f3b';
		document.getElementById("strCAPTCHA").focus();
		return false;
	}
	else
	{
		document.getElementById("strCAPTCHA").style.border='none';
	}
        
	
	return true;
}
function echeck(str) {
		var at="@"
		var dot="."
		var lat=str.indexOf(at)
		var lstr=str.length
		var ldot=str.indexOf(dot)
		if (str.indexOf(at)==-1){
		   alert("Invalid E-mail ID");
		   return false
		}
		if (str.indexOf(at)==-1 || str.indexOf(at)==0 || str.indexOf(at)==lstr){
		   alert("Invalid E-mail ID");
		   return false;
		}
		if (str.indexOf(dot)==-1 || str.indexOf(dot)==0 || str.indexOf(dot)==lstr){
		    alert("Invalid E-mail ID");
		    return false;
		}

		 if (str.indexOf(at,(lat+1))!=-1){
		    alert("Invalid E-mail ID");
		    return false;
		 }
		 if (str.substring(lat-1,lat)==dot || str.substring(lat+1,lat+2)==dot){
		    alert("Invalid E-mail ID");
		    return false;
		 }
		 if (str.indexOf(dot,(lat+2))==-1){
		    alert("Invalid E-mail ID");
		    return false;
		 }
		 if (str.indexOf(" ")!=-1){
		    alert("Invalid E-mail ID");
		    return false;
		 }
 		 return true					
	}
var digits = "0123456789";
function isInteger(s)
{   var i;

    for (i = 0; i < s.length; i++)
    {   
        var c = s.charAt(i);
       if(digits.indexOf(c)<0)
	   {
	   return false
	   exit();
	   }
    }
    return true;
}
function IsEmail(email) {
    var regex = /^([a-zA-Z0-9_.+-])+\@(([a-zA-Z0-9-])+\.)+([a-zA-Z0-9]{2,4})+$/;
    return regex.test(email);
}
        function Ismobie(input) {
    var RE = /^\d{10}$/;
    return (RE.test(input));
}
        function IsZip(input) {
    var RE = /\(?([1-9]{1})\)?([0-9]{5})/;
    return (RE.test(input));
}
         var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            document.getElementById("txtamount").value=="";
            return ret;
        }
</script>
</body>
</html>
