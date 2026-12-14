<!-- #include file="data.asp" -->
<%
Function Num(v)
  Dim d
  Num = 0
  If IsNumeric(v) Then
    d = CDbl(v)
    If Abs(d) < 2000000000 Then Num = CLng(d)
  End If
End Function

' ponytail: ids forced to integers (was string-concatenated into SQL)
Dim catid, subcatid, focid, fidn, rscatsubname, rssubname, catname, subname, pagetitle
catid = Num(Request("catid"))
subcatid = Num(Request("subcatid"))
focid = Trim(Request("fid"))
fidn = Num(focid)

Set rscatsubname = conn.execute("select id,categoryname from projectcategory where status=1 and id=" & catid)
If rscatsubname.EOF Then Response.Redirect("index.asp")
Set rssubname = conn.execute("select id,catid,subcategoryname from projectsubcategory where status=1 and id=" & subcatid)
If rssubname.EOF Then Response.Redirect("index.asp")

catname = rscatsubname("categoryname") & ""
subname = rssubname("subcategoryname") & ""
If catid = 1 Then pagetitle = "Primary Projects" Else pagetitle = subname

' One project item (title + raw HTML from the database), same markup as events.asp
Sub RenderProject(t, d)
  Response.Write "<article class=""event""><h3 class=""event__title"">" & t & "</h3><div class=""event__body"">" & d & "</div></article>" & vbCrLf
End Sub
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title><%=pagetitle%> &#8212; ITRHD</title>
<meta name="description" content="Projects of the Indian Trust for Rural Heritage and Development (ITRHD).">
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
      <% If catid = 1 Then %>
      <span aria-current="page"><%=catname%></span>
      <% Else %>
      <span><%=catname%></span>
      <span aria-current="page"><%=subname%></span>
      <% End If %>
    </nav>
    <h1 class="page-title reveal is-visible"><%=pagetitle%></h1>
  </div>
</header>

<main id="main" class="page-body">
  <div class="wrap">
    <div class="carousel reveal" id="carousel">
      <img src="img/rhd-image1.jpg" alt="ITRHD rural heritage photo 1" class="is-active">
      <img src="img/rhd-image2.jpg" alt="ITRHD rural heritage photo 2" loading="lazy">
      <img src="img/rhd-image3.jpg" alt="ITRHD rural heritage photo 3" loading="lazy">
      <img src="img/rhd-image4.jpg" alt="ITRHD rural heritage photo 4" loading="lazy">
      <img src="img/rhd-image5.jpg" alt="ITRHD rural heritage photo 5" loading="lazy">
      <img src="img/rhd-image6.jpg" alt="ITRHD rural heritage photo 6" loading="lazy">
      <button type="button" class="carousel__btn carousel__btn--prev" data-step="-1" aria-label="Previous image">&#8249;</button>
      <button type="button" class="carousel__btn carousel__btn--next" data-step="1" aria-label="Next image">&#8250;</button>
    </div>
  </div>
  <div class="wrap">
<%
Dim rs, tabs, cur, sid, firstid, sel, rsproject, rssubsubcat, rssubcat
If catid <> 1 Then
  ' Section tabs: plain links (page reloads with fid, as before)
  Set rssubsubcat = conn.execute("select id,subsubcategoryname from projectsubsubcategory where status=1 and catid=" & catid & " and subcatid=" & subcatid & " order by id desc")
  firstid = 0
  tabs = ""
  Do While Not rssubsubcat.EOF
    sid = rssubsubcat("id")
    If firstid = 0 Then firstid = sid
    If focid = "" Then cur = (sid = firstid) Else cur = (sid = fidn)
    tabs = tabs & "<a class=""tabs__tab"" href=""projects1.asp?catid=" & catid & "&amp;subcatid=" & subcatid & "&amp;fid=" & sid & """"
    If cur Then tabs = tabs & " aria-current=""page"""
    tabs = tabs & ">" & rssubsubcat("subsubcategoryname") & "</a>" & vbCrLf
    rssubsubcat.MoveNext
  Loop
  If focid <> "" Then sel = fidn Else sel = firstid
%>
    <nav class="tabs__list tabs__list--wrap reveal" aria-label="Sections"><%=tabs%></nav>
    <div id="hidetab" class="tabs__panel">
<%
  Set rs = conn.execute("select * from project_management where status=1 and subsubcatid=" & sel)
  If Not rs.EOF Then
    RenderProject rs("title"), rs("details")
  Else
    Response.Write "<p class=""empty"">No details found.</p>"
  End If
%>
    </div>
<%
Else
  Set rsproject = conn.execute("select * from project_management where status=1 and subcatid=" & subcatid & " and catid=" & catid)
  If Not rsproject.EOF Then
    ' Project tabs: links that load the project in place (ajaxgetprojects1.asp); work as normal links without JS
    Set rssubcat = conn.execute("select id,subcategoryname from projectsubcategory where status=1 and catid=1")
    tabs = ""
    Do While Not rssubcat.EOF
      sid = rssubcat("id")
      tabs = tabs & "<a class=""tabs__tab"" href=""projects1.asp?catid=1&amp;subcatid=" & sid & """ data-sub=""" & sid & """"
      If sid = subcatid Then tabs = tabs & " aria-current=""true"""
      tabs = tabs & ">" & rssubcat("subcategoryname") & "</a>" & vbCrLf
      rssubcat.MoveNext
    Loop
%>
    <nav class="tabs__list tabs__list--wrap reveal" aria-label="Projects"><%=tabs%></nav>
    <div id="hidetab1" class="tabs__panel" aria-live="polite">
<% RenderProject rsproject("title"), rsproject("details") %>
    </div>
<%
  Else
    Response.Write "<p class=""empty"">No details found.</p>"
  End If
End If
%>
  </div>
</main>

<!-- #include file="ui-footer.asp" -->
<script>
(function(){
  var c=document.getElementById('carousel'), s=c.querySelectorAll('img'), i=0, t;
  var still=window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  function go(n){s[i].classList.remove('is-active'); i=(n+s.length)%s.length; s[i].classList.add('is-active');}
  function stop(){clearInterval(t);}
  function play(){stop(); if(!still) t=setInterval(function(){go(i+1);},5000);}
  c.addEventListener('click',function(e){var b=e.target.closest('[data-step]'); if(b) go(i+Number(b.getAttribute('data-step')));});
  c.addEventListener('mouseenter',stop); c.addEventListener('mouseleave',play);
  c.addEventListener('focusin',stop); c.addEventListener('focusout',play);
  play();
})();
</script>
<script src="js/jquery-2.1.4.min.js"></script>
<script src="js/jquery.prettyPhoto.js"></script>
<script>
$(document).on('click', 'a[data-sub]', function (e) {
  e.preventDefault();
  var a = $(this);
  $.get('ajaxgetprojects1.asp', { subcatid: a.data('sub') }, function (d) {
    $('#hidetab1').html(d);
    $('a[data-sub]').removeAttr('aria-current');
    a.attr('aria-current', 'true');
  });
});
$(document).ready(function () {
  $("area[rel^='prettyPhoto']").prettyPhoto();
  $(".gallery:first a[rel^='prettyPhoto']").prettyPhoto({animation_speed:'slow', theme:'light_square', slideshow:5000, autoplay_slideshow:true, overlay_gallery:true, overlay_gallery_max:60});
  $(".gallery:gt(0) a[rel^='prettyPhoto']").prettyPhoto({animation_speed:'normal', slideshow:50000, hideflash:true});
});
</script>
</body>
</html>
