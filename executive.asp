<!-- #include file="data.asp" -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Executive Committee &#8212; ITRHD</title>
<meta name="description" content="Executive Committee of the Indian Trust for Rural Heritage and Development.">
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
      <span aria-current="page">Executive Committee</span>
    </nav>
    <h1 class="page-title reveal is-visible">Executive Committee</h1>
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
    <h2 class="people__title reveal">Executive Members</h2>
    <div class="people people--compact">
      <article class="person reveal" style="--d:0.0s"><h3>Sh. S.K. Misra</h3><span>Chairman</span></article>
      <article class="person reveal" style="--d:0.1s"><h3>Sh. Yogendra Narain</h3><span>Vice-Chairman</span></article>
      <article class="person reveal" style="--d:0.2s"><h3>Ms. LaliaTyabji</h3><span>Trustee</span></article>
      <article class="person reveal" style="--d:0.0s"><h3>Ms. Anita Singh</h3><span>Trustee</span></article>
      <article class="person reveal" style="--d:0.1s"><h3>Sh. PR Khanna</h3><span>Trustee</span></article>
      <article class="person reveal" style="--d:0.2s"><h3>Sh. Naresh Arora</h3><span>Trustee</span></article>
      <article class="person reveal" style="--d:0.0s"><h3>Sh. D.V. Kapur</h3><span>Trustee</span></article>
      <article class="person reveal" style="--d:0.1s"><h3>Ms. Maureen Liebl</h3><span>Trustee</span></article>
      <article class="person reveal" style="--d:0.2s"><h3>Shri. Ashwan Kapur</h3><span>Trustee</span></article>
      <article class="person reveal" style="--d:0.0s"><h3>Shri. K L Thapar</h3><span>Trustee</span></article>
      <article class="person reveal" style="--d:0.1s"><h3>Shri. S S H Rehman</h3><span>Trustee</span></article>
      <article class="person reveal" style="--d:0.2s"><h3>Ms. Nayana Goradia</h3><span>Member</span></article>
      <article class="person reveal" style="--d:0.0s"><h3>Shri. Ramesh Chandra</h3><span>Member</span></article>
    </div>
    <h2 class="people__title reveal">Ex-officio Members</h2>
    <div class="people people--compact">
      <article class="person reveal" style="--d:0.0s"><h3>Ms. Archana Capoor</h3><span>Member Secretary</span></article>
      <article class="person reveal" style="--d:0.1s"><h3>Mr. Rajendra Sharma</h3><span>Financial Advisor</span></article>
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
