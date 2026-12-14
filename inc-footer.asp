<!-- #include file="data.asp" -->
<%conn.execute("update tb_counter set counter=counter+1")
set rsCounter=conn.execute("select counter from tb_counter")
if not rsCounter.eof then
counterVal=rsCounter("counter")
end if%><div class="scrolltophead">
<img src="img/scroll-to-top.png" />
</div>

<hr />
<footer>
      
 	  <div class="col-lg-12"><a href="index.asp" class="social-icon"><i class="fa fa-home" aria-hidden="true" style="font-size:25px;"></i></a><a href="https://www.facebook.com/ITRHD1" class="social-icon" target="_blank"><img src="img/facebook.ico" /> </a> <a href="https://www.instagram.com/ruralheritageindia/" class="social-icon" target="_blank"><img src="img/insta.png" /> </a> <a href="https://www.linkedin.com/company/itrhd/" class="social-icon" target="_blank"><img src="img/link.png" /> </a>
      </div>
      <div class="col-lg-12 terms-and-conditions-footer">	 
      <a class="footer_links" href="terms-and-conditions.asp">Terms & Conditions</a> | 
      <a class="footer_links" href="privacy-policy.asp">Privacy Policy</a> 
	<!-- <a class="footer_links" href="img/jobs.jpeg" target="_blank">Join Us(Current Openings)</a>	--> 
      </div>
      <div class="col-lg-12  col-sm-12 copyright" >&copy; Copyright 2021, all rights reserved with Indian Trust for Rural Heritage and Development&nbsp;&nbsp;|&nbsp;&nbsp;Visitor Counter: <%=counterVal%> <span class="float-right">Site By:- <a href="https://www.iisindia.net/" target="_blank">Instant Info Solutions</a></span></div>  
      <div class="clearfix"></div>
      
      
</footer>