<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewDonorBarcode.aspx.cs" Inherits="bloodbankmanagementsystem.Reception.ViewDonorBarcode" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Donor Barcode - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; text-align: center; }
        .barcode-container { max-width: 600px; margin: 50px auto; background: white; padding: 40px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .barcode-image { margin: 30px 0; border: 2px solid #dee2e6; padding: 20px; background: white; }
        .barcode-text { font-size: 1.5em; font-weight: bold; letter-spacing: 2px; margin: 20px 0; font-family: monospace; }
        @media print {
            .no-print { display: none; }
            body { background: white; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="barcode-container">
            <h2>Donor Barcode</h2>
            
            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />
            
            <div class="barcode-text">
                <asp:Label ID="lblBarcode" runat="server" />
            </div>
            
            <div class="barcode-image">
                <asp:Image ID="imgBarcode" runat="server" Visible="false" />
            </div>
            
            <div class="no-print mt-4">
                <asp:Button ID="btnPrint" runat="server" Text="Print" CssClass="btn btn-primary btn-lg" OnClick="btnPrint_Click" />
                <asp:Button ID="btnClose" runat="server" Text="Close" CssClass="btn btn-secondary btn-lg" OnClick="btnClose_Click" />
            </div>
        </div>
    </form>
</body>
</html>
