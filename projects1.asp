<!-- #include file="data.asp" -->
<%
' Accept only whole-number ids (the old page pasted raw request values into SQL).
Function ToId(v)
  Dim t, i, ok
  t = Trim(v & "")
  ok = (Len(t) > 0 And Len(t) < 10)
  For i = 1 To Len(t)
    If Mid(t, i, 1) < "0" Or Mid(t, i, 1) > "9" Then ok = False
  Next
  If ok Then ToId = CLng(t) Else ToId = 0
End Function

Dim catid, subcatid, focid, rsCat, rsSub, catName, subName, pageTitle, trail
catid    = ToId(Request("catid"))
subcatid = ToId(Request("subcatid"))
focid    = ToId(Request("fid"))

Set rsCat = conn.execute("select id,categoryname from projectcategory where status=1 and id=" & catid)
If rsCat.EOF Then
  Response.Redirect("index.asp")
  Response.End
End If
catName = rsCat("categoryname")
Set rsSub = conn.execute("select id,catid,subcategoryname from projectsubcategory where status=1 and id=" & subcatid)
If rsSub.EOF Then
  Response.Redirect("index.asp")
  Response.End
End If
subName = rsSub("subcategoryname")

If catid = 1 Then pageTitle = "Primary Projects" Else pageTitle = subName
trail = catName
If catid <> 1 Then trail = catName & " - " & subName

' Side list + project rows
Dim rsNav, rsProj, navLabel
If catid = 1 Then
  navLabel = "Primary projects"
  Set rsNav  = conn.execute("select id,subcategoryname from projectsubcategory where status=1 and catid=1")
  Set rsProj = conn.execute("select title,details from project_management where status=1 and catid=1 and subcatid=" & subcatid)
Else
  navLabel = "Sections"
  Set rsNav = conn.execute("select id,subsubcategoryname from projectsubsubcategory where status=1 and catid=" & catid & " and subcatid=" & subcatid & " order by id desc")
  If focid = 0 And Not rsNav.EOF Then focid = CLng(rsNav("id"))
  Set rsProj = conn.execute("select title,details from project_management where status=1 and subsubcatid=" & focid)
End If
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title><%=pageTitle%> &#8212; Projects &#8212; ITRHD</title>
<meta name="description" content="Projects of the Indian Trust for Rural Heritage and Development (ITRHD): heritage conservation, craft revival and community development in rural India.">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Public+Sans:wght@400;500;600;700&amp;family=Source+Serif+4:wght@500;600;700&amp;display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/itrhd-ui.css">
<link rel="stylesheet" href="css/prettyPhoto.css">
</head>
<body>

<!-- #include file="ui-header.asp" -->

<header class="page-head">
  <div class="wrap">
    <nav class="crumbs" aria-label="Breadcrumb">
      <a href="index.asp">Home</a>
      <span>Projects</span>
      <span aria-current="page"><%=trail%></span>
    </nav>
    <h1 class="page-title reveal is-visible"><%=pageTitle%></h1>
  </div>
</header>

<main id="main" class="page-body">
  <div class="wrap projects">

    <nav class="sidenav-wrap" aria-label="<%=navLabel%>">
      <details class="sidenav" id="sidenav" open>
        <summary>Browse <%=LCase(navLabel)%></summary>
        <ul>
<%
Dim navId, navName, navHref, navCur
Do While Not rsNav.EOF
  navId = CLng(rsNav("id"))
  navName = rsNav(1)
  navCur = ""
  If catid = 1 Then
    navHref = "projects1.asp?catid=1&amp;subcatid=" & navId
    If navId = subcatid Then navCur = " aria-current=""page"""
  Else
    navHref = "projects1.asp?catid=" & catid & "&amp;subcatid=" & subcatid & "&amp;fid=" & navId
    If navId = focid Then navCur = " aria-current=""page"""
  End If
  Response.Write "          <li><a href=""" & navHref & """" & navCur & ">" & navName & "</a></li>" & vbCrLf
  rsNav.MoveNext
Loop
%>
<% If False Then %>
          <!-- Sample list: local preview only -->
          <li><a href="#" aria-current="page">Sample project one</a></li>
          <li><a href="#">Sample project two</a></li>
          <li><a href="#">Sample project three</a></li>
<% End If %>
        </ul>
      </details>
    </nav>

    <div class="projects__main">
<%
If rsProj.EOF Then
  Response.Write "<p class=""empty"">No details are available for this project yet.</p>"
Else
  Do While Not rsProj.EOF
    Response.Write "<article class=""project""><h2 class=""project__title"">" & rsProj("title") & "</h2><div class=""event__body"">" & rsProj("details") & "</div></article>" & vbCrLf
    rsProj.MoveNext
  Loop
End If
%>
<% If False Then %>
      <!-- Sample content: local preview only -->
      <article class="project"><h2 class="project__title">Sample project title</h2><div class="event__body"><p>Sample text. Real project text comes from the project_management table, including images, lists and links.</p><ul><li>First point</li><li>Second point</li></ul><p><a href="#">A sample link</a></p></div></article>
<% End If %>
    </div>

  </div>
</main>

<!-- #include file="ui-footer.asp" -->
<script src="js/jquery-2.1.4.min.js"></script>
<script src="js/jquery.prettyPhoto.js"></script>
<script>
$(document).ready(function () {
  $("area[rel^='prettyPhoto']").prettyPhoto();
  $(".gallery:first a[rel^='prettyPhoto']").prettyPhoto({animation_speed:'slow', theme:'light_square', slideshow:5000, autoplay_slideshow:true, overlay_gallery:true, overlay_gallery_max:60});
  $(".gallery:gt(0) a[rel^='prettyPhoto']").prettyPhoto({animation_speed:'normal', slideshow:50000, hideflash:true});
});
// On phones the project list starts collapsed so the content is first.
(function () {
  var d = document.getElementById('sidenav');
  if (d && window.matchMedia('(max-width: 899px)').matches) d.open = false;
})();
</script>
</body>
</html>
