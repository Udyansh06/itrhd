<!-- #include file="data.asp" -->
<!-- #include file="mailFunc.asp" -->
<%
on error resume next
if Request.ServerVariables("REQUEST_METHOD") = "POST" then
Dim strCAPTCHA
	strCAPTCHA = Trim(Request("strCAPTCHA"))
	if CheckCAPTCHA(strCAPTCHA) = true then
	Name=trim(fixQuotes(request("txtname")))
	email=trim(fixQuotes(request("txtemail")))
	mobile=trim(fixQuotes(request("txtmobile")))
	add1=trim(fixQuotes(request("txtaddress")))
	pancardno=trim(fixQuotes(request("txtpancardno")))
	 
	amount=trim(fixQuotes(request("txtamount")))
		'if not isNumeric(amount)  then
			'response.Redirect("paynow.asp")
			'end if

			''if cDbl(amount) < 100 then
			''response.Redirect("donate-now.asp")
			''end if
	 Dim MyNewRandomNum
Randomize
MyNewRandomNum = (Rnd * 1000)	
	id1=findMaxId("id","Payments")
	billno="ITRHD00"&id1
	tid=id1&"ITRHD"&cLng(MyNewRandomNum)
'session("Amount")=amount
'Session("trackId")=tid
'Session("billno")=billno
Session("email")="valid"
 'Session("mobile")=mobile

	ip=Request.ServerVariables("REMOTE_ADDR")
	sqlInsert="insert into payments(id,Name,email,mobile,add1,pancard,amount,ip,orderid) values("&id1&",'"&name&"','"&email&"','"&mobile&"','"&add1&"','"&pancardno&"',"&amount&",'"&ip&"','"&tid&"')"
	'response.write sqlInsert
    'Response.End
	conn.execute(sqlInsert)
  response.Redirect("razorpaycheckout.aspx?bookingid="&tid)
 	'response.Redirect("pay.asp?userid="&id1)
      'response.Redirect "index.asp"
	else
	response.Redirect "paynow.asp?capt=invalid"
	end if	
	else
	response.Redirect "paynow.asp"
  
	end if
	
	Function CheckCAPTCHA(valCAPTCHA)
	SessionCAPTCHA = Trim(Session("CAPTCHA"))
	Session("CAPTCHA") = vbNullString
	if Len(SessionCAPTCHA) < 1 then
        CheckCAPTCHA = False
        exit function
    end if
	if CStr(SessionCAPTCHA) = CStr(valCAPTCHA) then
	    CheckCAPTCHA = True
	else
	    CheckCAPTCHA = False
	end if
End Function
%>
