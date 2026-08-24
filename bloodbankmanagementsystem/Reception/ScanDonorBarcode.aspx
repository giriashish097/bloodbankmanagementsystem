<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ScanDonorBarcode.aspx.cs" Inherits="bloodbankmanagementsystem.Reception.ScanDonorBarcode" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Scan Donor Barcode - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 900px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #28a745 0%, #20c997 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; text-align: center; }
        .scan-box { background: #e7f3ff; border: 3px dashed #007bff; padding: 40px; text-align: center; border-radius: 10px; margin-bottom: 30px; }
        .scan-icon { font-size: 4em; color: #007bff; }
        .donor-card { background: #f8f9fa; padding: 20px; border-radius: 8px; border-left: 4px solid #28a745; }
        .info-row { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #dee2e6; }
        .info-label { font-weight: bold; color: #495057; }
        .actions { margin-top: 20px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>📷 Scan Donor Barcode</h2>
                <p>Scan or enter donor barcode to view details</p>
            </div>

            <div class="scan-box">
                <div class="scan-icon">📱</div>
                <h4>Scan Barcode Here</h4>
                <p>Use barcode scanner or enter manually</p>
                <div class="row justify-content-center mt-3">
                    <div class="col-md-6">
                        <asp:TextBox ID="txtBarcode" runat="server" CssClass="form-control form-control-lg text-center" 
                            placeholder="DON000000" AutoPostBack="true" OnTextChanged="txtBarcode_TextChanged" />
                    </div>
                    <div class="col-md-3">
                        <asp:Button ID="btnScan" runat="server" Text="🔍 Search" CssClass="btn btn-primary btn-lg form-control" OnClick="btnScan_Click" />
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <asp:Panel ID="pnlDonorInfo" runat="server" Visible="false">
                <div class="donor-card">
                    <h4>Donor Information</h4>
                    
                    <div class="info-row">
                        <span class="info-label">Donor Code:</span>
                        <span><asp:Label ID="lblDonorCode" runat="server" /></span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">Full Name:</span>
                        <span><asp:Label ID="lblName" runat="server" /></span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">Blood Group:</span>
                        <span style="color: #dc3545; font-weight: bold; font-size: 1.2em;"><asp:Label ID="lblBloodGroup" runat="server" /></span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">Age:</span>
                        <span><asp:Label ID="lblAge" runat="server" /></span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">Phone:</span>
                        <span><asp:Label ID="lblPhone" runat="server" /></span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">Email:</span>
                        <span><asp:Label ID="lblEmail" runat="server" /></span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">Last Donation:</span>
                        <span><asp:Label ID="lblLastDonation" runat="server" /></span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">Total Donations:</span>
                        <span><asp:Label ID="lblTotalDonations" runat="server" /></span>
                    </div>
                    <div class="info-row">
                        <span class="info-label">Eligibility Status:</span>
                        <span><asp:Label ID="lblEligibility" runat="server" CssClass="badge" /></span>
                    </div>
                </div>

                <div class="actions text-center">
                    <asp:Button ID="btnCollectBlood" runat="server" Text="🩸 Collect Blood" CssClass="btn btn-success btn-lg" OnClick="btnCollectBlood_Click" />
                    <asp:Button ID="btnViewHistory" runat="server" Text="📋 View History" CssClass="btn btn-info btn-lg" OnClick="btnViewHistory_Click" />
                    <asp:Button ID="btnSchedule" runat="server" Text="📅 Schedule" CssClass="btn btn-warning btn-lg" OnClick="btnSchedule_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="🔄 Clear" CssClass="btn btn-secondary btn-lg" OnClick="btnClear_Click" />
                </div>
            </asp:Panel>

            <div class="mt-4 text-center">
                <asp:Button ID="btnBack" runat="server" Text="← Back" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
            </div>

            <div class="alert alert-info mt-4">
                <strong>Tips:</strong>
                <ul class="mb-0">
                    <li>Place barcode scanner in the input field</li>
                    <li>Scan the donor's barcode card</li>
                    <li>Or manually enter the donor code (e.g., DON000001)</li>
                    <li>System will auto-search after scanning</li>
                </ul>
            </div>
        </div>
    </form>
</body>
</html>
