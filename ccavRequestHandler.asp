<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
 <head>
  <title>ToyChamps</title>
</head>
<body>
<form>
<%
            
            Dim ccaRequest,encRequest,redirect_url
            Dim strAccessCode
            Dim url,ServerXmlHttp,strEncRequest
            
            For Each Item in Request.Form
                ccaRequest = ccaRequest  + Item + "=" + Request.Form(Item) + "&"
            Next
                
            strAccessCode = "AVZF01BD38BJ06FZJB"                   // put in the access code in the quotes provided as shared by ccavenue.
            url = "https://www.itrhd.com/CCAUtil.aspx?" + ccaRequest + "act=ENC"
          '  response.write url
			'response.End()
			Set ServerXmlHttp = Server.CreateObject("Msxml2.ServerXMLHTTP.6.0")
            ServerXmlHttp.open "GET", url ,false
            ServerXmlHttp.setRequestHeader "Content-Type", "application/x-www-form-urlencoded"
            ServerXmlHttp.send
            strEncRequest = ServerXmlHttp.ResponseText
           ' response.Write(strEncRequest)
           Response.Redirect "https://secure.ccavenue.com/transaction/transaction.do?command=initiateTransaction&encRequest=" + strEncRequest + "&access_code=" + strAccessCode 
 %>
   </form>
  </body>
 </html>