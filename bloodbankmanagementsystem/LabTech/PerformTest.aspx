<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PerformTest.aspx.cs" Inherits="bloodbankmanagementsystem.LabTech.PerformTest" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Perform Blood Test - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1000px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #17a2b8 0%, #138496 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .donor-info { background: #e7f3ff; padding: 15px; border-left: 4px solid #17a2b8; margin-bottom: 20px; }
        .test-section { background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
        .test-result { display: flex; align-items: center; margin-bottom: 15px; }
        .test-label { width: 200px; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Blood Testing Form</h2>
                <p>Complete all required tests before approval</p>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <div class="donor-info">
                <h5>Donation Information</h5>
                <div class="row">
                    <div class="col-md-6">
                        <strong>Donor:</strong> <asp:Label ID="lblDonorName" runat="server" /><br />
                        <strong>Barcode:</strong> <asp:Label ID="lblBarcode" runat="server" /><br />
                        <strong>Blood Group:</strong> <asp:Label ID="lblBloodGroup" runat="server" />
                    </div>
                    <div class="col-md-6">
                        <strong>Donation Date:</strong> <asp:Label ID="lblDonationDate" runat="server" /><br />
                        <strong>Units:</strong> <asp:Label ID="lblUnits" runat="server" /><br />
                        <strong>Collected By:</strong> <asp:Label ID="lblCollectedBy" runat="server" />
                    </div>
                </div>
            </div>

            <div class="test-section">
                <h4>Mandatory Screening Tests</h4>
                
                <div class="test-result">
                    <span class="test-label">HIV (1 & 2):</span>
                    <asp:DropDownList ID="ddlHIV" runat="server" CssClass="form-control" style="width: 200px;">
                        <asp:ListItem Value="">-- Select --</asp:ListItem>
                        <asp:ListItem Value="Negative">Negative</asp:ListItem>
                        <asp:ListItem Value="Positive">Positive</asp:ListItem>
                        <asp:ListItem Value="Inconclusive">Inconclusive</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="test-result">
                    <span class="test-label">Hepatitis B (HBsAg):</span>
                    <asp:DropDownList ID="ddlHepB" runat="server" CssClass="form-control" style="width: 200px;">
                        <asp:ListItem Value="">-- Select --</asp:ListItem>
                        <asp:ListItem Value="Negative">Negative</asp:ListItem>
                        <asp:ListItem Value="Positive">Positive</asp:ListItem>
                        <asp:ListItem Value="Inconclusive">Inconclusive</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="test-result">
                    <span class="test-label">Hepatitis C (HCV):</span>
                    <asp:DropDownList ID="ddlHepC" runat="server" CssClass="form-control" style="width: 200px;">
                        <asp:ListItem Value="">-- Select --</asp:ListItem>
                        <asp:ListItem Value="Negative">Negative</asp:ListItem>
                        <asp:ListItem Value="Positive">Positive</asp:ListItem>
                        <asp:ListItem Value="Inconclusive">Inconclusive</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="test-result">
                    <span class="test-label">Syphilis (VDRL):</span>
                    <asp:DropDownList ID="ddlSyphilis" runat="server" CssClass="form-control" style="width: 200px;">
                        <asp:ListItem Value="">-- Select --</asp:ListItem>
                        <asp:ListItem Value="Negative">Negative</asp:ListItem>
                        <asp:ListItem Value="Positive">Positive</asp:ListItem>
                        <asp:ListItem Value="Inconclusive">Inconclusive</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="test-result">
                    <span class="test-label">Malaria:</span>
                    <asp:DropDownList ID="ddlMalaria" runat="server" CssClass="form-control" style="width: 200px;">
                        <asp:ListItem Value="">-- Select --</asp:ListItem>
                        <asp:ListItem Value="Negative">Negative</asp:ListItem>
                        <asp:ListItem Value="Positive">Positive</asp:ListItem>
                        <asp:ListItem Value="Inconclusive">Inconclusive</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="test-section">
                <h4>Blood Quality Parameters</h4>
                
                <div class="row">
                    <div class="col-md-6">
                        <label>Hemoglobin (g/dL)</label>
                        <asp:TextBox ID="txtHemoglobin" runat="server" CssClass="form-control" TextMode="Number" step="0.1" placeholder="12.0 - 18.0" />
                    </div>
                    <div class="col-md-6">
                        <label>Platelet Count (x10^9/L)</label>
                        <asp:TextBox ID="txtPlatelet" runat="server" CssClass="form-control" TextMode="Number" placeholder="150 - 450" />
                    </div>
                </div>
                <div class="row mt-3">
                    <div class="col-md-6">
                        <label>White Blood Cell Count (x10^9/L)</label>
                        <asp:TextBox ID="txtWBC" runat="server" CssClass="form-control" TextMode="Number" step="0.1" placeholder="4.0 - 11.0" />
                    </div>
                    <div class="col-md-6">
                        <label>Blood Temperature (°C)</label>
                        <asp:TextBox ID="txtTemperature" runat="server" CssClass="form-control" TextMode="Number" step="0.1" placeholder="2 - 6" />
                    </div>
                </div>
            </div>

            <div class="test-section">
                <h4>Test Notes & Observations</h4>
                <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Enter any additional observations or notes" />
            </div>

            <div class="text-center">
                <asp:Button ID="btnSaveTest" runat="server" Text="Save & Complete Test" CssClass="btn btn-success btn-lg" OnClick="btnSaveTest_Click" />
                <asp:Button ID="btnSaveDraft" runat="server" Text="Save Draft" CssClass="btn btn-warning btn-lg" OnClick="btnSaveDraft_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary btn-lg" OnClick="btnCancel_Click" />
            </div>
        </div>
    </form>
</body>
</html>
