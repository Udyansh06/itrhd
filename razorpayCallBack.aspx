<%@ Page Language="C#" AutoEventWireup="true" CodeFile="razorpayCallBack.aspx.cs" Inherits="razorpayCallBack" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
        <link rel="shortcut icon" type="image/x-icon" href="assets/images/favicon.png">

</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1 runat="server" id="h1Message"> </h1>
            <p runat="server" id="pTxnId"></p>
             <p runat="server" id="pOrderId"></p>
             <%--<p><a href="razorpaypayment .aspx">Home</a></p>--%>
        </div>
    </form>
</body>
</html>
