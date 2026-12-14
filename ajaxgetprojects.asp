<!-- #include file="data.asp" -->
 <%
subsubcatid=trim(request("subsubcatid"))
       set rsproject1=conn.execute("select * from project_management where status=1 and subsubcatid="&subsubcatid&"")
		if not rsproject1.eof then
     	while not rsproject1.eof
 %> 
   <div id="tabs1" class="focus_content">
 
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