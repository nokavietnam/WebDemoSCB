<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ResizeImage.aspx.cs" Inherits="WebDemoSCB.ResizeImage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="lblMessage" ForeColor="Red" runat="server">Nhap chieu rong hinh ban muon resize</asp:Label>
            <asp:TextBox ID="widthImage" runat="server" type="number"></asp:TextBox>
            <asp:Button ID="btnResize" Text="Ok" runat="server" OnClick="Resize" />
        </div>
        <hr />
        <div>
            <asp:Image ID="WebpResize" ImageUrl="" runat="server" />
        </div>
    </form>
</body>
</html>
