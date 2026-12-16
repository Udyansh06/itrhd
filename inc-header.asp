<!-- #include file="data.asp" -->
<%conn.execute("update tb_counter set counter=counter+1")
set rsCounter=conn.execute("select counter from tb_counter")
if not rsCounter.eof then
counterVal=rsCounter("counter")
end if%>
<header> 
  <!--News-->
  <div class="header-news">
    <div class="news-slider"> All donations to ITRHD  are Tax exempt u/s 80G of the Income Tax Act, 1961 </div>
  </div>
  <div class="container"> 
    <!--Top-bar-->
   
    <div class="col-lg-12 col-md-12 col-sm-12">                  
        <div class="col-lg-3 col-md-3 col-sm-3 text-center top-button">
     <!--   <div class="blue whatsnew responsive-pc"><a href="whatsnew.asp"><i class="fa fa-bandcamp" aria-hidden="true"></i> WHAT'S NEW</a></div>-->
          <div class="blink responsive-pc donate-now">
            <a href="donations.asp"><i class="fa fa-handshake-o" aria-hidden="true"></i> DONATE NOW</a>
          </div>
          <div class="prbh_logo">
            <a href="https://prbh-itrhd.com/" target="_blank"><img src="img/PRBH-Logo.png" alt="PRBH_logo"> PRBH</a>
          </div>
          <div class="clearfix"></div>                     
        </div>
        <div class="col-lg-9 col-md-9 col-sm-9">
          <div class="top-menu">
            <ul>
              <li><a href="magazine.asp"><i class="fa fa-book" aria-hidden="true"></i> Publications</a></li>
              <li><a href="annual-report.asp"><i class="fa fa-line-chart" aria-hidden="true"></i> Annual Report </a></li>
              <li><a href="e-brochure.asp"><i class="fa fa-file-text" aria-hidden="true"></i> E-Brochure</a></li>
              <li><a href="photo-gallery.asp"><i class="fa fa-picture-o" aria-hidden="true"></i> Photo Gallery</a></li>
           <!-- <li><a href="events.asp"><i class="fa fa-newspaper-o" aria-hidden="true"></i> News & Events</a></li>-->
              <li><a href="media.asp"><i class="fa fa-video-camera" aria-hidden="true"></i> Media</a></li>
              <li><a href="work-with-us.asp"><i class="fa fa-briefcase" aria-hidden="true"></i> Work With Us </a></li>
              <li><a href="contact-us.asp"><i class="fa fa-volume-control-phone" aria-hidden="true"></i> Contact Us </a></li>
              <!--<li class="responsive-mobile"><a href="whatsnew.asp"><i class="fa fa-bandcamp" aria-hidden="true"></i> WHAT'S NEW</a></li>
              <li class="responsive-mobile"><a href="javascript:;"><i class="fa fa-handshake-o" aria-hidden="true"></i> DONATE NOW</a></li>-->
            </ul>
          </div>
          <div class="main-heading">
                <div class="but-top-menu"><img src="img/top-menu.png" /> 
      <!--<div class="close1">X</div>-->
    </div>
            <h1>Indian Trust for Rural Heritage and Development (ITRHD)</h1>
            <p>Just as the universe is contained in the self, so is India contained in the villages</p>
            <p><em>- Mahatma Gandhi</em></p>
          </div>
        </div>
                
    </div>
    <div class="clearfix"></div>
    <div class="mainmenu">
      <div class="col-lg-2 col-md-2">
        <div class="blink upcoming"><a href="events.asp"><i class="fa fa-calendar" aria-hidden="true"></i> News & Events</a></div>
      </div>
      <div class="col-lg-10 col-md-10">
      <div class="but-main-links">MENU &nbsp; <i class="fa fa-bars" aria-hidden="true"></i>
</div>
        <div class="main-links">
          <ul>
          <li><a href="index.asp" title="Home"><i class="fa fa-home" aria-hidden="true" style="font-size:25px;"></i></a></li><span>|</span>
            <li><a href="javascript:;">About ITRHD &nbsp; <i class="fa fa-caret-down" aria-hidden="true"></i></a>
              <div class="sub-menu">
                <ul>
                  <li><a href="why.asp"><i class="fa fa-caret-right" aria-hidden="true"></i> Why ITRHD</a></li>
                  <li><a href="potential.asp"><i class="fa fa-caret-right" aria-hidden="true"></i> Potential</a></li>
                  <li><a href="objectives.asp"><i class="fa fa-caret-right" aria-hidden="true"></i> Objectives</a></li>
                  <li><a href="structure.asp"><i class="fa fa-caret-right" aria-hidden="true"></i> Structure</a></li>
                </ul>
              </div>
            </li>
            <span>|</span>
            <li><a href="javascript:;">People &nbsp; <i class="fa fa-caret-down" aria-hidden="true"></i></a>
              <div class="sub-menu">
                <ul>
                  <li><a href="trustees.asp"><i class="fa fa-caret-right" aria-hidden="true"></i> Trustees</a></li>
                  <li><a href="executive.asp"><i class="fa fa-caret-right" aria-hidden="true"></i> Executive Committee</a></li>
                  <!--<li><a href="sub-committee.asp"><i class="fa fa-caret-right" aria-hidden="true"></i> Sub Committees</a></li>-->
                  <li><a href="advisory-council.asp"><i class="fa fa-caret-right" aria-hidden="true"></i> Advisory Council</a></li>
                  <!--<li><a href="javascript:;"><i class="fa fa-caret-right" aria-hidden="true"></i> Officers</a></li>-->
                  <li><a href="harts.asp"><i class="fa fa-caret-right" aria-hidden="true"></i> HARTs</a></li>
                </ul>
              </div>
            </li>
            <span>|</span>              
            <li><a href="javascript:;">Charter&nbsp; <i class="fa fa-caret-down" aria-hidden="true"></i></a>
              <div class="sub-menu">
                <ul>
                  <li><a href="charter.asp"><i class="fa fa-caret-right" aria-hidden="true"></i> Charter for Advisory Council Members</a></li>
                  <li><a href="harts-charter.asp"><i class="fa fa-caret-right" aria-hidden="true"></i> HARTs Charter</a></li>
                </ul>
              </div>
            </li>
            <span>|</span>
            <li><a href="javascript:;">Projects <i class="fa fa-caret-down" aria-hidden="true"></i></a>
			   <div class="sub-menu">
                <ul>
                     <% set rscat=conn.execute("select id,categoryname  from projectcategory ")
			while not rscat.eof
                 catid=   rscat("id")
			%>
                  <li><a href="javscript:;"><i class="fa fa-caret-right" aria-hidden="true"></i> <%=rscat("categoryname") %></a>
					<div class="sub-menu1">
						<ul>
                               <% set rssubcat=conn.execute("select id,catid,subcategoryname from projectsubcategory where catid="&catid&" ")
			while not rssubcat.eof
                 id=   rssubcat("id")
			%>
						  <li><a href="projects1.asp?catid=<%=catid %>&subcatid=<%=id %>"><i class="fa fa-caret-right" aria-hidden="true"></i><%=rssubcat("subcategoryname") %></a></li>
 					    <%rssubcat.movenext
			wend%>
                            </ul>
					  </div>
				  </li>
                      <%rscat.movenext
			wend%>
                
                </ul>
              </div>
			</li>            
            <span>|</span>
            <li><a href="donate-now.asp">Membership</a></li>
            <span>|</span>
            <li><a href="Donations.asp">Donations</a></li>
            <span>|</span>
            <li><a href="audio-video.asp">Audio/Video</a></li>
          </ul>
        </div>
        
      </div>
      <div class="clearfix"></div>
    </div>
  </div>
</header>
  
<!--Banner--> 
<div class="banner-background">
 <div class="container">
<section>
      <div class="logo">
        <a href="/"><img src="img/logo.webp" /></a>
      </div>
      <div class="banner">
        <div class="item"><img src="img/rhd-image1.webp" /></div>
        <div class="item"><img src="img/rhd-image2.webp" /></div>
        <div class="item"><img src="img/rhd-image3.webp" /></div>
        <div class="item"><img src="img/rhd-image4.webp" /></div>
        <div class="item"><img src="img/rhd-image5.webp" /></div>
        <div class="item"><img src="img/rhd-image6.webp" /></div>
      </div>      
      <div class="clearfix"></div>
    </section>    
 </div>
</div>
<!--Banner End-->