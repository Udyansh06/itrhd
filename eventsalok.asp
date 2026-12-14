<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
<title>Indian Trust for Rural Heritage and Development (ITRHD)</title>
<link rel="stylesheet" type="text/css" href="css/font-awesome.min.css"/>
<link rel="stylesheet" type="text/css" href="css/owl.carousel.css"/>
<link rel="stylesheet" type="text/css" href="css/jquery-ui.css"/>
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
    <nav class="breadcrumb"> <a class="breadcrumb-item" href="/">Home</a> <span class="breadcrumb-item active">News & Events</span> </nav>
  </div>
  <div class="row">
    <h1 class="page-heading">News & Events</h1>
  </div>
  
  <!--Tabs-->
  <div id="tabs">
    <ul>
      <li><a href="#tabs-1">Upcoming Events</a></li>
      <li><a href="#tabs-2">Past Events</a></li>
    </ul>

   

          <%
                  set rsNew=conn.execute("select * from Events_management where  status=1 and isdelete=1 order by id desc")
                  if not rsNew.eof then
                      while not rsNew.eof                                    
                  %>
                     <div id="tabs-1">


                           
                              
                               <%=rsNew("details") %> 
                           
                              </div>
                              
                          <!--  </div>-->
                                     
                      
                          
                    </div> 
             
          
            <%
                      rsNew.moveNext
                      wend
                  end if
                  %>
                 	
                   <div class="clearfix"></div>




















     <!-- <h3 class="heading-blue">Azamgarh Festival 2017:</h3>
      The forthcoming festivals dates, as indicated below, were noted by
      the Trustees:<br /><hr />
      <strong>For Phase-I (Date, time and Venue remain unchanged)</strong><br />
      <strong>Potter Festival:</strong><br />
      From 11 th Nov’17 to 15 th Nov’17 (5 days)<br />
      Venue: At Hall, SGF level, Alliance Francaise De Delhi.<br />
      Time: 11.00am to 8.00pm.<br />
      <strong>Classical Music:</strong><br />
      From 11 th Nov’17 to 12 th Nov’17<br />
      Venue: At Auditorium Hall, Alliance Francaise De Delhi.<br />
      Time: 6.00am to 9.00pm.<br /><hr />
      <strong>For Phase-II (Date, time and Venue revised dates)</strong><br />
      <strong>Weavers Exhibition:</strong><br />
      From 13 th Dec’17 to 18 th Dec’17 (6 days)<br />
      Venue: At Hall, SGF level, Alliance Francaise De Delhi.<br />
      Time: 11.00am to 8.00pm.<br />
      <hr />
      <h3 class="heading-blue">The ANNUAL GENERAL MEETING OF ITRHD</h3>
      is to be held on  Monday, the 24th July, 2017 at  5 p.m. at the WWF Auditorium
      172 B, Lodhi Estate, New Delhi - 110003.
      <hr />
      <h3 class="heading-blue">Azamgarh Festival</h3>
      <p>Azamgarh Festival 2016 to be held at Hotel Ashok between 14th to 20th, Oct. 2016</p>
      <hr />
      <h3 class="heading-blue">Launch of 5th issue of "Explore Rural India"</h3>
      <p>ITRHD proudly announces launch of the 5th issue of its semi-annual magazine on 6th February, 2015 at World Wildlife Fund, 172, Lodhi Estate, New Delhi. Maharaja GajSinghji of Jodhpur has very kindly consented to do the honors. A soft copy of the magazine will be available on our website after the launch.</p>
      <hr />
      <h3 class="heading-blue">Azamgarh Festival in Lucknow from March 13th to March 20th, 2015</h3>
      <p>Azamgarh exudes a rich cultural flavour- its unique poetic and music traditions, its exquisite weaving (Benarasi Saris - village Mubarakpur) and its exclusive black pottery (with silver work - village Nizamabad) traditions are a real marvel. With a view to showcasing the cultural side of rural Azamgarh, ITRHD organised the first Azamgarh Festival in Delhi in April, 2013 in Delhi. This festival received tremendous response from Delhi and NCR. Encouraged by the response, ITRHD is organising this 7 days long Second Azamgarh Festival in partnership with UP Tourism comprising music performances and a Mushaira highlighting its poetic heritage. A Crafts Mela showcasing the weaving and pottery tradition should also be a big attraction. Such exposures to the Art and Craft of Azamgarh will help the region to remove wrong impressions about it from the minds of people.</p>-->
      <hr />
    </div>
  <!--  <div id="tabs-2">
      <h3 class="heading-blue">Exhibition cum Seminar: Indian Handlooms Search for a New Identity</h3>
      <p>ITRHD is holding an Exhibition cum Seminar at India International Centre Annexe from 12th to 14th March. Theme of the Seminar is "Indian Handlooms Search for a New Identity." The Seminar is on 12th and 13th March, The exhibition will be on display from 12th to 14th March, which will be of different weaving techniques from all over India.</p>
      <hr />
      <h3 class="heading-blue">Rural Heritage and Economic Development - Mr.S.K.Misra</h3>
      <p><a href="javascript:;">View Article</a></p>
      <hr />
      <h3 class="heading-blue">Global Heritage Fund (GHF) - Tour Report</h3>
      <p><a href="javascript:;">View Tour Report</a></p>
      <hr />
      <h3 class="heading-blue">Seminar on Strategies for Rural Development and Heritage Conservation</h3>
      <p>The Indian Trust for Rural Heritage and Development held a Seminar on the theme of ‘Strategies for Rural Development and Heritage Conservation’ on the 3rd and 4th of March, 2012 at the India International Centre, New Delhi . The various topics which were covered in the Seminar are as under:
      <ul>
        <li>Rural Education and Health / Hygiene;</li>
        <li>Civil Infrastructure:  Water / Waste Management / Alternate Sources of Energy;</li>
        <li>Agriculture and Climate Change;</li>
        <li>Income Generation and Creative Cultural Industries;</li>
        <li>Rural Heritage and Tourism;</li>
        <li>Documentation  (Tangible and Intangible);</li>
        <li>Programmes ( special reference to North East);</li>
        <li>Heritage Conservation. </li>
      </ul>
      </p>
      <p><a href="javascript:;">View Images</a></p>
      <hr />
      <h3 class="heading-blue">INTO Conference</h3>
      <p>Mr S K Misra, Chairman, ITRHD addressed the INTO Conference at its plenary session on 15th October 2011. The theme of INTO Conference, organized in partnership with The Land Conservancy of British Columbia and Heritage Canada Foundation, was "Connecting People, Places and Stories: New Strategies for Conservation in a Changing World." <a href="javascript:;">Read More...</a></p>
      <a href="javascript:;">The Victoria Declaration adopted at the INTO Conference in Canada for hosting.</a> <img src="img/prince-charles.jpg" width="60%"/><br />
      <em>Chairman S.K. Misra meeting with Prince Charles in June 2011, at which time he advised him of the establishment of the ITRHD.</em>
      <hr />
      <h3 class="heading-blue">Words of encouragement from Mr Alkazi </h3>
      <p><a href="PDF/news-events-past.pdf" target="_blank">Read More...</a></p>
      <hr />
    </div>-->
  </div>
  <!--#include file="inc-footer.asp"-->
</div>
<script type="text/javascript" src="js/jquery-2.1.4.min.js"></script> 
<script type="text/javascript" src="js/owl.carousel.min.js"></script> 
<script type="text/javascript" src="js/jquery-ui.js"></script> 
<script><!--#include file="js/inc-script.js"--></script>
</body>
</html>
