<!-- #include file="data.asp" -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Charter for Advisory Council Members &#8212; ITRHD</title>
<meta name="description" content="Charter and mandate of the Advisory Council of the Indian Trust for Rural Heritage and Development (ITRHD).">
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
      <span aria-current="page">Charter for Advisory Council Members</span>
    </nav>
    <h1 class="page-title reveal is-visible">Charter for Advisory Council Members</h1>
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
    <aside class="reveal article__aside">The Advisory Council of the Indian Trust for Rural Heritage and Development will consist of eminent people from different walks of life, nationally and internationally, who are devoted to the cause of Rural regeneration through Heritage.</aside>
    <div class="article__body">
      <p class="reveal">The Advisory Council of the Indian Trust for Rural Heritage and Development will consist of eminent people from different walks of life, nationally and internationally, who are devoted to the cause of Rural regeneration through Heritage.</p>
      <p class="reveal">The Council will have the following mandate. Members of the Advisory Council will individually and collectively:</p>
      <ul class="page-list">
        <li class="reveal">advise on the nature and contours of the projects to be taken up by the Trust keeping in view the aims and objectives of the Trust.</li>
        <li class="reveal">identify international experts in different fields of conservation, including art conservation, architectural restoration, preservation of manuscripts, water conservation and natural heritage, etc., covering development, health and education programmes, rural awareness etc. The members of the Council will assist the Trust in obtaining the services of these experts from time to time whenever required.</li>
        <li class="reveal">identify similar Heritage Trusts/associations/groups in different countries and initiate and prepare a compendium of such bodies to promote interaction between them and the Trust.</li>
        <li class="reveal">help the Trust in identifying donors, both individual and corporate, who can finance and assist in the implementation of the projects to be carried out by the Trust and also advise on how such financial aid can be obtained.</li>
        <li class="reveal">advise on the internationally accepted best practices in the field of heritage conservation and guide the Trust in adopting such practices in it's working.</li>
        <li class="reveal">assist in the exchange of experts working with the Trust and those working abroad in similar organisations to enhance knowledge in the field of conservation and rural development to the mutual benefit of both.</li>
        <li class="reveal">facilitate in arranging workshops in identified areas of heritage conservation to enable building up of a pool of knowledge and skills, including the latest scientific techniques, in the field of conservation.</li>
        <li class="reveal">suggest to the Trust, methods and techniques of spreading heritage awareness amongst the people of the country, especially the youth and school going children based on experience both nationally and internationally.</li>
        <li class="reveal">help in disseminating information of the activities of the Trust and it's projects both in India and abroad and seek cooperation in the implementation of the projects both from the corporate world as well as other organisations.</li>
        <li class="reveal">advise the Trust on the holding of international conferences on specific heritage issues to enable exchange of views and policies and to promote the heritage movement by establishment of heritage organizations in the countries of South and South East Asia,, where such bodies do not exist.</li>
        <li class="reveal">carry out a review of the activities of the Trust annually and suggest changes and modification wherever necessary.</li>
      </ul>
      <p class="reveal"><strong>In general a member of the Advisory Council will act as a friend, guide and philosopher to the Trust.</strong></p>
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
