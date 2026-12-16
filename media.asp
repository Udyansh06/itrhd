<!-- #include file="data.asp" -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Media &#8212; ITRHD</title>
<meta name="description" content="ITRHD in the media: newspaper coverage and press clippings about the Indian Trust for Rural Heritage and Development.">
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
      <span aria-current="page">Media</span>
    </nav>
    <h1 class="page-title reveal is-visible">Media</h1>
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
    <div class="partner reveal">
      <h2 class="partner__title">Our Media Partner DD Bharati</h2>
      <img src="img/ddb.png" alt="DD Bharati logo" width="100" height="107">
    </div>
    <section class="pubs">
      <div class="pubs__grid">
<%
' Items are written from ASP so the local preview (serve.py) shows no empty card
set rsNew=conn.execute("select * from Media where status=1 and isdelete=1 order by mdate desc")
if not rsNew.eof then
  while not rsNew.eof
    Response.Write "<article class=""pub reveal""><a class=""pub__cover"" href=""media/" & rsNew("pdflink") & """ target=""_blank""><img src=""media/" & rsNew("image") & """ alt=""" & rsNew("title") & """ loading=""lazy""></a>"
    Response.Write "<div class=""pub__txt""><span class=""pub__title"">" & rsNew("title") & "</span><span class=""pub__date"">" & rsNew("mdate") & "</span></div></article>" & vbCrLf
    rsNew.moveNext
  wend
end if
%>
<% If False Then %>
        <!-- Sample items: shown only in the local preview (serve.py), never on IIS -->
        <article class="pub reveal"><a class="pub__cover" href="#"><img src="media/1.jpg" alt=""></a><div class="pub__txt"><span class="pub__title">Sample press clipping</span><span class="pub__date">15 March 2015</span></div></article>
        <article class="pub reveal"><a class="pub__cover" href="#"><img src="media/17.jpg" alt=""></a><div class="pub__txt"><span class="pub__title">Sample press clipping</span><span class="pub__date">14 March 2015</span></div></article>
        <article class="pub reveal"><a class="pub__cover" href="#"><img src="media/2.jpg" alt=""></a><div class="pub__txt"><span class="pub__title">Sample press clipping</span><span class="pub__date">13 March 2015</span></div></article>
<% End If %>
      </div>
    </section>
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
