<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TestReport.aspx.cs" Inherits="bloodbankmanagementsystem.LabTech.TestReport" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Test Report - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 900px; background: white; padding: 40px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .report-header { text-align: center; border-bottom: 3px solid #17a2b8; padding-bottom: 20px; margin-bottom: 30px; }
        .section-title { background: #17a2b8; color: white; padding: 10px; margin: 20px 0 10px 0; font-weight: bold; border-radius: 5px; }
        .detail-row { display: flex; padding: 10px 0; border-bottom: 1px solid #dee2e6; }
        .detail-label { font-weight: bold; width: 250px; color: #495057; }
        .detail-value { flex: 1; }
        .test-pass { color: #28a745; font-weight: bold; }
        .test-fail { color: #dc3545; font-weight: bold; }
        .test-inconclusive { color: #ffc107; font-weight: bold; }
        @media print { .no-print { display: none; } body { background: white; } }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="report-header">
                <h2>BLOOD TEST REPORT</h2>
                <p>Blood Bank Management System</p>
                <p class="text-muted">Report ID: <asp:Label ID="lblReportID" runat="server" /></p>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <div class="section-title">Donor Information</div>
            <div class="detail-row">
                <span class="detail-label">Donor Name:</span>
                <span class="detail-value"><asp:Label ID="lblDonorName" runat="server" /></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Donor Code:</span>
                <span class="detail-value"><asp:Label ID="lblDonorCode" runat="server" /></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Blood Group:</span>
                <span class="detail-value" style="color: #dc3545; font-weight: bold; font-size: 1.3em;">
                    <asp:Label ID="lblBloodGroup" runat="server" />
                </span>
            </div>

            <div class="section-title">Donation Details</div>
            <div class="detail-row">
                <span class="detail-label">Donation Date:</span>
                <span class="detail-value"><asp:Label ID="lblDonationDate" runat="server" /></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Units Collected:</span>
                <span class="detail-value"><asp:Label ID="lblUnits" runat="server" /></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Collected By:</span>
                <span class="detail-value"><asp:Label ID="lblCollectedBy" runat="server" /></span>
            </div>

            <div class="section-title">Screening Test Results</div>
            <div class="detail-row">
                <span class="detail-label">HIV (1 & 2):</span>
                <span class="detail-value"><asp:Label ID="lblHIV" runat="server" CssClass="test-result" /></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Hepatitis B (HBsAg):</span>
                <span class="detail-value"><asp:Label ID="lblHepB" runat="server" CssClass="test-result" /></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Hepatitis C (HCV):</span>
                <span class="detail-value"><asp:Label ID="lblHepC" runat="server" CssClass="test-result" /></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Syphilis (VDRL):</span>
                <span class="detail-value"><asp:Label ID="lblSyphilis" runat="server" CssClass="test-result" /></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Malaria:</span>
                <span class="detail-value"><asp:Label ID="lblMalaria" runat="server" CssClass="test-result" /></span>
            </div>

            <div class="section-title">Blood Quality Parameters</div>
            <div class="detail-row">
                <span class="detail-label">Hemoglobin:</span>
                <span class="detail-value"><asp:Label ID="lblHemoglobin" runat="server" /> g/dL</span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Platelet Count:</span>
                <span class="detail-value"><asp:Label ID="lblPlatelet" runat="server" /> x10^9/L</span>
            </div>
            <div class="detail-row">
                <span class="detail-label">White Blood Cell Count:</span>
                <span class="detail-value"><asp:Label ID="lblWBC" runat="server" /> x10^9/L</span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Blood Temperature:</span>
                <span class="detail-value"><asp:Label ID="lblTemperature" runat="server" /> °C</span>
            </div>

            <div class="section-title">Test Information</div>
            <div class="detail-row">
                <span class="detail-label">Test Date:</span>
                <span class="detail-value"><asp:Label ID="lblTestDate" runat="server" /></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Tested By:</span>
                <span class="detail-value"><asp:Label ID="lblTestedBy" runat="server" /></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Final Status:</span>
                <span class="detail-value"><asp:Label ID="lblFinalStatus" runat="server" CssClass="badge" /></span>
            </div>

            <asp:Panel ID="pnlNotes" runat="server" Visible="false">
                <div class="section-title">Test Notes & Observations</div>
                <div style="padding: 15px; background: #f8f9fa; border-radius: 5px;">
                    <asp:Label ID="lblNotes" runat="server" />
                </div>
            </asp:Panel>

            <div class="mt-4 no-print text-center">
                <asp:Button ID="btnPrint" runat="server" Text="Print Report" CssClass="btn btn-primary btn-lg" OnClientClick="window.print(); return false;" />
                <asp:Button ID="btnBack" runat="server" Text="Back to Results" CssClass="btn btn-secondary btn-lg" OnClick="btnBack_Click" />
            </div>
        </div>
    </form>
</body>
</html>
