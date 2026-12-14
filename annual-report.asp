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
<style>
.hei_div{height:440px;}
</style>
</head>
<body>
<div class="overlay-menu1"></div>
<div class="overlay-menu2"></div>
<div class="container-fluid"> 
  <!--#include file="inc-header.asp"--> 
  <!--Banner-->
  <div class="container">
    <div class="page-header">
      <nav class="breadcrumb"> <a class="breadcrumb-item" href="/">Home</a> <span class="breadcrumb-item active">Annual Report</span> </nav>
    </div>
    <div class="row">
      <h1 class="page-heading">Annual Report</h1>
      <div class="row magazine report-size"> 
          
           <%
                  set rsNew=conn.execute("select * from AnnualReport where  status=1 and isdelete=1 order by date desc")
                  if not rsNew.eof then
                      while not rsNew.eof                                    
                  %>
                     
           <% if rsNew("id")<>4 then%>
 <div class="col-lg-3 col-md-3 col-sm-4 col-xs-12 hei_div"> 
         	 <a href="magazine/<%=rsNew("pdflink")%>" target="_blank"><img src="magazine/<%=rsNew("image")%>" alt="" title=""/></a>
             <div class="magazine-txt">
             	<%=rsNew("Date") %><br />

               <a href="magazine/<%=rsNew("pdflink")%>" target="_blank" download="<%=rsNew("pdflink")%>"><i class="fa fa-file-pdf-o" aria-hidden="true"></i>&nbsp; Download PDF	</a>
                
             </div>          
          </div>
  
<%else%>
<div class="col-lg-3 col-md-3 col-sm-4 col-xs-12 hei_div"> 
         	 <a href="javascript:;"><img src="magazine/<%=rsNew("image")%>" alt="" title=""/></a>
             <div class="magazine-txt">
             	<%=rsNew("Date") %><br />

               <a href="javascript:;"><i class="fa fa-file-pdf-o" aria-hidden="true"></i>&nbsp; Download PDF	</a>
                
             </div>   
 </div>  
           
<%end if%>
                              
                          <!--  </div>-->
                        
            <%
                      rsNew.moveNext
                      wend
                  end if
                  %>
          
                                   
       
          
                 
      </div>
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
	});

</script>
<script><!--#include file="js/inc-script.js"--></script>
</body>
</html>
