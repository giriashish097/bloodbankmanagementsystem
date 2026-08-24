<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ScheduleDonation.aspx.cs" Inherits="bloodbankmanagementsystem.Reception.ScheduleDonation" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Schedule Donation - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 900px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #dc3545 0%, #c82333 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .form-section { background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
        .donor-info { background: #e7f3ff; padding: 15px; border-left: 4px solid #007bff; margin-bottom: 20px; }
        .btn-scan { background: #28a745; color: white; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>📅 Schedule Blood Donation</h2>
                <p>Schedule appointment for blood donation</p>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <div class="form-section">
                <h4>Search Donor</h4>
                <div class="row">
                    <div class="col-md-6">
                        <label>Donor Barcode/Name</label>
                        <asp:TextBox ID="txtSearchDonor" runat="server" CssClass="form-control" placeholder="Enter barcode or name" />
                    </div>
                    <div class="col-md-3">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnSearch" runat="server" Text="🔍 Search" CssClass="btn btn-primary form-control" OnClick="btnSearch_Click" />
                    </div>
                    <div class="col-md-3">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnScan" runat="server" Text="📷 Scan" CssClass="btn btn-scan form-control" OnClick="btnScan_Click" />
                    </div>
                </div>

                <asp:Panel ID="pnlDonorList" runat="server" Visible="false" CssClass="mt-3">
                    <asp:GridView ID="gvDonors" runat="server" CssClass="table table-bordered" AutoGenerateColumns="False" OnRowCommand="gvDonors_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="DonorCode" HeaderText="Barcode" />
                            <asp:BoundField DataField="FullName" HeaderText="Name" />
                            <asp:BoundField DataField="BloodGroup" HeaderText="Blood" />
                            <asp:BoundField DataField="Phone" HeaderText="Phone" />
                            <asp:TemplateField>
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnSelect" runat="server" CommandName="SelectDonor" CommandArgument='<%# Eval("DonorID") %>' CssClass="btn btn-sm btn-success" Text="Select" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </asp:Panel>
            </div>

            <asp:Panel ID="pnlDonorInfo" runat="server" Visible="false">
                <div class="donor-info">
                    <h5>Selected Donor</h5>
                    <div class="row">
                        <div class="col-md-6">
                            <strong>Name:</strong> <asp:Label ID="lblDonorName" runat="server" /><br />
                            <strong>Blood Group:</strong> <asp:Label ID="lblBloodGroup" runat="server" /><br />
                            <strong>Phone:</strong> <asp:Label ID="lblPhone" runat="server" />
                        </div>
                        <div class="col-md-6">
                            <strong>Last Donation:</strong> <asp:Label ID="lblLastDonation" runat="server" /><br />
                            <strong>Eligibility:</strong> <asp:Label ID="lblEligibility" runat="server" /><br />
                            <asp:Button ID="btnChangeDonor" runat="server" Text="Change" CssClass="btn btn-sm btn-secondary mt-2" OnClick="btnChangeDonor_Click" />
                        </div>
                    </div>
                </div>

                <div class="form-section">
                    <h4>Appointment Details</h4>
                    <div class="row">
                        <div class="col-md-6">
                            <label>Appointment Date *</label>
                            <asp:TextBox ID="txtAppointmentDate" runat="server" CssClass="form-control" TextMode="Date" />
                        </div>
                        <div class="col-md-6">
                            <label>Appointment Time *</label>
                            <asp:TextBox ID="txtAppointmentTime" runat="server" CssClass="form-control" TextMode="Time" />
                        </div>
                    </div>
                    <div class="row mt-3">
                        <div class="col-md-12">
                            <label>Notes</label>
                            <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Special instructions or notes" />
                        </div>
                    </div>
                </div>

                <div class="text-center">
                    <asp:Button ID="btnSchedule" runat="server" Text="📅 Schedule Appointment" CssClass="btn btn-success btn-lg" OnClick="btnSchedule_Click" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary btn-lg" OnClick="btnCancel_Click" />
                </div>
            </asp:Panel>

            <div class="mt-3">
                <asp:Button ID="btnBack" runat="server" Text="← Back to Dashboard" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
            </div>
        </div>
    </form>
</body>
</html>
