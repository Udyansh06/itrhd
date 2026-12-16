<!-- #include file="data.asp" -->
<%
' Renders every active event of one type (same query/filters as the original page).
Sub RenderEvents(eventType, emptyMsg)
  Dim rs
  Set rs = conn.execute("select * from Events_management where type='" & eventType & "' and status=1 and isdelete=1 order by id desc")
  If rs.EOF Then
    Response.Write "<p class=""empty"">" & emptyMsg & "</p>"
  Else
    Do While Not rs.EOF
      Response.Write "<article class=""event""><h3 class=""event__title"">" & rs("title") & "</h3><div class=""event__body"">" & rs("details") & "</div></article>" & vbCrLf
      rs.MoveNext
    Loop
  End If
  rs.Close
End Sub
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>News & Events &#8212; ITRHD</title>
<meta name="description" content="Latest, past and upcoming news and events from the Indian Trust for Rural Heritage and Development.">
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
      <span aria-current="page">News & Events</span>
    </nav>
    <h1 class="page-title reveal is-visible">News & Events</h1>
  </div>
</header>

<main id="main" class="page-body">
<div class="wrap">
    <div class="carousel reveal" id="carousel">
      <img src="img/rhd-image1.webp" alt="ITRHD rural heritage photo 1" class="is-active">
      <img src="img/rhd-image2.webp" alt="ITRHD rural heritage photo 2" loading="lazy">
      <img src="img/rhd-image3.webp" alt="ITRHD rural heritage photo 3" loading="lazy">
      <img src="img/rhd-image4.webp" alt="ITRHD rural heritage photo 4" loading="lazy">
      <img src="img/rhd-image5.webp" alt="ITRHD rural heritage photo 5" loading="lazy">
      <img src="img/rhd-image6.webp" alt="ITRHD rural heritage photo 6" loading="lazy">
      <button type="button" class="carousel__btn carousel__btn--prev" data-step="-1" aria-label="Previous image">&#8249;</button>
      <button type="button" class="carousel__btn carousel__btn--next" data-step="1" aria-label="Next image">&#8250;</button>
    </div>
</div>
  <div class="wrap">
    <div class="tabs" data-tabs>
      <div class="reveal tabs__list" role="tablist" aria-label="Event categories">
        <button type="button" class="tabs__tab" role="tab" id="tab-3" aria-controls="tabs-3">Latest Events</button>
        <button type="button" class="tabs__tab" role="tab" id="tab-2" aria-controls="tabs-2">Past Events</button>
        <button type="button" class="tabs__tab" role="tab" id="tab-1" aria-controls="tabs-1">Upcoming Events</button>
      </div>

      <section class="tabs__panel" role="tabpanel" id="tabs-3" aria-labelledby="tab-3">
        <% RenderEvents "Latest News", "No latest events at the moment." %>
<% If False Then %>
        <!-- Sample content: shown only in the local preview (serve.py), never on IIS -->
        <article class="event"><h3 class="event__title">Sample latest event (local preview only)</h3><div class="event__body"><p>Sample text. Real events come from the Events_management table.</p></div></article>
<% End If %>
      </section>

      <section class="tabs__panel" role="tabpanel" id="tabs-2" aria-labelledby="tab-2">
        <% RenderEvents "Past Events", "No past events to show." %>
<% If False Then %>
        <article class="event"><h3 class="event__title">Sample past event (local preview only)</h3><div class="event__body"><p>Sample text for the past events tab.</p></div></article>
<% End If %>
      </section>

      <section class="tabs__panel" role="tabpanel" id="tabs-1" aria-labelledby="tab-1">
        <% RenderEvents "Upcoming Events", "No upcoming events at the moment." %>
<% If False Then %>
        <article class="event"><h3 class="event__title">Sample upcoming event (local preview only)</h3><div class="event__body"><p>Sample text for the upcoming events tab.</p></div></article>
<% End If %>
      </section>
    </div>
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
</body>
</html>
