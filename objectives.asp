<!-- #include file="data.asp" -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Objectives &#8212; ITRHD</title>
<meta name="description" content="The potential of rural heritage for economic development in India.">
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
      <span aria-current="page">Objectives</span>
    </nav>
    <h1 class="page-title reveal is-visible">Objectives</h1>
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
    <aside class="reveal article__aside">Based on the rapid growth of interest in rural heritage worldwide, on the vast trove of rural tradition and heritage that is still (although often precariously) alive in India, and on the immense potential for linking preservation of this heritage with sustainable economic development, the ITRHD has been set up as an independent initiative, focusing on conserving and sustaining India's unique rural heritage.</aside>
    <div class="article__body">
      <p class="reveal">Based on the rapid growth of interest in rural heritage worldwide, on the vast trove of rural tradition and heritage that is still (although often precariously) alive in India, and on the immense potential for linking preservation of this heritage with sustainable economic development, the ITRHD has been set up as an independent initiative, focusing on conserving and sustaining India's unique rural heritage.</p>
        <p class="reveal">ITRHD&#8217;s focus is to assist rural communities in the conservation, sustainability and management of their cultural assets. The primary objective of the Trust is the enhancement of rural economy and livelihood, through the conservation of precious heritage assets that might otherwise be lost to future generations.</p>    
        <p class="reveal"><strong>Operational objectives:</strong></p>
        <ul class="page-list">
        <li class="reveal">Identify those areas of tradition and heritage in rural and tribal India whose value in historical, cultural, spiritual or economic terms is intrinsic to the identity of the residents of those areas and whose preservation and conservation can play a substantial role in enhancing the quality of life.</li>
        <li class="reveal">Identify and document the built, natural, living and intangible heritage assets throughout rural and tribal India, including those represented in urban areas, in a systematic manner, and to maintain a permanent record of all such documentation.</li>
        <li class="reveal">Take steps for the preservation and conservation of heritage assets in rural areas, and of those assets in non-rural areas that represent linkage with rural origins, in full cooperation with local communities and stakeholders.</li>
        <li class="reveal">Undertake programs of revival and enhancement of rural heritage assets in such a way as to foster local economic development, provide improvement in civic and other infrastructure, encourage improvements in education, healthcare and gender equality, and in general to promote the betterment of the lives of the residents of the concerned communities.</li>
        <li class="reveal">Create and stimulate awareness amongst the general public of the richness, variety and importance of India's rural heritage, and of the importance of preserving and nurturing the built, natural, and intangible heritage of rural areas.</li>
        <li class="reveal">Design, facilitate and enable implementation of programs and initiatives for the enhancement of the rural economy and livelihoods, benefiting in particular the health and social well-being of rural women and children.</li>
        <li class="reveal">Adopt, promote and facilitate the use of all current IT communications systems and technologies, to enable cost-effective and environmentally responsive means of communication for program management, outreach engagement and facilitation of rural communities and other potential participants in all Trust programs. This is especially important in view of the dispersed nature of the participating communities.</li>
        <li class="reveal">Take steps for the protection of endangered heritage buildings, monuments, sites, natural resources, and living traditions of rural and tribal India.</li>
        <li class="reveal">Work in close coordination with NGOs, national and international organisations, and local, regional and national government bodies on all of the above are		</li>
        <li class="reveal">Work in close coordination with the tourism industry in relation to the development and enhancement of rural heritage tourism and its impact on the local community.</li>
        <li class="reveal">Ensure the registration / protection of intellectual property rights of traditional knowledge systems in rural and tribal India.</li>
        <li class="reveal">Provide advisory, intellectual, financial and technical assistance towards preservation of heritage resources and assets in rural and tribal areas and development of such assets to enhance the well being of the concerned communities.</li>
        <li class="reveal">Create a forum for the exchange of ideas and achievement of objectives and to conduct continued research in furtherance of the objectives of the Society.</li>		<li class="reveal">Establish branches/chapters in rural areas throughout the country.</li>
        <li class="reveal">Set up and maintain libraries, documentation centres, and similar information dissemination services.</li>
        <li class="reveal">Undertake publication of required journals, newsletters, books and other materials in furtherance of the objectives of the Society.</li>
        <li class="reveal">Maintain provisions for administration of the funds of the Society and use the same for attainment of the above objectives </li>        
        </ul>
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
