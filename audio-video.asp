<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
<title>Indian Trust for Rural Heritage and Development (ITRHD)</title>
<link rel="stylesheet" type="text/css" href="css/font-awesome.min.css"/>
<link rel="stylesheet" type="text/css" href="css/owl.carousel.css"/>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css"/>
<link rel="stylesheet" type="text/css" href="style.css"/>
<link rel="stylesheet" type="text/css" href="css/responsive.css"/>
</head>
<body>
<div class="overlay-menu1"></div>
<div class="overlay-menu2"></div>
<div class="full-wraper"> 
  <!--#include file="inc-header.asp"--> 
  <!--Banner-->
  <div class="container">
    <div class="page-header">
      <nav class="breadcrumb"> <a class="breadcrumb-item" href="/">Home</a> <span class="breadcrumb-item active">Audio/Video</span> </nav>
    </div>
    <!--<div class="audio-container">
    <h2>Audio</h2> 
    
    
      <div class="col-lg-6 col-md-6 col-sm-4">
       <div class="audio">
     <h4>Itrhd 10th Anniversary Event Recording</h4>
        <audio controls>
  <source src="audio/audio_only (1).mp3" type="audio/mpeg">
</audio>
       </div> 
      </div>
     
      <div class="clearfix"></div>
    </span>
    </div>-->
    <div class="video-container">
    <h2>ITRHD Youth Folk Music Workshop Barnawa, Barmer September 2021</h2>

	<div class="col-lg-4 col-md-4 col-sm-6">
    <div class="video-wraper">
    <p>Rural Youth Folk Music Workshop, Barnawa, Barmer 1st - 7th September 2021</p>
    <iframe width="100%" height="315" src="https://www.youtube.com/embed/GOxeanctzXU" frameborder="0" allowfullscreen></iframe>
    </div>
    </div>

	<div class="col-lg-4 col-md-4 col-sm-6">
    <div class="video-wraper">
    <p>Music Workshop Barnawa - Guru Shishya Parampara</p>
    <iframe width="100%" height="315" src="https://www.youtube.com/embed/fKbx-w-NfnM" frameborder="0" allowfullscreen></iframe>
    </div>
    </div>

	<div class="col-lg-4 col-md-4 col-sm-6">
    <div class="video-wraper">
    <p>Music Workshop Barnawa - Final Day Performance - 1</p>
    <iframe width="100%" height="315" src="https://www.youtube.com/embed/_FD2fzGWfvk" frameborder="0" allowfullscreen></iframe>
    </div>
    </div>

	<div class="col-lg-4 col-md-4 col-sm-6">
    <div class="video-wraper">
    <p>Music Workshop Barnawa - Final Day Performance - 2</p>
    <iframe width="100%" height="315" src="https://www.youtube.com/embed/JhOQ2eGFmzs" frameborder="0" allowfullscreen></iframe>
    </div>
    </div>

	<div class="col-lg-4 col-md-4 col-sm-6">
    <div class="video-wraper">
    <p>Asin Khan</p>
    <iframe width="100%" height="315" src="https://www.youtube.com/embed/ToM8Hd2MVvg" frameborder="0" allowfullscreen></iframe>
    </div>
    </div>


	<div class="col-lg-4 col-md-4 col-sm-6">
    <div class="video-wraper">
    <p>Asgar Khan</p>
    <iframe width="100%" height="315" src="https://www.youtube.com/embed/OdSM2vBLJiI" frameborder="0" allowfullscreen></iframe>
    </div>
    </div>

     
    <div class="clearfix"></div>
    </div>
    <div class="video-container">
    <h2>Video</h2>


	<div class="col-lg-4 col-md-4 col-sm-6">
    <div class="video-wraper">
    <p>Short Film on Hariharpur Youth Club, created by ITRHD interns Prashansa, Aditi and Surbhi</p>
    <iframe width="100%" height="315" src="https://www.youtube.com/embed/xqf2V9R3S_E" frameborder="0" allowfullscreen></iframe>
    </div>
    </div>	
    <div class="col-lg-4 col-md-4 col-sm-6">
    <div class="video-wraper">
    <p>Short Film on Azamgarh Festival 2017 by Naveen Pandita</p>
    <iframe width="100%" height="315" src="https://www.youtube.com/embed/quGpNfR-W6g" frameborder="0" allowfullscreen></iframe>
    </div>
    </div>
    <div class="col-lg-4 col-md-4 col-sm-6">
    <div class="video-wraper">
    <p>Short Film on Village Hariharpur made by Tadaamyaham-the Design Studio</p>
    <iframe width="100%" height="315" src="https://www.youtube.com/embed/FTH6gfRkFj4" frameborder="0" allowfullscreen></iframe>
    </div>
    </div>
    <div class="col-lg-4 col-md-4 col-sm-6">
    <div class="video-wraper">
    <p>Pochampally : Weft, Weave & Wonder, Tadaamyaham</p>
    <iframe width="100%" height="315" src="https://www.youtube.com/embed/j3KeZnbD-eA" frameborder="0" allowfullscreen></iframe>
    </div>
    </div>    
    <div class="clearfix"></div>
    </div>
    <!--#include file="inc-footer.asp"--> 
  </div>
</div>
<script type="text/javascript" src="js/jquery-2.1.4.min.js"></script> 
<script type="text/javascript" src="js/owl.carousel.min.js"></script> 
<script>
$(document).ready(function () {
        $(window).scroll(function () {
            var windowposhead = $(window).scrollTop();
            if (windowposhead > 200) {
                $('.scrolltophead').fadeIn();
            } else {
                $('.scrolltophead').fadeOut();
            }
        });
        $(".scrolltophead").click(function () {
            $("html, body").animate({ scrollTop: 0 }, 500);
        });
		$(".audio-open").click(function () {
            $(".audio-wraper").toggle('slow');
        });     
	});

</script> 
<script><!--#include file="js/inc-script.js"--></script>
</body>
</html>
