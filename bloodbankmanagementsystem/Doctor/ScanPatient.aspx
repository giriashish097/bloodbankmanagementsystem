<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ScanPatient.aspx.cs" Inherits="bloodbankmanagementsystem.Doctor.ScanPatient" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Scan Patient QR - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 600px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); margin-top: 50px; }
        .header { background: linear-gradient(135deg, #2ecc71 0%, #27ae60 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; text-align: center; }
        .scan-icon { font-size: 80px; text-align: center; margin: 30px 0; }
        .input-section { background: #f8f9fa; padding: 20px; border-radius: 8px; margin: 20px 0; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Scan Patient QR Code</h2>
                <p>Scan or enter patient code to proceed</p>
            </div>

            <div class="scan-icon">📷</div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <div class="input-section">
                <label>Enter Patient Code or Scan QR</label>
                <asp:TextBox ID="txtPatientCode" runat="server" CssClass="form-control" placeholder="Enter patient code or scan QR" AutoFocus="true" />
                <small class="text-muted">Use barcode scanner or enter patient MRN code manually</small>
            </div>

            <div class="text-center">
                <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="btn btn-success btn-lg" OnClick="btnSubmit_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary btn-lg" OnClick="btnCancel_Click" />
            </div>

            <div class="alert alert-info mt-4">
                <strong>Instructions:</strong>
                <ul class="mb-0">
                    <li>Use barcode scanner to scan patient QR code</li>
                    <li>Or manually enter patient MRN code</li>
                    <li>Patient will be auto-selected for blood request</li>
                </ul>
            </div>
        </div>
    </form>
</body>
</html>
