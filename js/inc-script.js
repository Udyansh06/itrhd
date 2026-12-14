$(document).ready(function() {
$('.banner').owlCarousel({
   loop: true,		 
	nav: true,
	autoplay:true,
	animateOut: 'fadeOut',
	autoplayTimeout: 3000,
	autoplaySpeed: 1000,
	margin: 0,
	responsiveClass: true,
	responsive: {
	  0: {
		items: 1,			 
	  },
	  600: {
		items: 1,
		 
	  },
	  1000: {
		items: 1,
		stagePadding: 0,
		 
	  },
	  1920: {
	   stagePadding: 0,	
		items: 1,		 
	  }
	}
  });			
});

$(document).ready(function() {		
<!--Menu-->
clickCount = 0;
$('.but-top-menu, .overlay-menu1').click(function() { 	
	clickCount++;  
	if (clickCount == 1) {		
    $('.top-menu').animate({left: -15});
	$('.but-top-menu').css( {'transform': 'rotate(-90deg)'});	
	$('.overlay-menu1').fadeIn('fast');	
	//alert(); 
	}
	if (clickCount == 2) {
    $('.top-menu').animate({left: -260});	
	$('.but-top-menu').css( {'transform': 'rotate(0deg)'});	
	$('.overlay-menu1').fadeOut('fast');
	 clickCount=0;
	}
  });
  $('.but-main-links').click(function() { 	
  clickCount++;  
	if (clickCount == 1) {			
    $('.main-links').slideDown('slow');
	}
	if (clickCount == 2) {    
	$('.main-links').slideUp('slow');
	 clickCount=0;
	}
  });
  $( "#tabs" ).tabs();
});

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
	});
