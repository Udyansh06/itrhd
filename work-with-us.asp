<!-- #include file="data.asp" -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Work With Us &#8212; ITRHD</title>
<meta name="description" content="Volunteer with the Indian Trust for Rural Heritage and Development (ITRHD): areas where volunteers can help with heritage conservation and rural development.">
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
      <span aria-current="page">Work With Us</span>
    </nav>
    <h1 class="page-title reveal is-visible">Work With Us</h1>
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
    <aside class="reveal article__aside">The need of volunteers is always felt in all the spheres of ITRHD&#8217;s work.</aside>
    <div class="article__body">
      <p class="reveal">ITRHD is focussed on heritage &amp; culture conservation and restoration in rural India. Several programmes have already started in some of the states of India. Few projects pertaining to primary school education, women skill development and empowerment, youth vocational training and skill development , improvement in design and skills of craftsmen etc has already started in some of the villages BUT need of volunteers is always felt in all the spheres mentioned earlier.</p>
      <p class="reveal"><strong>Following few areas could be looked in to for potential volunteers:-</strong></p>
      <ul class="page-list">
        <li class="reveal">ITRHD Website administration, management and improvement in the content, visibility and reach of the website.
The website needs some fresh approach and ideas so it may become much more visible to people who are interested in heritage and culture conservation.</li>
        <li class="reveal">Ability and knowledge of raising funds from agencies/organisations outside India, for various programmes and projects of ITRHD.
Like most of the NGO&#8217;s ITRHD is also in constant need to tap new sources of ideas and funds so that the vibrancy in the organisation is maintained and projects are successfully completed for the benefit of villagers.</li>
        <li class="reveal">Expertise in conceiving and writing project proposal keeping key goals of ITRHD in mind and applying to relevant organisations for grant funding.
The art of project proposal writing is very critical and expertise and experience of proposal writer is very much important in getting the required grading for receiving funding.</li>
        <li class="reveal">Developing &amp; hoisting the commercial website of craftsmen (handloom brocade weavers and terracotta potters).
Training the rural youth in managing this website by putting up product photo and features, getting orders and shipping orders and managing the payment system in India and abroad.</li>
        <li class="reveal">Keeping the profile high of ITRHD through social media, tweet, face book etc.</li>
        <li class="reveal">Some of the project need skilled hands in restoration of historically important sites. Hence it is important that the local youth is trained in restoration and conservation techniques and modern methods of preservation.
For example in MALUTI village the restoration of century old terracotta temples need constant preservation support from the locals.</li>
        <li class="reveal">To promote the philosophy of ITRHD &amp; to provide livelihood support to locals, it is very important that on regular basis seminars, exhibition, workshops etc are held. With the team of volunteers it would be possible to conceive, structure and conduct such events with new ideas, concepts and energy.</li>
      </ul>
      <h2 class="people__title reveal">Your Details</h2>
      <form class="form reveal">
        <div class="field">
          <label for="wwu-name">Name*</label>
          <input type="text" id="wwu-name" placeholder="Enter Name" required>
        </div>
        <div class="field">
          <label for="wwu-email">Email address*</label>
          <input type="email" id="wwu-email" placeholder="Enter email" required>
        </div>
        <div class="field">
          <label for="wwu-phone">Contact Number*</label>
          <input type="number" id="wwu-phone" placeholder="Enter Number" required>
        </div>
        <div class="field">
          <label for="wwu-why">Why work with us*</label>
          <textarea id="wwu-why" rows="4" placeholder="Why work with us"></textarea>
        </div>
        <button type="submit" class="btn btn--primary">Submit</button>
        <p class="form__note">*All fields are mandatory.</p>
      </form>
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
