<!-- #include file="data.asp" -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>HARTs Charter &#8212; ITRHD</title>
<meta name="description" content="Charter of the Heritage Ambassadors for Rural Tradition (HARTs) of the Indian Trust for Rural Heritage and Development (ITRHD).">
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
      <span>Charter</span>
      <span aria-current="page">HARTs Charter</span>
    </nav>
    <h1 class="page-title reveal is-visible">HARTs Charter</h1>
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
    <aside class="reveal article__aside"><strong>HARTs</strong> will identify people in their areas who are lovers of heritage and who are interested in preserving heritage buildings, monuments, and natural and ecologically sensitive areas as well as intangible assets in rural and tribal areas.</aside>
    <div class="article__body">
      <p class="reveal"><strong>HARTs</strong> will identify people in their areas who are lovers of heritage and who are interested in preserving heritage buildings, monuments, and natural and ecologically sensitive areas as well as intangible assets in rural and tribal areas.</p>
      <p class="reveal"><strong>HARTs</strong> will identify institutions and organisations in their area which are already working in heritage preservation or collection and documentation of archival materials and send information about them to ITRHD headquarters.</p>
      <p class="reveal"><strong>HARTs</strong> will collate information about heritage sites in the rural areas in their locale, such data can be obtained through newspapers, magazines, and books as well as by interacting with archaeologists and historians of the area.</p>
      <p class="reveal"><strong>HARTs</strong> will compile information about conservation architects and other relevant professionals working or residing in their area and will maintain close liaison with the local authorities of the Archaeological Survey of India and other NGOs working in this area.</p>
      <p class="reveal"><strong>HARTs</strong> will visit schools and colleges to encourage awareness of the importance of heritage and the reasons for heritage preservation, organize heritage awareness talks in their area, and develop youth groups for rural heritage in their locales.</p>
      <p class="reveal"><strong>HARTs</strong> will identify heritage sites in their area which have potential for project development.</p>
      <p class="reveal"><strong>HARTs</strong> must be proactive in preventing and opposing the destruction or misuse of heritage sites, manuscripts, buildings of archaeological significance, and in bringing such matters to the notice of the District authorities.</p>
      <p class="reveal"><strong>HARTs</strong> will be the eyes and ears of the Trust in Heritage matters in general and rural heritage in particular. They should also identify people and institutions in their area which might fund Trust projects.</p>
      <p class="reveal"><strong>HARTs</strong> must themselves be persons of impeccable integrity and uphold the highest standards of conduct at all times, as they are the Ambassadors of the Trust.</p>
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
