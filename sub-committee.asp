<!-- #include file="data.asp" -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Sub Committees &#8212; ITRHD</title>
<meta name="description" content="Sub Committees of the Indian Trust for Rural Heritage and Development.">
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
      <span>People</span>
      <span aria-current="page">Sub Committees</span>
    </nav>
    <h1 class="page-title reveal is-visible">Sub Committees</h1>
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
    <h2 class="people__title reveal">List of Sub Committees</h2>
    <ul class="tiles">
      <li class="tile reveal" style="--d:0.0s"><span>01</span>Projects</li>
      <li class="tile reveal" style="--d:0.1s"><span>02</span>Crafts</li>
      <li class="tile reveal" style="--d:0.2s"><span>03</span>Listing /Documentation</li>
      <li class="tile reveal" style="--d:0.0s"><span>04</span>Architecture</li>
      <li class="tile reveal" style="--d:0.1s"><span>05</span>Finance</li>
      <li class="tile reveal" style="--d:0.2s"><span>06</span>Heritage Tourism</li>
      <li class="tile reveal" style="--d:0.0s"><span>07</span>Water Management</li>
      <li class="tile reveal" style="--d:0.1s"><span>08</span>Legal Matters</li>
      <li class="tile reveal" style="--d:0.2s"><span>09</span>Development And Community Involvement</li>
    </ul>
    <h2 class="people__title reveal">Ex-officio Members</h2>
    <div class="people people--compact">
      <article class="person reveal" style="--d:0.0s"><h3>Ms. Archana Capoor</h3><span>Member Secretary</span></article>
      <article class="person reveal" style="--d:0.1s"><h3>Sh. S. Krishnamoorthy</h3><span>Financial Advisor</span></article>
      <article class="person reveal" style="--d:0.2s"><h3>Ms. Poonam Sharma</h3><span>Finance &amp; Admin Officer</span></article>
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
