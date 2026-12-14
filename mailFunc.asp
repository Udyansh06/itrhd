
<%
  
function sendEMail(fEmail,tEmail,cc,bcc,subject,message,fileName)
on error resume next
Dim ObjSendMail
Set ObjSendMail = CreateObject("CDO.Message")
ObjSendMail.Configuration.Fields.Item ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2 
ObjSendMail.Configuration.Fields.Item ("http://schemas.microsoft.com/cdo/configuration/smtpserver") ="email-smtp.ap-south-1.amazonaws.com"
ObjSendMail.Configuration.Fields.Item ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 465
ObjSendMail.Configuration.Fields.Item ("http://schemas.microsoft.com/cdo/configuration/smtpusessl") = true
ObjSendMail.Configuration.Fields.Item ("http://schemas.microsoft.com/cdo/configuration/smtpconnectiontimeout") = 60
ObjSendMail.Configuration.Fields.Item ("http://schemas.microsoft.com/cdo/configuration/smtpauthenticate") = 1
ObjSendMail.Configuration.Fields.Item ("http://schemas.microsoft.com/cdo/configuration/sendusername") ="AKIAXONH2HGCIVWWAIGG"
ObjSendMail.Configuration.Fields.Item ("http://schemas.microsoft.com/cdo/configuration/sendpassword") ="BGOKvf6nOWh+Iq3i/VMZQf0ubA6KblDtUCRS8RYOScOq"
ObjSendMail.Configuration.Fields.Update
ObjSendMail.From = "no-reply@iisindia.net"
		ObjSendMail.To = tEmail
		if cc<>"" then
		ObjSendMail.Cc =cc
		end if
		if bcc<>"" then
		ObjSendMail.BCc =bcc
		end if
	ObjSendMail.Subject = subject
if fileName <> "" then
        ObjSendMail.AddAttachment fileName  ''Server.MapPath("/Resume/"&fileName&"")
	end if
' we are sending a text email.. simply switch the comments around to send an html email instead
ObjSendMail.HTMLBody = message
'ObjSendMail.TextBody = "this is the body"
ObjSendMail.Send
Set ObjSendMail = Nothing
'

if err.number=0 then
sendEMail="Success"
else
sendEMail=err.description
end if

end function
%>