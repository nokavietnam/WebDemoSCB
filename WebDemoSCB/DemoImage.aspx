<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DemoImage.aspx.cs" Inherits="WebDemoSCB.DemoImage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Demo</title>
    <style>
        * {
            margin: 0;
            padding: 0;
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
            .box > .cell {
                border: 1px solid red;
            }

        .image-jpg {
            flex-grow: 1;
        }
            .image-jpg > img {
                width: 100%;
            }

        .image-webp {
            flex-grow: 1;
        }
            .image-webp > img {
                width: 100%;
            }

        .image-both {
            flex-grow: 1;
        }
            .image-both > img {
                width: 100%;
            }
    </style>
</head>
<body>
    <div class="wrapper">
        <h1 style="text-align: center;">Demo</h1>
        <hr style="margin: 2em;"/>
        <div class="box">
            <div class="cell image-jpg">
                <img src="/Images/test.jpg" alt="jpg" />
            </div>
            <div class="cell image-webp">
                <img src="/Images/test.webp" alt="webp" />
            </div>
            <div class="cell image-both">
                <img src='<% Response.Write(srcImage.ToString()); %>' alt="both" />
            </div>
        </div>
    </div>
</body>
</html>
