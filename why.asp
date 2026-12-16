<!-- #include file="data.asp" -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Why ITRHD &#8212; ITRHD</title>
<meta name="description" content="Why the Indian Trust for Rural Heritage and Development was established.">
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
      <span aria-current="page">Why ITRHD</span>
    </nav>
    <h1 class="page-title reveal is-visible">Why ITRHD</h1>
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
    <aside class="reveal article__aside">Conserving and nurturing rural heritage is a foundation for sustainable economic growth as it ensures livelihood to rural residents in their traditional habitat, and increase the pride and self-confidence of the entire community.</aside>
    <div class="article__body">
      <p class="reveal">There is a growing realization throughout the world that heritage can play a powerful role in economic development. This is especially true in rural areas that may be extremely rich in heritage assets, yet suffer from poverty and lack of access to education, health care, social services and basic facilities.</p>
      <p class="reveal">Conserving and nurturing rural heritage, and recognizing that it is a valuable asset, can provide a foundation for sustainable economic growth, give rural residents the means and incentive to remain in their traditional habitat, and increase the pride and self-confidence of the entire community.</p>
      <p class="reveal">It is estimated that about 70% of India's population of over one billion people lives in rural communities. Poverty remains a chronic condition for almost 30% of this rural population. Even the poorest rural areas, however, often have substantial heritage assets. These include not only monuments, sites and historic structures, but living heritage relating to agricultural techniques and products, ritual and symbolic traditions, water conservation, myriad visual and performing arts genre, mythology, languages, medicines, craft and artisan skills, and many other areas relating to intangible heritage.</p>
      <p class="reveal">Many of the world's most developed nations are actively involved in preserving whatever remains of their rural heritage, and understand the strong linkage of heritage to development. In India, some government agencies and funding organisations have begun to understand the potential inherent in our extraordinarily rich and often still vibrantly alive rural traditions, and have recently initiated programs in specific areas. There is not, however, any means of coordinating these activities, encouraging broad-based participation and awareness, documenting rural heritage assets, disseminating information, or developing support for comprehensive programs.</p>
      <p class="reveal">A number of professionals and specialists in relevant fields thus proposed that a Trust be established for this purpose, which resulted in the formation of the <strong>Indian Trust for Rural Heritage and Development (ITRHD).</strong></p>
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
