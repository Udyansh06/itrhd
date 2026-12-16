<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Online Donation Now &#8212; ITRHD</title>
<meta name="description" content="Make an online donation to the Indian Trust for Rural Heritage and Development (ITRHD).">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Public+Sans:wght@400;500;600;700&amp;family=Source+Serif+4:wght@500;600;700&amp;display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/itrhd-ui.css">
<style>
  .paynow { max-width: 620px; }
  .paynow__captcha {
    display: block;
    height: 40px;
    width: auto;
    border: 1px solid rgba(0, 0, 0, 0.15);
    border-radius: 4px;
    background: #fff;
  }
  .paynow__captcha-input { max-width: 140px; }
</style>
</head>
<body>

<!-- #include file="ui-header.asp" -->

<header class="page-head">
  <div class="wrap">
    <nav class="crumbs" aria-label="Breadcrumb">
      <a href="index.asp">Home</a>
      <span aria-current="page">Online Donation Now</span>
    </nav>
    <h1 class="page-title reveal is-visible">Online Donation Now</h1>
  </div>
</header>

<main id="main" class="page-body">
  <div class="wrap">
    <div class="paynow">
      <h2 class="people__title reveal">Pay Now</h2>

      <form class="form reveal" name="formp" action="donations-next.asp" method="post" onsubmit="return validate()">
        <div class="field">
          <label for="txtname">Name*</label>
          <input type="text" id="txtname" name="txtname" aria-describedby="emailHelp" />
        </div>

        <div class="field">
          <label for="txtEmail">Email address*</label>
          <input type="text" id="txtEmail" name="txtEmail" aria-describedby="emailHelp" />
        </div>

        <div class="field">
          <label for="txtMobile">Mobile Number*</label>
          <input type="text" id="txtMobile" name="txtMobile" aria-describedby="emailHelp" />
        </div>

        <div class="field">
          <label for="txtpancardno">Pan Card Number</label>
          <input type="text" id="txtpancardno" name="txtpancardno" aria-describedby="emailHelp" style="text-transform: uppercase;" />
        </div>

        <div class="field">
          <label for="txtaddress">Address*</label>
          <input type="text" id="txtaddress" name="txtaddress" aria-describedby="emailHelp" />
        </div>

        <div class="field">
          <label for="txtamount">Amount INR*</label>
          <input type="text" id="txtamount" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;" name="txtamount" aria-describedby="emailHelp" />
        </div>

        <!-- <div class="field">
          <label for="txtMessage">Note*</label>
          <textarea id="txtMessage" name="txtMessage" rows="3" placeholder="Enter Note"></textarea>
        </div> -->

        <div class="field">
          <label>Verification Code</label>
          <img src="aspcaptcha.asp" border="0" alt="Verification Code" class="paynow__captcha">
        </div>

        <div class="field">
          <label for="strCAPTCHA">Please enter above code</label>
          <input name="strCAPTCHA" type="text" class="inp paynow__captcha-input" id="strCAPTCHA" size="10">
        </div>

        <input type="submit" name="btnsubmit" class="btn btn--primary" value="Submit" />
        <p class="form__note">*All fields are mandatory.</p>
        <div id="lblprocess4"></div>
      </form>
    </div>
  </div>
</main>

<!-- #include file="ui-footer.asp" -->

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
