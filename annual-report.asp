<!-- #include file="data.asp" -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Annual Report &#8212; ITRHD</title>
<meta name="description" content="Annual reports of the Indian Trust for Rural Heritage and Development (ITRHD).">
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
      <span aria-current="page">Annual Report</span>
    </nav>
    <h1 class="page-title reveal is-visible">Annual Report</h1>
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
    <section class="pubs">
      <div class="pubs__grid">
<%
set rsNew=conn.execute("select * from AnnualReport where status=1 and isdelete=1 order by date desc")
if not rsNew.eof then
  while not rsNew.eof
    if rsNew("id")<>4 then
%>
        <article class="pub reveal">
          <a class="pub__cover" href="magazine/<%=rsNew("pdflink")%>" target="_blank"><img src="magazine/<%=rsNew("image")%>" alt="Annual Report <%=rsNew("Date")%>" loading="lazy"></a>
          <div class="pub__txt">
          <span class="pub__date"><%=rsNew("Date")%></span>
          <a class="pub__dl" href="magazine/<%=rsNew("pdflink")%>" target="_blank" download="<%=rsNew("pdflink")%>">Download PDF</a>
          </div>
        </article>
<%  else %>
        <article class="pub reveal">
          <a class="pub__cover" href="javascript:;"><img src="magazine/<%=rsNew("image")%>" alt="Annual Report <%=rsNew("Date")%>" loading="lazy"></a>
          <div class="pub__txt">
          <span class="pub__date"><%=rsNew("Date")%></span>
          <a class="pub__dl" href="javascript:;">Download PDF</a>
          </div>
        </article>
<%  end if
    rsNew.moveNext
  wend
end if
%>
<% If False Then %>
        <!-- Sample cards: shown only in the local preview (serve.py), never on IIS -->
        <article class="pub reveal"><a class="pub__cover" href="#"><img src="img/rhd-image1.webp" alt=""></a><div class="pub__txt"><span class="pub__date">2016 - 2017</span><a class="pub__dl" href="#">Download PDF</a></div></article>
        <article class="pub reveal"><a class="pub__cover" href="#"><img src="img/rhd-image2.webp" alt=""></a><div class="pub__txt"><span class="pub__date">2015 - 2016</span><a class="pub__dl" href="#">Download PDF</a></div></article>
        <article class="pub reveal"><a class="pub__cover" href="#"><img src="img/rhd-image3.webp" alt=""></a><div class="pub__txt"><span class="pub__date">2014 - 2015</span><a class="pub__dl" href="#">Download PDF</a></div></article>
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
