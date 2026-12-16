<%
' Visitor counter: one increment per page view. Page must include data.asp first (provides conn).
counterVal = ""
On Error Resume Next
conn.execute("update tb_counter set counter=counter+1")
Set rsCounter = conn.execute("select counter from tb_counter")
If Not rsCounter.EOF Then counterVal = rsCounter("counter")
On Error GoTo 0
%>
<footer class="footer">
  <div class="wrap">
    <div class="footer__grid">
      <div>
        <a class="brand" href="index.asp" aria-label="ITRHD &#8212; home">
          <img class="brand__mark" src="img/logo.webp" alt="ITRHD logo">
          <span class="brand__text">
            <span class="brand__name">ITRHD</span>
            <span class="brand__sub">Rural Heritage &amp; Development</span>
          </span>
        </a>
        <p class="footer__about">
          A not-for-profit trust working to conserve and nurture the rural heritage,
          culture and environment of India &#8212; with the communities who live it.
        </p>
        <div class="socials">
          <a href="https://www.facebook.com/ITRHD1" target="_blank" rel="noopener" aria-label="Facebook"><svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"> <path d="M22 12a10 10 0 1 0-11.56 9.88v-6.99H7.9V12h2.54V9.8c0-2.5 1.49-3.89 3.77-3.89 1.09 0 2.24.2 2.24.2v2.46h-1.26c-1.24 0-1.63.77-1.63 1.56V12h2.78l-.45 2.89h-2.33v6.99A10 10 0 0 0 22 12Z"></path> </svg></a>
          <a href="https://www.instagram.com/ruralheritageindia/" target="_blank" rel="noopener" aria-label="Instagram"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"> <rect x="3" y="3" width="18" height="18" rx="5"></rect> <circle cx="12" cy="12" r="4"></circle> <circle cx="17.2" cy="6.8" r="1.2" fill="currentColor" stroke="none"></circle> </svg></a>
          <a href="https://www.linkedin.com/company/itrhd/" target="_blank" rel="noopener" aria-label="LinkedIn"><svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"> <path d="M4.98 3.5a2.5 2.5 0 1 0 0 5 2.5 2.5 0 0 0 0-5ZM3 9h4v12H3V9Zm7 0h3.8v1.7h.05c.53-1 1.83-2.05 3.76-2.05C21.4 8.65 22 11 22 14.1V21h-4v-6.1c0-1.45-.03-3.32-2.02-3.32-2.02 0-2.33 1.58-2.33 3.21V21h-4V9Z"></path> </svg></a>
        </div>
      </div>
      <nav class="footer__col" aria-label="Explore">
        <h4>Explore</h4>
        <a href="why.asp">Why ITRHD</a>
        <a href="objectives.asp">Objectives</a>
        <a href="structure.asp">Structure</a>
        <a href="charter.asp">ITRHD Charter</a>
        <a href="projects1.asp?catid=1&amp;subcatid=1">Primary Projects</a>
      </nav>
      <nav class="footer__col" aria-label="Get involved">
        <h4>Get Involved</h4>
        <a href="donate-now.asp">Membership</a>
        <a href="donations.asp">Donations</a>
        <a href="work-with-us.asp">Work With Us</a>
        <a href="audio-video.asp">Audio / Video</a>
        <a href="contact-us.asp">Contact Us</a>
      </nav>
      <div class="footer__col">
        <h4>Recognition &amp; Compliance</h4>
        <div class="badges">
          <a class="badge" href="img/news/into-membership.pdf" target="_blank" rel="noopener"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"> <circle cx="12" cy="9" r="5"></circle> <path d="m8.5 13.5-1 7 4.5-2.5 4.5 2.5-1-7"></path> </svg> Membership Certificate</a>
          <span class="badge"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"> <circle cx="12" cy="12" r="9"></circle> <path d="M3 12h18"></path> <path d="M12 3a15 15 0 0 1 0 18 15 15 0 0 1 0-18Z"></path> </svg> INTO Member</span>
        </div>
        <p class="footer__tax">
          Donations to ITRHD are eligible for deduction under Section 80G of the Income Tax
          Act, 1961, vide Registration No. AAAAI4704JF2021601 dated 24.09.2021.
        </p>
      </div>
    </div>
  </div>
  <div class="footer__bar">
    <div class="wrap footer__bar-inner">
      <span>&copy; Copyright 2021, all rights reserved with Indian Trust for Rural Heritage and Development</span>
      <div class="footer__meta">
        <span class="counter"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"> <path d="M2 12s3.6-6 10-6 10 6 10 6-3.6 6-10 6-10-6-10-6Z"></path> <circle cx="12" cy="12" r="2.5"></circle> </svg> <%=counterVal%> visitors</span>
        <span>Site by <a href="https://www.iisindia.net/" target="_blank" rel="noopener">Instant Info Solutions</a></span>
      </div>
      <div class="footer__legal">
        <a href="terms-and-conditions.asp">Terms &amp; Conditions</a>
        <a href="privacy-policy.asp">Privacy Policy</a>
      </div>
    </div>
  </div>
</footer>
<script src="js/itrhd-ui.js"></script>
