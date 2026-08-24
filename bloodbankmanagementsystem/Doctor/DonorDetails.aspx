<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DonorDetails.aspx.cs" Inherits="bloodbankmanagementsystem.Doctor.DonorDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Donor Details - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1000px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #2ecc71 0%, #27ae60 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .info-section { background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
        .info-label { font-weight: 600; color: #666; }
        .barcode-section { text-align: center; padding: 20px; background: white; border: 2px dashed #2ecc71; border-radius: 8px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Donor Details</h2>
                <p>Complete donor information and donation history</p>
            </div>

            <div class="mb-3">
                <asp:Button ID="btnBack" runat="server" Text="Back" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <asp:Panel ID="pnlDonorInfo" runat="server" Visible="false">
                <div class="row">
                    <div class="col-md-8">
                        <div class="info-section">
                            <h4>Personal Information</h4>
                            <div class="row">
                                <div class="col-md-6">
                                    <p><span class="info-label">Donor Code:</span> <asp:Label ID="lblDonorCode" runat="server" /></p>
                                    <p><span class="info-label">Full Name:</span> <asp:Label ID="lblFullName" runat="server" /></p>
                                    <p><span class="info-label">Age:</span> <asp:Label ID="lblAge" runat="server" /></p>
                                    <p><span class="info-label">Gender:</span> <asp:Label ID="lblGender" runat="server" /></p>
                                </div>
                                <div class="col-md-6">
                                    <p><span class="info-label">Blood Group:</span> <asp:Label ID="lblBloodGroup" runat="server" CssClass="badge bg-danger" style="font-size: 16px;" /></p>
                                    <p><span class="info-label">Phone:</span> <asp:Label ID="lblPhone" runat="server" /></p>
                                    <p><span class="info-label">Email:</span> <asp:Label ID="lblEmail" runat="server" /></p>
                                    <p><span class="info-label">Status:</span> <asp:Label ID="lblStatus" runat="server" /></p>
                                </div>
                            </div>
                            <p><span class="info-label">Address:</span> <asp:Label ID="lblAddress" runat="server" /></p>
                        </div>

                        <div class="info-section">
                            <h4>Medical Information</h4>
                            <div class="row">
                                <div class="col-md-6">
                                    <p><span class="info-label">Weight:</span> <asp:Label ID="lblWeight" runat="server" /> kg</p>
                                    <p><span class="info-label">Last Donation:</span> <asp:Label ID="lblLastDonation" runat="server" /></p>
                                </div>
                                <div class="col-md-6">
                                    <p><span class="info-label">Total Donations:</span> <asp:Label ID="lblTotalDonations" runat="server" /></p>
                                    <p><span class="info-label">Registration Date:</span> <asp:Label ID="lblRegDate" runat="server" /></p>
                                </div>
                            </div>
                            <asp:Panel ID="pnlMedicalHistory" runat="server" Visible="false">
                                <p><span class="info-label">Medical History:</span> <asp:Label ID="lblMedicalHistory" runat="server" /></p>
                            </asp:Panel>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="barcode-section">
                            <h5>Donor Barcode</h5>
                            <asp:Image ID="imgBarcode" runat="server" CssClass="img-fluid" />
                            <p class="mt-2"><asp:Label ID="lblBarcodeText" runat="server" /></p>
                        </div>
                    </div>
                </div>

                <div class="info-section">
                    <h4>Donation History</h4>
                    <asp:GridView ID="gvDonationHistory" runat="server" CssClass="table table-striped table-hover" AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="DonationDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                            <asp:BoundField DataField="UnitsCollected" HeaderText="Units" />
                            <asp:BoundField DataField="Status" HeaderText="Status" />
                            <asp:TemplateField HeaderText="Test Results">
                                <ItemTemplate>
                                    <span class='<%# Eval("Status").ToString() == "Tested" || Eval("Status").ToString() == "Stored" ? "badge bg-success" : "badge bg-warning" %>'>
                                        <%# Eval("Status").ToString() == "Tested" || Eval("Status").ToString() == "Stored" ? "Passed" : "Pending" %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="alert alert-info">No donation history found</div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </asp:Panel>
        </div>
    </form>
</body>
</html>
