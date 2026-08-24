<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DonorDetails.aspx.cs" Inherits="bloodbankmanagementsystem.Nurse.DonorDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Donor Details - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1000px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #dc3545 0%, #c82333 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .detail-card { background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
        .detail-row { display: flex; padding: 10px 0; border-bottom: 1px solid #dee2e6; }
        .detail-label { font-weight: bold; width: 200px; color: #495057; }
        .detail-value { flex: 1; }
        .section-title { background: #e9ecef; padding: 10px; margin: 20px 0 10px 0; font-weight: bold; border-radius: 5px; }
        .blood-type { color: #dc3545; font-size: 2em; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Donor Details</h2>
                <p>Complete donor information and history</p>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <div class="detail-card">
                <div class="row">
                    <div class="col-md-8">
                        <h3><asp:Label ID="lblFullName" runat="server" /></h3>
                        <p class="text-muted">Donor Code: <asp:Label ID="lblDonorCode" runat="server" /></p>
                    </div>
                    <div class="col-md-4 text-end">
                        <div class="blood-type"><asp:Label ID="lblBloodGroup" runat="server" /></div>
                        <asp:Label ID="lblEligibility" runat="server" CssClass="badge" />
                        <asp:Label ID="lblStatus" runat="server" CssClass="badge" />
                    </div>
                </div>

                <div class="section-title">Personal Information</div>
                <div class="detail-row">
                    <span class="detail-label">Gender:</span>
                    <span class="detail-value"><asp:Label ID="lblGender" runat="server" /></span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Date of Birth:</span>
                    <span class="detail-value"><asp:Label ID="lblDOB" runat="server" /></span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Age:</span>
                    <span class="detail-value"><asp:Label ID="lblAge" runat="server" /></span>
                </div>

                <div class="section-title">Contact Information</div>
                <div class="detail-row">
                    <span class="detail-label">Phone:</span>
                    <span class="detail-value"><asp:Label ID="lblPhone" runat="server" /></span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Email:</span>
                    <span class="detail-value"><asp:Label ID="lblEmail" runat="server" /></span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Address:</span>
                    <span class="detail-value"><asp:Label ID="lblAddress" runat="server" /></span>
                </div>

                <div class="section-title">Medical Information</div>
                <div class="detail-row">
                    <span class="detail-label">Blood Group:</span>
                    <span class="detail-value blood-type" style="font-size: 1.5em;"><asp:Label ID="lblBloodGroup2" runat="server" /></span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Medical Conditions:</span>
                    <span class="detail-value"><asp:Label ID="lblMedicalConditions" runat="server" /></span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">ID Proof:</span>
                    <span class="detail-value"><asp:Label ID="lblIDProof" runat="server" /></span>
                </div>

                <div class="section-title">Donation Statistics</div>
                <div class="detail-row">
                    <span class="detail-label">Registered Date:</span>
                    <span class="detail-value"><asp:Label ID="lblRegisteredDate" runat="server" /></span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Last Donation:</span>
                    <span class="detail-value"><asp:Label ID="lblLastDonation" runat="server" /></span>
                </div>
                <div class="detail-row">
                    <span class="detail-label">Total Donations:</span>
                    <span class="detail-value"><asp:Label ID="lblTotalDonations" runat="server" /></span>
                </div>
            </div>

            <div class="section-title">Donation History</div>
            <asp:GridView ID="gvHistory" runat="server" CssClass="table table-striped" AutoGenerateColumns="False">
                <Columns>
                    <asp:BoundField DataField="DonationDate" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                    <asp:BoundField DataField="UnitsCollected" HeaderText="Units" />
                    <asp:BoundField DataField="Status" HeaderText="Status" />
                    <asp:BoundField DataField="CollectedBy" HeaderText="Collected By" />
                </Columns>
                <EmptyDataTemplate>
                    <div class="alert alert-info">No donation history found.</div>
                </EmptyDataTemplate>
            </asp:GridView>

            <div class="mt-4">
                <asp:Button ID="btnSchedule" runat="server" Text="Collect Blood" CssClass="btn btn-success" OnClick="btnSchedule_Click" />
                <asp:Button ID="btnViewBarcode" runat="server" Text="View Barcode" CssClass="btn btn-info" OnClick="btnViewBarcode_Click" />
                <asp:Button ID="btnEdit" runat="server" Text="Edit Details" CssClass="btn btn-warning" OnClick="btnEdit_Click" Visible="false" />
                <asp:Button ID="btnBack" runat="server" Text="Back to List" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
            </div>
        </div>
    </form>
</body>
</html>
