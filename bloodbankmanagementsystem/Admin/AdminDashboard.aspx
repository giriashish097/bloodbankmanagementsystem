<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="bloodbankmanagementsystem.Admin.AdminDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1200px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .stat-card { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); margin-bottom: 20px; text-align: center; border-left: 4px solid #e74c3c; }
        .stat-number { font-size: 36px; font-weight: bold; color: #e74c3c; }
        .stat-label { color: #666; margin-top: 10px; }
        .action-btn { width: 100%; margin-bottom: 10px; }
        .section { background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h2>Admin Dashboard</h2>
                        <p>Complete system management and control</p>
                    </div>
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-light" OnClick="btnLogout_Click" />
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <div class="row">
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-number"><asp:Label ID="lblTotalUsers" runat="server" Text="0" /></div>
                        <div class="stat-label">Active Users</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-number"><asp:Label ID="lblTotalDonors" runat="server" Text="0" /></div>
                        <div class="stat-label">Total Donors</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-number"><asp:Label ID="lblTotalPatients" runat="server" Text="0" /></div>
                        <div class="stat-label">Total Patients</div>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-number"><asp:Label ID="lblTotalUnits" runat="server" Text="0" /></div>
                        <div class="stat-label">Blood Units Available</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-number"><asp:Label ID="lblPendingRequests" runat="server" Text="0" /></div>
                        <div class="stat-label">Pending Requests</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-number"><asp:Label ID="lblMonthlyDonations" runat="server" Text="0" /></div>
                        <div class="stat-label">Donations This Month</div>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-md-3">
                    <h5>Quick Actions</h5>
                    <asp:Button ID="btnInventory" runat="server" Text="Blood Inventory" CssClass="btn btn-primary action-btn" OnClick="btnInventory_Click" />
                    <asp:Button ID="btnManageRequests" runat="server" Text="Manage Requests" CssClass="btn btn-warning action-btn" OnClick="btnManageRequests_Click" />
                    <asp:Button ID="btnIssueBlood" runat="server" Text="Issue Blood" CssClass="btn btn-success action-btn" OnClick="btnIssueBlood_Click" />
                    <asp:Button ID="btnReports" runat="server" Text="Reports" CssClass="btn btn-info action-btn" OnClick="btnReports_Click" />
                    <asp:Button ID="btnManageUsers" runat="server" Text="Manage Users" CssClass="btn btn-secondary action-btn" OnClick="btnManageUsers_Click" />
                </div>

                <div class="col-md-9">
                    <div class="section">
                        <h5>Blood Inventory Summary</h5>
                        <asp:GridView ID="gvInventory" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="False">
                            <Columns>
                                <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                                <asp:TemplateField HeaderText="Units Available">
                                    <ItemTemplate>
                                        <span class='<%# Convert.ToDecimal(Eval("UnitsAvailable")) < 5 ? "badge bg-danger" : Convert.ToDecimal(Eval("UnitsAvailable")) < 10 ? "badge bg-warning" : "badge bg-success" %>' style="font-size: 14px;">
                                            <%# Eval("UnitsAvailable") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>

                    <div class="section">
                        <h5>Pending Blood Requests (Top 10)</h5>
                        <asp:GridView ID="gvRequests" runat="server" CssClass="table table-striped table-hover" AutoGenerateColumns="False">
                            <Columns>
                                <asp:BoundField DataField="RequestID" HeaderText="Request #" />
                                <asp:BoundField DataField="RequestDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                                <asp:BoundField DataField="PatientName" HeaderText="Patient" />
                                <asp:BoundField DataField="BloodGroup" HeaderText="Blood" />
                                <asp:BoundField DataField="UnitsRequired" HeaderText="Units" />
                                <asp:BoundField DataField="Priority" HeaderText="Priority" />
                                <asp:BoundField DataField="DoctorName" HeaderText="Doctor" />
                            </Columns>
                            <EmptyDataTemplate>
                                <div class="alert alert-info">No pending requests</div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
