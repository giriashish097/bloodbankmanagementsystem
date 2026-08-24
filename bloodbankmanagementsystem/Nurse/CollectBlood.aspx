<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CollectBlood.aspx.cs" Inherits="bloodbankmanagementsystem.Nurse.CollectBlood" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Collect Blood - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 900px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #28a745 0%, #20c997 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .donor-info { background: #e7f3ff; padding: 20px; border-left: 4px solid #28a745; margin-bottom: 20px; }
        .form-section { background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
        .warning-box { background: #fff3cd; padding: 15px; border-left: 4px solid #ffc107; margin-bottom: 20px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Blood Collection</h2>
                <p>Record blood donation from donor</p>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <div class="donor-info">
                <h5>Donor Information</h5>
                <div class="row">
                    <div class="col-md-6">
                        <strong>Name:</strong> <asp:Label ID="lblDonorName" runat="server" /><br />
                        <strong>Donor Code:</strong> <asp:Label ID="lblDonorCode" runat="server" /><br />
                        <strong>Blood Group:</strong> <span style="color: #dc3545; font-weight: bold; font-size: 1.3em;"><asp:Label ID="lblBloodGroup" runat="server" /></span>
                    </div>
                    <div class="col-md-6">
                        <strong>Age:</strong> <asp:Label ID="lblAge" runat="server" /><br />
                        <strong>Phone:</strong> <asp:Label ID="lblPhone" runat="server" /><br />
                        <strong>Last Donation:</strong> <asp:Label ID="lblLastDonation" runat="server" />
                    </div>
                </div>
            </div>

            <asp:Panel ID="pnlEligibilityWarning" runat="server" Visible="false" CssClass="warning-box">
                <strong>Warning:</strong> This donor is not eligible for donation yet. Please wait 90 days from last donation.
            </asp:Panel>

            <div class="form-section">
                <h4>Pre-Donation Screening</h4>
                
                <div class="row">
                    <div class="col-md-6">
                        <label>Weight (kg) *</label>
                        <asp:TextBox ID="txtWeight" runat="server" CssClass="form-control" TextMode="Number" step="0.1" />
                        <small class="text-muted">Minimum 50 kg required</small>
                    </div>
                    <div class="col-md-6">
                        <label>Blood Pressure *</label>
                        <asp:TextBox ID="txtBloodPressure" runat="server" CssClass="form-control" placeholder="e.g., 120/80" />
                    </div>
                </div>

                <div class="row mt-3">
                    <div class="col-md-6">
                        <label>Pulse Rate (bpm) *</label>
                        <asp:TextBox ID="txtPulse" runat="server" CssClass="form-control" TextMode="Number" />
                    </div>
                    <div class="col-md-6">
                        <label>Temperature (°C) *</label>
                        <asp:TextBox ID="txtTemperature" runat="server" CssClass="form-control" TextMode="Number" step="0.1" Text="37" />
                    </div>
                </div>

                <div class="row mt-3">
                    <div class="col-md-12">
                        <label>Medical Screening Questions</label>
                        <div class="form-check">
                            <asp:CheckBox ID="chkRecentIllness" runat="server" CssClass="form-check-input" />
                            <label class="form-check-label">Recent illness or fever in last 2 weeks</label>
                        </div>
                        <div class="form-check">
                            <asp:CheckBox ID="chkMedication" runat="server" CssClass="form-check-input" />
                            <label class="form-check-label">Currently on medication</label>
                        </div>
                        <div class="form-check">
                            <asp:CheckBox ID="chkSurgery" runat="server" CssClass="form-check-input" />
                            <label class="form-check-label">Surgery or dental work in last 6 months</label>
                        </div>
                    </div>
                </div>
            </div>

            <div class="form-section">
                <h4>Blood Collection Details</h4>
                
                <div class="row">
                    <div class="col-md-6">
                        <label>Units to Collect *</label>
                        <asp:DropDownList ID="ddlUnits" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0.5">0.5 Units (250ml)</asp:ListItem>
                            <asp:ListItem Value="1" Selected="True">1 Unit (450ml)</asp:ListItem>
                            <asp:ListItem Value="1.5">1.5 Units (675ml)</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-6">
                        <label>Collection Date & Time</label>
                        <asp:TextBox ID="txtCollectionDate" runat="server" CssClass="form-control" TextMode="DateTimeLocal" />
                    </div>
                </div>

                <div class="row mt-3">
                    <div class="col-md-12">
                        <label>Bag/Barcode Number</label>
                        <asp:TextBox ID="txtBagNumber" runat="server" CssClass="form-control" placeholder="Scan or enter bag barcode" />
                    </div>
                </div>

                <div class="row mt-3">
                    <div class="col-md-12">
                        <label>Collection Notes</label>
                        <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Any special observations during collection" />
                    </div>
                </div>
            </div>

            <div class="text-center">
                <asp:Button ID="btnCollect" runat="server" Text="Complete Collection" CssClass="btn btn-success btn-lg" OnClick="btnCollect_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary btn-lg" OnClick="btnCancel_Click" />
            </div>
        </div>
    </form>
</body>
</html>
