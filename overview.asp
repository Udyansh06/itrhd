<!-- #include file="data.asp" -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Overview &#8212; ITRHD</title>
<meta name="description" content="Overview of the Indian Trust for Rural Heritage and Development (ITRHD): empowering rural communities through conservation of rural heritage.">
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
      <span>About ITRHD</span>
      <span aria-current="page">Overview</span>
    </nav>
    <h1 class="page-title reveal is-visible">Overview</h1>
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
  <div class="wrap article">
    <aside class="reveal article__aside">Working towards empowering rural communities, and sustainability &amp; management of their cultural assets through the conservation of precious rural heritage that might otherwise be lost to future generations and urbanization.</aside>
    <div class="article__body">
      <p class="reveal">Survey of all relevant activities in other countries as well as of existing relevant initiatives and organisations in India.</p>
      <p class="reveal">Organise a series of focus seminars, with people who are involved in related fields.</p>
      <p class="reveal">Undertake a study analyzing the actual impact of heritage-based activities on a specific rural region;</p>
      <p class="reveal">Identify possible pilot program areas utilizing program implementation experience of our initial supporters, thereby strengthening our outreach impact.</p>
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
