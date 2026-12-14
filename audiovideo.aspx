<%@ Page Language="C#" AutoEventWireup="true" CodeFile="audiovideo.aspx.cs" Inherits="audiovideo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
<title>Indian Trust for Rural Heritage and Development (ITRHD)</title>
<link rel="stylesheet" type="text/css" href="css/font-awesome.min.css"/>
<link rel="stylesheet" type="text/css" href="css/owl.carousel.css"/>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css"/>
<link rel="stylesheet" type="text/css" href="style1.css"/>
<link rel="stylesheet" type="text/css" href="css/responsive.css"/>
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
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <div class="overlay-menu1"></div>
<div class="overlay-menu2"></div>
<div class="full-wraper"> 
   <!--Banner-->
  <div class="container">
    <div class="page-header">
      <nav class="breadcrumb"> <a class="breadcrumb-item" href="/">Home</a> <span class="breadcrumb-item active">Audio/Video</span> </nav>
    </div>
    <div class="audio-container">
    <h2>Audio</h2> 
    
    <h4 class="audio-open">1. Azamgarh Festival Classical Music Evening at Alliance de Francise Delhi - 20 Oct. 2017</h4>
    <span class="audio-wraper">
      <div class="col-lg-3 col-md-3 col-sm-4">
       <div class="audio">
       <img src="img/audio.png" />
       <p>Part 1</p>
        <audio controls="mycontrol" preload="none">
          <source src="audio/part-1.mp3" type="audio/mp3" />
        </audio>
       </div> 
      </div>
      <div class="col-lg-3 col-md-3 col-sm-4">
      <div class="audio">
      <img src="img/audio.png" />
      <p>Part 2</p>
        <audio controls="mycontrol" preload="none">
          <source src="audio/part-2.mp3" type="audio/mp3" />
        </audio>
        </div>
      </div>
      <div class="col-lg-3 col-md-3 col-sm-4">
      <div class="audio">
      <img src="img/audio.png" />
      <p>Part 3</p>
        <audio controls="mycontrol" preload="none">
          <source src="audio/part-3.mp3" type="audio/mp3" />
        </audio>
        </div>
      </div>
      <div class="col-lg-3 col-md-3 col-sm-4">
      <div class="audio">
      <img src="img/audio.png" />
      <p>Part 4</p>
        <audio controls="mycontrol" preload="none">
          <source src="audio/part-4.mp3" type="audio/mp3" />
        </audio>
        </div>
      </div>
      <div class="col-lg-3 col-md-3 col-sm-4">
      <div class="audio">
      <img src="img/audio.png" />
      <p>Part 5</p>
        <audio controls="mycontrol" preload="none">
          <source src="audio/part-5.mp3" type="audio/mp3" />
        </audio>
        </div>
      </div>
      <div class="col-lg-3 col-md-3 col-sm-4">
      <div class="audio">
      <img src="img/audio.png" />
      <p>Part 6</p>
        <audio controls="mycontrol" preload="none">
          <source src="audio/part-6.mp3" type="audio/mp3" />
        </audio>
        </div>
      </div>
      <div class="col-lg-3 col-md-3 col-sm-4">
      <div class="audio">
      <img src="img/audio.png" />
      <p>Part 7</p>
        <audio controls="mycontrol" preload="none">
          <source src="audio/part-7.mp3" type="audio/mp3" />
        </audio>
        </div>
      </div>
      <div class="col-lg-3 col-md-3 col-sm-4">
      <div class="audio">
      <img src="img/audio.png" />
      <p>Part 8</p>
        <audio controls="mycontrol" preload="none">
          <source src="audio/part-8.mp3" type="audio/mp3" />
        </audio>
        </div>
      </div>
      <div class="col-lg-3 col-md-3 col-sm-4">
      <div class="audio">
      <img src="img/audio.png" />
      <p>Part 9</p>
        <audio controls="mycontrol" preload="none">
          <source src="audio/part-9.mp3" type="audio/mp3" />
        </audio>
        </div>
      </div>
      <div class="clearfix"></div>
    </span>
    </div>
    <div class="video-container">
    <h2>Video</h2>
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
   </div>
</div>
    </div>
    </form>
</body>
</html>
