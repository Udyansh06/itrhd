<!-- #include file="data.asp" -->
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Photo Gallery &#8212; ITRHD</title>
<meta name="description" content="Photo gallery of events, festivals and projects of the Indian Trust for Rural Heritage and Development (ITRHD).">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Public+Sans:wght@400;500;600;700&amp;family=Source+Serif+4:wght@500;600;700&amp;display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/itrhd-ui.css">
<link rel="stylesheet" href="css/prettyPhoto.css">
</head>
<body>

<!-- #include file="ui-header.asp" -->

<header class="page-head">
  <div class="wrap">
    <nav class="crumbs" aria-label="Breadcrumb">
      <a href="index.asp">Home</a>
      <span aria-current="page">Photo Gallery</span>
    </nav>
    <h1 class="page-title reveal is-visible">Photo Gallery</h1>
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
      <div class="pubs__grid gallery">
<%
' Albums are written from ASP so the local preview (serve.py) shows no empty card
set rsNew=conn.execute("select * from gallery_master where status=1 and isdelete=1 order by id desc")
if not rsNew.eof then
  while not rsNew.eof
    grp = "prettyPhoto[gallery" & rsNew("id") & "]"
    Response.Write "<article class=""pub pub--photo reveal"">"
    Response.Write "<a class=""pub__cover"" href=""img/" & rsNew("image") & """ rel=""" & grp & """><img src=""img/" & rsNew("image") & """ alt=""" & rsNew("title") & """ loading=""lazy""></a>" & vbCrLf
    set rsgalChild=conn.execute("select * from gallery_child where masterid="&rsNew("id")&" and status=1 and isdelete=1 order by id desc")
    do while not rsgalChild.eof
      Response.Write "<a href=""img/" & rsgalChild("image") & """ rel=""" & grp & """ tabindex=""-1"" aria-hidden=""true""></a>" & vbCrLf
      rsgalChild.movenext
    loop
    Response.Write "<div class=""pub__txt""><span class=""pub__title"">" & rsNew("title") & "</span><span class=""pub__date"">" & rsNew("gdate") & "</span></div></article>" & vbCrLf
    rsNew.moveNext
  wend
end if
%>
<% If False Then %>
        <!-- Sample albums: shown only in the local preview (serve.py), never on IIS -->
        <article class="pub pub--photo reveal"><a class="pub__cover" href="img/Pottery-Festival-8.jpg" rel="prettyPhoto[gallery1]"><img src="img/Pottery-Festival-8.jpg" alt="" loading="lazy"></a><div class="pub__txt"><span class="pub__title">Pottery Festival</span><span class="pub__date">2017</span></div></article>
        <article class="pub pub--photo reveal"><a class="pub__cover" href="img/34.jpg" rel="prettyPhoto[gallery2]"><img src="img/34.jpg" alt="" loading="lazy"></a><div class="pub__txt"><span class="pub__title">Sample album</span><span class="pub__date">2016</span></div></article>
        <article class="pub pub--photo reveal"><a class="pub__cover" href="img/14.jpg" rel="prettyPhoto[gallery3]"><img src="img/14.jpg" alt="" loading="lazy"></a><div class="pub__txt"><span class="pub__title">Sample album</span><span class="pub__date">2015</span></div></article>
<% End If %>
      </div>
    </section>
  </div>
</main>

<!-- #include file="ui-footer.asp" -->
<script src="js/jquery-2.1.4.min.js"></script>
<script src="js/jquery.prettyPhoto.js"></script>
<script>
$(document).ready(function () {
  $("area[rel^='prettyPhoto']").prettyPhoto();
  $(".gallery:first a[rel^='prettyPhoto']").prettyPhoto({animation_speed:'slow', theme:'light_square', slideshow:5000, autoplay_slideshow:true, overlay_gallery:true, overlay_gallery_max:60});
  $(".gallery:gt(0) a[rel^='prettyPhoto']").prettyPhoto({animation_speed:'normal', slideshow:50000, hideflash:true});
});
</script>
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
