<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="NurseDashboard.aspx.cs" Inherits="bloodbankmanagementsystem.Nurse.NurseDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Nurse Dashboard - Blood Bank Management</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background: #f4f6f9;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar {
            background: linear-gradient(135deg, #3498db 0%, #2980b9 100%);
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .navbar-brand, .nav-link {
            color: white !important;
        }
        .dashboard-header {
            background: white;
            padding: 30px;
            margin: 20px 0;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .stat-card {
            background: white;
            border-radius: 10px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
        }
        .stat-icon {
            font-size: 40px;
        }
        .stat-number {
            font-size: 32px;
            font-weight: 700;
        }
        .action-section {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
        }
        .action-btn {
            width: 100%;
            margin-bottom: 10px;
            padding: 12px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark">
            <div class="container-fluid">
                <a class="navbar-brand" href="#">💉 Nurse Dashboard</a>
                <div class="navbar-nav ms-auto">
                    <span class="nav-link">Nurse <asp:Label ID="lblUserName" runat="server"></asp:Label></span>
                    <asp:LinkButton ID="btnLogout" runat="server" CssClass="nav-link" OnClick="btnLogout_Click">Logout</asp:LinkButton>
                </div>
            </div>
        </nav>

        <div class="container-fluid mt-4">
            <div class="dashboard-header">
                <h2>Nurse Dashboard</h2>
                <p class="text-muted mb-0">Patient care and blood administration</p>
            </div>

            <div class="row">
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-icon">🩸</div>
                        <div class="stat-number"><asp:Label ID="lblTotalDonors" runat="server">0</asp:Label></div>
                        <div>Total Donors</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-icon">💉</div>
                        <div class="stat-number"><asp:Label ID="lblTotalDonations" runat="server">0</asp:Label></div>
                        <div>Total Donations</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stat-card">
                        <div class="stat-icon">📦</div>
                        <div class="stat-number"><asp:Label ID="lblTotalUnits" runat="server">0</asp:Label></div>
                        <div>Available Units</div>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-md-8">
                    <div class="action-section">
                        <h3>Blood Inventory</h3>
                        <asp:GridView ID="gvBloodInventory" runat="server" CssClass="table table-striped" AutoGenerateColumns="False">
                            <Columns>
                                <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                                <asp:BoundField DataField="UnitsAvailable" HeaderText="Units Available" />
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="action-section">
                        <h3>Quick Actions</h3>
                        <asp:Button ID="btnViewDonors" runat="server" Text="🩸 View Donors" CssClass="btn btn-primary action-btn" OnClick="btnViewDonors_Click" />
                        <asp:Button ID="btnViewDonations" runat="server" Text="💉 View Donations" CssClass="btn btn-success action-btn" OnClick="btnViewDonations_Click" />
                        <asp:Button ID="btnViewRequests" runat="server" Text="📋 Blood Requests" CssClass="btn btn-info action-btn" OnClick="btnViewRequests_Click" />
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
