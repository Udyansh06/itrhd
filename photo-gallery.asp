<!--#include file="data.asp" -->
 <%
   
    id=trim(fixQuotes(request("id"))) 
if not isNumeric(id) then
    id=session("id")
end if
    
     %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
<title>Indian Trust for Rural Heritage and Development (ITRHD)</title>
<link rel="stylesheet" type="text/css" href="css/font-awesome.min.css"/>
<link rel="stylesheet" type="text/css" href="css/owl.carousel.css"/>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css"/>
<link rel="stylesheet" type="text/css" href="css/prettyPhoto.css"/>
<link rel="stylesheet" type="text/css" href="style.css"/>
<link rel="stylesheet" type="text/css" href="css/responsive.css"/>
</head>
<body>
<div class="overlay-menu1"></div>
<div class="overlay-menu2"></div>
<div class="container-fluid"> 
  <!--#include file="inc-header.asp"--> 
  <style type="text/css" media="screen">
			ul li { display: inline; }
		</style>
  <!--Banner-->
  <div class="container">
    <div class="page-header">
      <nav class="breadcrumb"> <a class="breadcrumb-item" href="/">Home</a> <span class="breadcrumb-item active">Photo Gallery</span> </nav>
    </div>
    <div class="row">
      <h1 class="page-heading">Photo Gallery</h1>
      <div class="col-lg-12">             
          <span class="gallery">

            
                                      <%
                  set rsNew=conn.execute("select * from gallery_master where  status=1 and isdelete=1 order by id desc")
                  if not rsNew.eof then
                      while not rsNew.eof                                    
                  %>
                     <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">
                     
                     <a href="img/<%=rsNew("image")%>" rel="prettyPhoto[gallery<%=rsNew("id")%>]"><img src="img/<%=rsNew("image")%>" width="60" height="60"/></a>
                
                 <%set rsgalChild=conn.execute("select * from gallery_child where masterid="&rsNew("id")&" and status=1 and isdelete=1 order by id desc")
                  if not rsgalChild.eof then
                      while not rsgalChild.eof   %>
                <a href="img/<%=rsgalChild("image")%>" rel="prettyPhoto[gallery<%=rsNew("id")%>]"></a>
                     <%
					 rsgalChild.movenext
					 wend
					 end if
					 
					 
					 %>
                     
                          <!--<div class="event event1" style="padding-top:20px;">-->
                           <!-- <a href="events-asian.asp" class="cat-hover">
                                 <a href="photo-galleryalok.asp?masterid=<%=rsNew("id")%>" class="cat-hover"><img src="admin/img/<%=rsNew("image")%>" class="width100" />  -->
<!--                                                                  <a href="events-asian.asp?masterid=<%=rsNew("id")%>" class="cat-hover"><img src="Resize_Image.aspx?ImgWd=335&ImgHt=500&CrpYN=Y&IptFl=~/admin/img/<%=rsNew("image")%>" class="width100" />  -->
 
                                 </a>
<!--                               				<a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-1.jpg" rel="prettyPhoto[gallery13]"><img src="img/World-Heritage-Day-2017/World-Heritage-Day-2017-1-thumb.jpg" width="60" height="60"/></a>-->



                            <div class="event-text">
                              <div class="event-text-left">
                                  <div class="gallery-desc"><%=rsNew("title") %>,<%=rsNew("gdate") %></div>                              
                              </div>
                              
                              
                          <!--  </div>-->
                                     
                        </div>
                          
                    </div> 
             
          
            <%
                      rsNew.moveNext
                      wend
                  end if
                  %>
                 	
                   <div class="clearfix"></div>
              
           <!-- <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-1.jpg" rel="prettyPhoto[gallery13]"><img src="img/World-Heritage-Day-2017/World-Heritage-Day-2017-1-thumb.jpg" width="60" height="60"/></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-2.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-3.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-4.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-5.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-6.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-7.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-8.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-9.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-10.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-11.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-12.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-13.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-14.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-15.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-16.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-17.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-18.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-19.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-20.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-21.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-22.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-23.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-24.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-25.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-26.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-27.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-28.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-29.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-30.jpg" rel="prettyPhoto[gallery13]"></a>
                <a href="img/World-Heritage-Day-2017/World-Heritage-Day-2017-31.jpg" rel="prettyPhoto[gallery13]"></a>
                <div class="gallery-desc">World Heritage Day 18th April, 2017</div>               
			</div> 
            <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/World-Heritage-Day/World-Heritage-Day-1.jpg" rel="prettyPhoto[gallery12]"><img src="img/World-Heritage-Day/World-Heritage-Day-1-thumb.jpg" width="60" height="60"/></a>
                <a href="img/World-Heritage-Day/World-Heritage-Day-2.jpg" rel="prettyPhoto[gallery12]"></a>
                <a href="img/World-Heritage-Day/World-Heritage-Day-3.jpg" rel="prettyPhoto[gallery12]"></a>
                <a href="img/World-Heritage-Day/World-Heritage-Day-4.jpg" rel="prettyPhoto[gallery12]"></a>
                <a href="img/World-Heritage-Day/World-Heritage-Day-5.jpg" rel="prettyPhoto[gallery12]"></a>
                <a href="img/World-Heritage-Day/World-Heritage-Day-6.jpg" rel="prettyPhoto[gallery12]"></a>
                <a href="img/World-Heritage-Day/World-Heritage-Day-7.jpg" rel="prettyPhoto[gallery12]"></a>
                <a href="img/World-Heritage-Day/World-Heritage-Day-8.jpg" rel="prettyPhoto[gallery12]"></a>
                <a href="img/World-Heritage-Day/World-Heritage-Day-9.jpg" rel="prettyPhoto[gallery12]"></a>
                <a href="img/World-Heritage-Day/World-Heritage-Day-10.jpg" rel="prettyPhoto[gallery12]"></a>
                <a href="img/World-Heritage-Day/World-Heritage-Day-11.jpg" rel="prettyPhoto[gallery12]"></a>            
                <div class="gallery-desc">World Heritage Day 18th April, 2016</div>               
			</div>
            <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/Azamgarh-March- 2016/Azamgarh-March--2016-1.jpg" rel="prettyPhoto[gallery8]"><img src="img/Azamgarh-March- 2016/Azamgarh-March--2016-1-thumb.jpg" width="60" height="60"/></a>
                <a href="img/Azamgarh-March- 2016/Azamgarh-March--2016-2.jpg" rel="prettyPhoto[gallery8]"></a>
                <a href="img/Azamgarh-March- 2016/Azamgarh-March--2016-3.jpg" rel="prettyPhoto[gallery8]"></a>
                <a href="img/Azamgarh-March- 2016/Azamgarh-March--2016-4.jpg" rel="prettyPhoto[gallery8]"></a>
                <a href="img/Azamgarh-March- 2016/Azamgarh-March--2016-5.jpg" rel="prettyPhoto[gallery8]"></a>
                <a href="img/Azamgarh-March- 2016/Azamgarh-March--2016-6.jpg" rel="prettyPhoto[gallery8]"></a>
                <a href="img/Azamgarh-March- 2016/Azamgarh-March--2016-7.jpg" rel="prettyPhoto[gallery8]"></a>
                <a href="img/Azamgarh-March- 2016/Azamgarh-March--2016-8.jpg" rel="prettyPhoto[gallery8]"></a>
                <a href="img/Azamgarh-March- 2016/Azamgarh-March--2016-9.jpg" rel="prettyPhoto[gallery8]"></a>
                <a href="img/Azamgarh-March- 2016/Azamgarh-March--2016-10.jpg" rel="prettyPhoto[gallery8]"></a>
                <div class="gallery-desc">Azamgarh Festival March, 2016 Lucknow</div>               
			</div>
             <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/Magzaine-Launch-12th-March-2016/Magzaine-Launch-12th-March-2016-1.jpg" rel="prettyPhoto[gallery10]"><img src="img/Magzaine-Launch-12th-March-2016/Magzaine-Launch-12th-March-2016-1-thumb.jpg" width="60" height="60"/></a>
                <a href="img/Magzaine-Launch-12th-March-2016/Magzaine-Launch-12th-March-2016-2.jpg" rel="prettyPhoto[gallery10]"></a>
                <a href="img/Magzaine-Launch-12th-March-2016/Magzaine-Launch-12th-March-2016-3.jpg" rel="prettyPhoto[gallery10]"></a>
                <a href="img/Magzaine-Launch-12th-March-2016/Magzaine-Launch-12th-March-2016-4.jpg" rel="prettyPhoto[gallery10]"></a>
                <a href="img/Magzaine-Launch-12th-March-2016/Magzaine-Launch-12th-March-2016-5.jpg" rel="prettyPhoto[gallery10]"></a>
                <a href="img/Magzaine-Launch-12th-March-2016/Magzaine-Launch-12th-March-2016-6.jpg" rel="prettyPhoto[gallery10]"></a>
                <a href="img/Magzaine-Launch-12th-March-2016/Magzaine-Launch-12th-March-2016-7.jpg" rel="prettyPhoto[gallery10]"></a>
                <a href="img/Magzaine-Launch-12th-March-2016/Magzaine-Launch-12th-March-2016-8.jpg" rel="prettyPhoto[gallery10]"></a>
                <a href="img/Magzaine-Launch-12th-March-2016/Magzaine-Launch-12th-March-2016-9.jpg" rel="prettyPhoto[gallery10]"></a>
                <a href="img/Magzaine-Launch-12th-March-2016/Magzaine-Launch-12th-March-2016-10.jpg" rel="prettyPhoto[gallery10]"></a>                    
                <div class="gallery-desc">Magzaine Launch 12th March, 2016</div>               
			</div>            
            <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/Azamgarh-Nov-2015/Azamgarh-Nov-2015-1.jpg" rel="prettyPhoto[gallery9]"><img src="img/Azamgarh-Nov-2015/Azamgarh-Nov-2015-1-thumb.jpg" width="60" height="60"/></a>
                <a href="img/Azamgarh-Nov-2015/Azamgarh-Nov-2015-2.jpg" rel="prettyPhoto[gallery9]"></a>
                <a href="img/Azamgarh-Nov-2015/Azamgarh-Nov-2015-3.jpg" rel="prettyPhoto[gallery9]"></a>
                <a href="img/Azamgarh-Nov-2015/Azamgarh-Nov-2015-4.jpg" rel="prettyPhoto[gallery9]"></a>
                <a href="img/Azamgarh-Nov-2015/Azamgarh-Nov-2015-5.jpg" rel="prettyPhoto[gallery9]"></a>
                <a href="img/Azamgarh-Nov-2015/Azamgarh-Nov-2015-6.jpg" rel="prettyPhoto[gallery9]"></a>
                <a href="img/Azamgarh-Nov-2015/Azamgarh-Nov-2015-7.jpg" rel="prettyPhoto[gallery9]"></a>
                <a href="img/Azamgarh-Nov-2015/Azamgarh-Nov-2015-8.jpg" rel="prettyPhoto[gallery9]"></a>
                <a href="img/Azamgarh-Nov-2015/Azamgarh-Nov-2015-9.jpg" rel="prettyPhoto[gallery9]"></a>
                <a href="img/Azamgarh-Nov-2015/Azamgarh-Nov-2015-10.jpg" rel="prettyPhoto[gallery9]"></a>                
                <div class="gallery-desc">Azamgarh Festival November 2015 Hotel Ashok</div>               
			</div>
            <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/Azamgarh-march-2015/Azamgarh-2015-1.jpg" rel="prettyPhoto[gallery7]"><img src="img/Azamgarh-march-2015/Azamgarh-2015-1-thumb.jpg" width="60" height="60"/></a>
                <a href="img/Azamgarh-march-2015/Azamgarh-2015-2.jpg" rel="prettyPhoto[gallery7]"></a>
                <a href="img/Azamgarh-march-2015/Azamgarh-2015-3.jpg" rel="prettyPhoto[gallery7]"></a>
                <a href="img/Azamgarh-march-2015/Azamgarh-2015-4.jpg" rel="prettyPhoto[gallery7]"></a>
                <a href="img/Azamgarh-march-2015/Azamgarh-2015-5.jpg" rel="prettyPhoto[gallery7]"></a>
                <a href="img/Azamgarh-march-2015/Azamgarh-2015-6.jpg" rel="prettyPhoto[gallery7]"></a>
                <a href="img/Azamgarh-march-2015/Azamgarh-2015-7.jpg" rel="prettyPhoto[gallery7]"></a>
                <a href="img/Azamgarh-march-2015/Azamgarh-2015-8.jpg" rel="prettyPhoto[gallery7]"></a>
                <a href="img/Azamgarh-march-2015/Azamgarh-2015-9.jpg" rel="prettyPhoto[gallery7]"></a>
                <a href="img/Azamgarh-march-2015/Azamgarh-2015-10.jpg" rel="prettyPhoto[gallery7]"></a>
                <div class="gallery-desc">Azamgarh Festival Lucknow March 2015</div>               
			</div>     
            <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/Pottery-Festival/Pottery-Festival-1.jpg" rel="prettyPhoto[gallery11]"><img src="img/Pottery-Festival/Pottery-Festival-1-thumb.jpg" width="60" height="60"/></a>
                <a href="img/Pottery-Festival/Pottery-Festival-2.jpg" rel="prettyPhoto[gallery11]"></a>
                <a href="img/Pottery-Festival/Pottery-Festival-3.jpg" rel="prettyPhoto[gallery11]"></a>
                <a href="img/Pottery-Festival/Pottery-Festival-4.jpg" rel="prettyPhoto[gallery11]"></a>
                <a href="img/Pottery-Festival/Pottery-Festival-5.jpg" rel="prettyPhoto[gallery11]"></a>
                <a href="img/Pottery-Festival/Pottery-Festival-6.jpg" rel="prettyPhoto[gallery11]"></a>
                <a href="img/Pottery-Festival/Pottery-Festival-7.jpg" rel="prettyPhoto[gallery11]"></a>
                <a href="img/Pottery-Festival/Pottery-Festival-8.jpg" rel="prettyPhoto[gallery11]"></a>
                <a href="img/Pottery-Festival/Pottery-Festival-9.jpg" rel="prettyPhoto[gallery11]"></a>
                <a href="img/Pottery-Festival/Pottery-Festival-10.jpg" rel="prettyPhoto[gallery11]"></a>
                <a href="img/Pottery-Festival/Pottery-Festival-11.jpg" rel="prettyPhoto[gallery11]"></a>
                <a href="img/Pottery-Festival/Pottery-Festival-12.jpg" rel="prettyPhoto[gallery11]"></a>
                <a href="img/Pottery-Festival/Pottery-Festival-13.jpg" rel="prettyPhoto[gallery11]"></a>
                <a href="img/Pottery-Festival/Pottery-Festival-14.jpg" rel="prettyPhoto[gallery11]"></a>                
                <a href="img/Pottery-Festival/Pottery-Festival-16.jpg" rel="prettyPhoto[gallery11]"></a>                                   
                <div class="gallery-desc">Pottery Festival at Alliance Francaise Nizamabad Exibit Jan.2014</div>               
			</div>
            <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">
				<a href="img/hariharpur/hariharpur-(tadaamyaham)1.jpg" rel="prettyPhoto[gallery]"><img src="img/hariharpur/hariharpur-(tadaamyaham)1-thumb.jpg" width="60" height="60"/></a>
				<a href="img/hariharpur/hariharpur-(tadaamyaham)2.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)3.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)4.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)5.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)5.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)6.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)7.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)8.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)9.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)10.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)11.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)12.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)13.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)14.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)15.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)16.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)17.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)18.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)19.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)20.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)21.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)22.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)23.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)24.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)25.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)26.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)27.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)28.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)29.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)30.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)31.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)32.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)33.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)34.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)35.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)36.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)37.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)38.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)39.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)40.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)41.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)42.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)43.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)44.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)45.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)46.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)47.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)48.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)49.jpg" rel="prettyPhoto[gallery]"></a>
                <a href="img/hariharpur/hariharpur-(tadaamyaham)50.jpg" rel="prettyPhoto[gallery]"></a>                
                <div class="gallery-desc">Hariharpur</div>               
			</div>
            <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/maluti/2.jpg" rel="prettyPhoto[gallery1]"><img src="img/maluti/2.jpg" width="60" height="60"/></a>
				<a href="img/maluti/3.jpg" rel="prettyPhoto[gallery1]"></a>
				<a href="img/maluti/4.jpg" rel="prettyPhoto[gallery1]"></a>
				<a href="img/maluti/5.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/6.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/7.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/8.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/9.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/10.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/11.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/12.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/13.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/14.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/15.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/16.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/17.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/18.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/19.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/20.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/21.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/22.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/23.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/24.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/25.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/26.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/27.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/28.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/29.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/30.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/31.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/32.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/33.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/34.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/35.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/36.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/37.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/38.jpg" rel="prettyPhoto[gallery1]"></a>
                <a href="img/maluti/39.jpg" rel="prettyPhoto[gallery1]"></a>
                <div class="gallery-desc">Maluti</div>                
			</div>
            <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/mewat/1.jpg" rel="prettyPhoto[gallery2]"><img src="img/mewat/1.jpg" width="60" height="60"/></a>
                <a href="img/mewat/2.jpg" rel="prettyPhoto[gallery2]"></a>
				<a href="img/mewat/3.jpg" rel="prettyPhoto[gallery2]"></a>
				<a href="img/mewat/4.jpg" rel="prettyPhoto[gallery2]"></a>
				<a href="img/mewat/5.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/6.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/7.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/8.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/9.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/10.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/11.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/12.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/13.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/14.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/15.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/16.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/17.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/18.jpg" rel="prettyPhoto[gallery2]"></a>                
                <a href="img/mewat/20.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/21.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/23.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/24.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/25.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/26.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/27.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/28.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/29.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/30.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/31.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/32.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/33.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/34.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/35.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/36.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/37.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/38.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/39.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/40.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/41.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/42.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/43.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/44.jpg" rel="prettyPhoto[gallery2]"></a>
                <a href="img/mewat/45.jpg" rel="prettyPhoto[gallery2]"></a>                
                <a href="img/mewat/46.jpg" rel="prettyPhoto[gallery2]"></a>
                <div class="gallery-desc">Mewat</div>
			</div> 
            <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/mubarakpur/mubarakpur(tadaamyaham)1.jpg" rel="prettyPhoto[gallery3]"><img src="img/mubarakpur/mubarakpur(tadaamyaham)1.jpg" width="60" height="60"/></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)2.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)3.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)4.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)5.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)6.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)7.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)8.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)9.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)10.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)11.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)12.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)13.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)14.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)15.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)16.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)17.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)18.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)19.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)20.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)21.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)22.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)23.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)24.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)25.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)26.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)27.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)28.jpg" rel="prettyPhoto[gallery3]"></a>
                <a href="img/mubarakpur/mubarakpur(tadaamyaham)29.jpg" rel="prettyPhoto[gallery3]"></a>				
                <div class="gallery-desc">Mubarakpur</div>
			</div>
            <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/nizambad/nizamabad (tadaamyaham)1.jpg" rel="prettyPhoto[gallery4]"><img src="img/nizambad/nizamabad-(tadaamyaham)1-thumb.jpg" width="60" height="60"/></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)2.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)3.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)4.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)5.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)6.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)7.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)8.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)9.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)10.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)11.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)12.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)13.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)14.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)15.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)16.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)17.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)18.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)19.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)20.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)21.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)22.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)23.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)24.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)25.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)26.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)27.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)28.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)29.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)30.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)31.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)32.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)33.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)34.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)35.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)36.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)37.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)38.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)39.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)40.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)41.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)42.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)43.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)44.jpg" rel="prettyPhoto[gallery4]"></a>
                <a href="img/nizambad/nizamabad (tadaamyaham)45.jpg" rel="prettyPhoto[gallery4]"></a>               				
                <div class="gallery-desc">Nizamabad</div>                
			</div>
            <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/others/1.jpg" rel="prettyPhoto[gallery5]"><img src="img/others/1.jpg" width="60" height="60"/></a>
                <a href="img/others/2.jpg" rel="prettyPhoto[gallery5]"></a>
				<a href="img/others/3.jpg" rel="prettyPhoto[gallery5]"></a>
				<a href="img/others/4.jpg" rel="prettyPhoto[gallery5]"></a>
				<a href="img/others/5.jpg" rel="prettyPhoto[galler5]"></a>
                <a href="img/others/7.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/8.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/9.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/10.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/11.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/12.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/13.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/14.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/15.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/16.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/17.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/18.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/19.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/20.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/21.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/22.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/23.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/24.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/25.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/26.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/27.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/28.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/29.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/30.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/31.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/32.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/33.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/34.jpg" rel="prettyPhoto[gallery5]"></a>
                <a href="img/others/35.jpg" rel="prettyPhoto[gallery5]"></a>
                <div class="gallery-desc">Others</div>                
			</div>
            <div class="col-lg-3 col-md-3 col-sm-6 photo-gallery">				
				<a href="img/seminar/1.jpg" rel="prettyPhoto[gallery6]"><img src="img/seminar/1.jpg" width="60" height="60"/></a>
                <a href="img/seminar/2.jpg" rel="prettyPhoto[gallery6]"></a>
				<a href="img/seminar/3.jpg" rel="prettyPhoto[gallery6]"></a>
				<a href="img/seminar/4.jpg" rel="prettyPhoto[gallery6]"></a>
				<a href="img/seminar/5.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/7.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/8.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/9.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/10.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/11.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/12.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/13.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/14.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/15.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/16.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/17.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/18.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/19.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/20.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/21.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/22.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/23.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/24.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/25.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/26.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/27.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/28.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/29.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/30.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/31.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/32.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/33.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/34.jpg" rel="prettyPhoto[gallery6]"></a>
                <a href="img/seminar/35.jpg" rel="prettyPhoto[gallery6]"></a> 
                <div class="gallery-desc">Seminar on Strategies for Rural Development and Heritage Conservation</div>               
			</div>  -->        
          </span>
      </div>
    </div>
    <!--#include file="inc-footer.asp"--> 
  </div>
</div>
<script type="text/javascript" src="js/jquery-2.1.4.min.js"></script> 
<script type="text/javascript" src="js/owl.carousel.min.js"></script>
<script type="text/javascript" src="js/jquery.prettyPhoto.js"></script>
<script type="text/javascript" charset="utf-8">
			$(document).ready(function(){
				$("area[rel^='prettyPhoto']").prettyPhoto();
				
				$(".gallery:first a[rel^='prettyPhoto']").prettyPhoto({animation_speed:'slow',theme:'light_square',slideshow:5000, autoplay_slideshow: true, overlay_gallery:true, overlay_gallery_max:60});
				$(".gallery:gt(0) a[rel^='prettyPhoto']").prettyPhoto({animation_speed:'normal',slideshow:50000, hideflash: true});
		
				$("#custom_content a[rel^='prettyPhoto']:first").prettyPhoto({
					custom_markup: '<div id="map_canvas" style="width:260px; height:265px"></div>',
					changepicturecallback: function(){ initialize(); }
				});

				
			});
			</script>	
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
