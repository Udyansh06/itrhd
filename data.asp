<%
set Conn=server.createobject("adodb.connection")
''Conn.open "Driver={SQL Server};Server=IISSERVER\SQLEXPRESS;Database=ITRHD;Uid=sa;Pwd=Tyagi@987;"

''Conn.open "Driver={SQL Server};Server=Sqlplesk6.securehostdns.com,1234;Database=iis_itrhdnew;Uid=itrhdnew;Pwd=Pk$71vj0;"

Conn.open "Driver={SQL Server};Server=Sqlplesk8.securehostdns.com,1234;Database=iis_itrhdnew;Uid=itrhdnew;Pwd=Gaurave@823;"


FUNCTION fixQuotes( theString )
	DIm strRET
	strRET = Replace(theString, "'", "''" )
	fixQuotes=trim(strRET)
END FUNCTION

FUNCTION fixQuotesDet( theString )
	DIm strRET
	strRET = Replace( theString, "'", "''" )
END FUNCTION

PUBLIC FUNCTION deFixQuotes(theString)
	if isnull(theString) then
		deFixQuotes=""
	else
		deFixQuotes=Replace( theString, "''", "'" )
	end if
END FUNCTION

FUNCTION fixend ( theString )
	fixend = Replace( theString, "&", "and" )
END FUNCTION

function findmaxid(fieldname,tablename)
	set rs = conn.execute ("select max("& fieldname &") as maxid from "& tablename &"")
	if  isnull(rs("maxid")) then 
		maxid=1
	else
		maxid=cint(rs("maxid"))+1
	end if
	findmaxid= maxid
END FUNCTION

FUNCTION rem_culp_chars(strInput)
on error resume next
	'remove cross site scripting(XSS) && sql injection
		'' by removing these charecters.
	dim badstuffs
	'badstuffs=array("select","union","drop",";","--","insert","delete","xp_","*")
	badstuffs=array(";","--","xp_","*",">","<","[","]","""")
	newchars=strInput
	for i = 0 to ubound(badstuffs)
		newchars=replace(newchars,badstuffs(i),"")
	next
	rem_culp_chars=newchars
END FUNCTION

public function isValidExtension(strInput)
	''  only .gif , .jpg , .png are allowed
	'on error resume next
	dim isGood
	if len(strInput)>0 then
		dim i
		i=instr(1,strInput,".")
		if i > 0 then
			dim ext
			ext=mid(strInput,i+1,len(strInput))
			if lcase(ext)="asp" or lcase(ext)="htm" or lcase(ext)="html" or  lcase(ext)="pdf" or  lcase(ext)="doc" or  lcase(ext)="jpg" or   lcase(ext)="gif"  then
				' allowed
				isGood=true
			else
				isGood=false
			end if
		else
			'no extension
			isGood=false
		end if
	else
		'' balnk value
		isGood=false
	end if
	isValidExtension=isGood
end function

function PCase(strInput)

    Dim iPosition,iSpace,strOutput  

    iPosition = 1

    do while InStr(iPosition, strInput, " ", 1) <> 0
        iSpace = InStr(iPosition, strInput, " ", 1)
        strOutput = strOutput & UCase(Mid(strInput, iPosition, 1))
        strOutput = strOutput & LCase(Mid(strInput, iPosition + 1, iSpace - iPosition))
        iPosition = iSpace + 1
    loop

    strOutput = strOutput & UCase(Mid(strInput, iPosition, 1))
    strOutput = strOutput & LCase(Mid(strInput, iPosition + 1))

    PCase = strOutput
end function

Function Str2ProperCase(sValue)

	iPos = 1
	Do While InStr(iPos, sValue, " ", 1) <> 0
		iSpace = InStr(iPos, sValue, " ", 1)
		sTemp = sTemp & UCase(Mid(sValue, iPos, 1))
		sTemp = sTemp & LCase(Mid(sValue, iPos + 1, _
                      iSpace - iPos))
		iPos = iSpace + 1
	Loop

	sTemp = sTemp & UCase(Mid(sValue, iPos, 1))
	sTemp = sTemp & LCase(Mid(sValue, iPos + 1))

	Str2ProperCase = sTemp
End Function
%>