<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="InventoryReports.aspx.cs" Inherits="bloodbankmanagementsystem.Admin.InventoryReports" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Inventory Reports - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1200px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .section { background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
        .report-card { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); margin-bottom: 20px; border-left: 4px solid #e74c3c; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Inventory Reports</h2>
                <p>Comprehensive blood bank reports and analytics</p>
            </div>

            <div class="mb-3">
                <asp:Button ID="btnBack" runat="server" Text="Back to Dashboard" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <div class="row">
                <div class="col-md-4">
                    <h5>Report Type</h5>
                    <asp:Button ID="btnStockReport" runat="server" Text="Stock Levels Report" CssClass="btn btn-primary btn-block mb-2" OnClick="btnStockReport_Click" style="width: 100%;" />
                    <asp:Button ID="btnDonationReport" runat="server" Text="Donation Report" CssClass="btn btn-info btn-block mb-2" OnClick="btnDonationReport_Click" style="width: 100%;" />
                    <asp:Button ID="btnRequestReport" runat="server" Text="Request Report" CssClass="btn btn-warning btn-block mb-2" OnClick="btnRequestReport_Click" style="width: 100%;" />
                    <asp:Button ID="btnExpiryReport" runat="server" Text="Expiry Report" CssClass="btn btn-danger btn-block mb-2" OnClick="btnExpiryReport_Click" style="width: 100%;" />
                </div>

                <div class="col-md-8">
                    <asp:Panel ID="pnlStockReport" runat="server" Visible="false" CssClass="section">
                        <h5>Current Stock Levels</h5>
                        <asp:GridView ID="gvStockReport" runat="server" CssClass="table table-bordered" AutoGenerateColumns="False">
                            <Columns>
                                <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                                <asp:TemplateField HeaderText="Units Available">
                                    <ItemTemplate>
                                        <span class='<%# Convert.ToDecimal(Eval("UnitsAvailable")) < 5 ? "badge bg-danger" : Convert.ToDecimal(Eval("UnitsAvailable")) < 10 ? "badge bg-warning" : "badge bg-success" %>' style="font-size: 14px;">
                                            <%# Eval("UnitsAvailable") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="LastUpdated" HeaderText="Last Updated" DataFormatString="{0:dd-MMM-yyyy HH:mm}" />
                            </Columns>
                        </asp:GridView>
                    </asp:Panel>

                    <asp:Panel ID="pnlDonationReport" runat="server" Visible="false" CssClass="section">
                        <h5>Donations Report (Last 30 Days)</h5>
                        <asp:GridView ID="gvDonationReport" runat="server" CssClass="table table-striped" AutoGenerateColumns="False">
                            <Columns>
                                <asp:BoundField DataField="DonationDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                                <asp:BoundField DataField="DonorName" HeaderText="Donor" />
                                <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                                <asp:BoundField DataField="UnitsCollected" HeaderText="Units" />
                                <asp:BoundField DataField="Status" HeaderText="Status" />
                            </Columns>
                            <EmptyDataTemplate>
                                <div class="alert alert-info">No donations in last 30 days</div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </asp:Panel>

                    <asp:Panel ID="pnlRequestReport" runat="server" Visible="false" CssClass="section">
                        <h5>Blood Requests Report (Last 30 Days)</h5>
                        <asp:GridView ID="gvRequestReport" runat="server" CssClass="table table-striped" AutoGenerateColumns="False">
                            <Columns>
                                <asp:BoundField DataField="RequestDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                                <asp:BoundField DataField="PatientName" HeaderText="Patient" />
                                <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                                <asp:BoundField DataField="UnitsRequired" HeaderText="Units" />
                                <asp:BoundField DataField="Priority" HeaderText="Priority" />
                                <asp:BoundField DataField="Status" HeaderText="Status" />
                            </Columns>
                            <EmptyDataTemplate>
                                <div class="alert alert-info">No requests in last 30 days</div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </asp:Panel>

                    <asp:Panel ID="pnlExpiryReport" runat="server" Visible="false" CssClass="section">
                        <h5>Blood Units Expiry Report (Over 35 Days)</h5>
                        <div class="alert alert-warning">
                            <strong>Warning:</strong> Blood units stored for more than 35 days should be discarded
                        </div>
                        <asp:GridView ID="gvExpiryReport" runat="server" CssClass="table table-striped" AutoGenerateColumns="False">
                            <Columns>
                                <asp:BoundField DataField="DonorCode" HeaderText="Donor Code" />
                                <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                                <asp:BoundField DataField="DonationDate" HeaderText="Donation Date" DataFormatString="{0:dd-MMM-yyyy}" />
                                <asp:BoundField DataField="StorageLocation" HeaderText="Location" />
                                <asp:TemplateField HeaderText="Days in Storage">
                                    <ItemTemplate>
                                        <span class="badge bg-danger">
                                            <%# GetStorageDays(Eval("DonationDate")) %> days
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                            <EmptyDataTemplate>
                                <div class="alert alert-success">No expired or near-expiry blood units</div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </asp:Panel>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
