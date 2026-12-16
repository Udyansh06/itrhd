<!-- #include file="data.asp" -->
 <%
subcatid=trim(request("subcatid"))
       set rsproject1=conn.execute("select * from project_management where status=1 and subcatid="&subcatid&"")
		if not rsproject1.eof then
     	while not rsproject1.eof
 %> 
   <div id="tabs1">
 
	<div id="tabs-11">
    <h3 class="heading-blue"><%=rsproject1("title") %></h3>         
       <hr />
        
 <%=rsproject1("details") %>
	 
          </div>
 
</div>
 <%rsproject1.movenext
			wend%>
<%else %>
 <%Response.Write("result not found ! ") %>
<%end if %>