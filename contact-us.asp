<!-- #include file="data.asp" -->
<!-- #include file="mailFunc.asp" -->
<%
' ---- Enquiry form handler (posts to this same page) ----
Dim vName, vEmail, vPhone, vAddr, formStatus, formText
vName = "" : vEmail = "" : vPhone = "" : vAddr = "" : formStatus = "" : formText = ""

If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
  vName  = Left(Trim(Request.Form("txtName4")), 120)
  vEmail = Left(Trim(Request.Form("txtEmail4")), 150)
  vPhone = Left(Trim(Request.Form("txtMobile4")), 30)
  vAddr  = Left(Trim(Request.Form("txtMessage4")), 1500)

  If Trim(Request.Form("website")) <> "" Then
    ' Hidden spam-trap field was filled: pretend success, send nothing.
    formStatus = "ok"
  ElseIf vName = "" Or vEmail = "" Or vPhone = "" Or vAddr = "" Then
    formStatus = "error" : formText = "Please fill in all fields."
  ElseIf InStr(vEmail, "@") < 2 Or InStr(vEmail, ".") = 0 Or InStr(vEmail, " ") > 0 Or InStr(vEmail, vbCr) > 0 Or InStr(vEmail, vbLf) > 0 Then
    formStatus = "error" : formText = "Please enter a valid email address."
  Else
    Dim safeName, mailBody, mailResult
    safeName = Replace(Replace(vName, vbCr, " "), vbLf, " ")
    mailBody = "<p><strong>Name:</strong> " & Server.HTMLEncode(vName) & "</p>" & _
               "<p><strong>Email:</strong> " & Server.HTMLEncode(vEmail) & "</p>" & _
               "<p><strong>Contact number:</strong> " & Server.HTMLEncode(vPhone) & "</p>" & _
               "<p><strong>Address / message:</strong><br />" & Replace(Server.HTMLEncode(vAddr), vbLf, "<br />") & "</p>"
    mailResult = sendEMail("no-reply@iisindia.net", "mail.itrhd@gmail.com", "", "", "ITRHD website enquiry from " & safeName, mailBody, "")
    If mailResult = "Success" Then
      formStatus = "ok"
      vName = "" : vEmail = "" : vPhone = "" : vAddr = ""
    Else
      formStatus = "error" : formText = "Sorry, your enquiry could not be sent. Please email us directly at mail.itrhd@gmail.com."
    End If
  End If
End If
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Contact Us &#8212; ITRHD</title>
<meta name="description" content="Contact the Indian Trust for Rural Heritage and Development (ITRHD): registered office address, phone numbers, email, working hours and an enquiry form.">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Public+Sans:wght@400;500;600;700&amp;family=Source+Serif+4:wght@500;600;700&amp;display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/itrhd-ui.css">
</head>
<body>

<!-- #include file="ui-header.asp" -->

<header class="page-head">
  <div class="wrap">
    <nav class="crumbs" aria-label="Breadcrumb">
      <a href="index.asp">Home</a>
      <span aria-current="page">Contact Us</span>
    </nav>
    <h1 class="page-title reveal is-visible">Contact Us</h1>
  </div>
</header>

<main id="main" class="page-body">
  <div class="wrap contact">

    <div class="contact__main">
      <dl class="kv reveal">
        <div>
          <dt>Address</dt>
          <dd>Registered Office<br>C-56, Nizamuddin East,<br>New Delhi &#8211; 110013</dd>
        </div>
        <!--
        <div>
          <dt>Address</dt>
          <dd>Delhi Office<br>435, Ground Floor, Mathura Road, Jangpura,<br>New Delhi &#8211; 110014</dd>
        </div>
        -->
        <div>
          <dt>Office Number</dt>
          <dd><a href="tel:01142631755">011-42631755</a> &amp; <a href="tel:+918527161730">+91-8527161730</a></dd>
        </div>
        <div>
          <dt>E-mail</dt>
          <dd><a href="mailto:mail.itrhd@gmail.com">mail.itrhd@gmail.com</a></dd>
        </div>
        <div>
          <dt>Working days</dt>
          <dd>Monday to Friday</dd>
        </div>
        <div>
          <dt>Timings</dt>
          <dd>09:45 AM to 05:30 PM</dd>
        </div>
      </dl>

      <h2 class="people__title reveal" id="enquiry">Send Enquiry</h2>
<%
If formStatus = "ok" Then
  Response.Write "<p class=""notice"" role=""status"">Thank you. Your enquiry has been sent. We will get back to you soon.</p>"
ElseIf formStatus = "error" Then
  Response.Write "<p class=""notice notice--error"" role=""alert"">" & Server.HTMLEncode(formText) & "</p>"
End If
%>
      <form class="form reveal" method="post" action="contact-us.asp#enquiry">
        <div class="field">
          <label for="txtName4">Name*</label>
          <input type="text" id="txtName4" name="txtName4" placeholder="Enter Name" required maxlength="120" autocomplete="name" value="<%=Server.HTMLEncode(vName)%>">
        </div>
        <div class="field">
          <label for="txtEmail4">Email address*</label>
          <input type="email" id="txtEmail4" name="txtEmail4" placeholder="Enter email" required maxlength="150" autocomplete="email" value="<%=Server.HTMLEncode(vEmail)%>">
        </div>
        <div class="field">
          <label for="txtMobile4">Contact Number*</label>
          <input type="tel" id="txtMobile4" name="txtMobile4" placeholder="Enter Number" required maxlength="30" autocomplete="tel" value="<%=Server.HTMLEncode(vPhone)%>">
        </div>
        <div class="field">
          <label for="txtMessage4">Address*</label>
          <textarea id="txtMessage4" name="txtMessage4" rows="4" placeholder="Enter Address" required maxlength="1500"><%=Server.HTMLEncode(vAddr)%></textarea>
        </div>
        <div class="hp" aria-hidden="true">
          <label for="website">Leave this field empty</label>
          <input type="text" id="website" name="website" tabindex="-1" autocomplete="off">
        </div>
        <button type="submit" class="btn btn--primary">Submit</button>
        <p class="form__note">*All fields are mandatory.</p>
      </form>
    </div>

    <aside class="contact__map reveal" aria-labelledby="map-title">
      <h2 class="people__title" id="map-title">Our Location</h2>
      <div class="map">
        <iframe title="Map showing the ITRHD office in Nizamuddin East, New Delhi" loading="lazy" referrerpolicy="no-referrer-when-downgrade" allowfullscreen src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d1041.5568673038595!2d77.2507901847157!3d28.58880268327327!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x390ce30588ff3eb3%3A0x2ddebef61271af87!2sITRHD!5e0!3m2!1sen!2sin!4v1501059859982"></iframe>
      </div>
    </aside>

  </div>
</main>

<!-- #include file="ui-footer.asp" -->
</body>
</html>
