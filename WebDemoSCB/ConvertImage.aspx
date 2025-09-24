<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ConvertImage.aspx.cs" Inherits="WebDemoSCB.ConvertImage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        * {
            box-sizing: border-box;
        }

        .box {
            width: 100%;
            border: 1px solid green;
            padding: 5px;
            display: flex;
            flex-direction: row;
            justify-content: center;
        }

            .box > .cell-img {
                flex-grow: 1;
            }

                .box > .cell-img > img {
                    width: 100%;
                }
    </style>
</head>
<body>
    <div class="wrapper">
        <form id="form1" runat="server">
            <h1 style="text-align: center;">Demo chuyen doi hinh anh</h1>
            <asp:FileUpload ID="FileUpload" runat="server" accept=".jpg" />
            <asp:Button ID="btnUpload" runat="server" Text="Upload" OnClick="Upload" />
            <hr />
            <asp:Label ID="lblMessage" ForeColor="Green" runat="server"></asp:Label>

            <div class="box">
                <div class="cell-img">
                    <h1 style="text-align: center;">JPG</h1>
                    <asp:Image ID="ImageJpg" runat="server" ImageUrl="" />
                </div>
                <div class="cell-img">
                    <h1 style="text-align: center;">WEBP</h1>
                    <asp:Image ID="ImageWebp" runat="server" ImageUrl="" />
                </div>
            </div>
        </form>
    </div>
</body>
</html>
