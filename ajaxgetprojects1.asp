<!-- #include file="data.asp" -->
<%
Function Num(v)
  Dim d
  Num = 0
  If IsNumeric(v) Then
    d = CDbl(v)
    If Abs(d) < 2000000000 Then Num = CLng(d)
  End If
End Function
Dim rs
Set rs = conn.execute("select * from project_management where status=1 and subcatid=" & Num(Request("subcatid")))
If Not rs.EOF Then
  Do While Not rs.EOF
    Response.Write "<article class=""event""><h3 class=""event__title"">" & rs("title") & "</h3><div class=""event__body"">" & rs("details") & "</div></article>" & vbCrLf
    rs.MoveNext
  Loop
Else
  Response.Write "<p class=""empty"">No details found.</p>"
End If
%>
