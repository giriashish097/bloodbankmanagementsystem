<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DoctorDashboard.aspx.cs" Inherits="bloodbankmanagementsystem.Doctor.DoctorDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Doctor Dashboard - Blood Bank Management</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background: #f4f6f9;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar {
            background: linear-gradient(135deg, #2ecc71 0%, #27ae60 100%);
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
            transition: transform 0.3s;
        }
        .stat-card:hover {
            transform: translateY(-5px);
        }
        .stat-icon {
            font-size: 40px;
            margin-bottom: 10px;
        }
        .stat-number {
            font-size: 32px;
            font-weight: 700;
            color: #333;
        }
        .stat-label {
            color: #666;
            font-size: 14px;
        }
        .card-green { border-left: 4px solid #2ecc71; }
        .card-blue { border-left: 4px solid #3498db; }
        .card-orange { border-left: 4px solid #f39c12; }
        .card-red { border-left: 4px solid #e74c3c; }
        .action-section {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            margin-bottom: 20px;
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
                <a class="navbar-brand" href="#">🩺 Doctor Dashboard</a>
                <div class="navbar-nav ms-auto">
                    <span class="nav-link">Dr. <asp:Label ID="lblUserName" runat="server"></asp:Label></span>
                    <asp:LinkButton ID="btnLogout" runat="server" CssClass="nav-link" OnClick="btnLogout_Click">Logout</asp:LinkButton>
                </div>
            </div>
        </nav>

        <div class="container-fluid mt-4">
            <div class="dashboard-header">
                <h2>Doctor Dashboard</h2>
                <p class="text-muted mb-0">Manage blood requests and patient care</p>
            </div>

            <div class="row">
                <div class="col-md-3">
                    <div class="stat-card card-green">
                        <div class="stat-icon">📦</div>
                        <div class="stat-number"><asp:Label ID="lblTotalUnits" runat="server">0</asp:Label></div>
                        <div class="stat-label">Total Blood Units</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card card-blue">
                        <div class="stat-icon">📋</div>
                        <div class="stat-number"><asp:Label ID="lblMyRequests" runat="server">0</asp:Label></div>
                        <div class="stat-label">My Requests</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card card-orange">
                        <div class="stat-icon">⏳</div>
                        <div class="stat-number"><asp:Label ID="lblPendingRequests" runat="server">0</asp:Label></div>
                        <div class="stat-label">Pending</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card card-red">
                        <div class="stat-icon">✅</div>
                        <div class="stat-number"><asp:Label ID="lblApprovedRequests" runat="server">0</asp:Label></div>
                        <div class="stat-label">Approved</div>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-md-8">
                    <div class="action-section">
                        <h3 class="mb-3">Blood Inventory</h3>
                        <asp:GridView ID="gvBloodInventory" runat="server" CssClass="table table-striped table-hover" AutoGenerateColumns="False">
                            <Columns>
                                <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                                <asp:BoundField DataField="UnitsAvailable" HeaderText="Units Available" />
                                <asp:TemplateField HeaderText="Status">
                                    <ItemTemplate>
                                        <span class='<%# Convert.ToInt32(Eval("UnitsAvailable")) > 10 ? "badge bg-success" : Convert.ToInt32(Eval("UnitsAvailable")) > 5 ? "badge bg-warning" : "badge bg-danger" %>'>
                                            <%# Convert.ToInt32(Eval("UnitsAvailable")) > 10 ? "Available" : Convert.ToInt32(Eval("UnitsAvailable")) > 5 ? "Low Stock" : "Critical" %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="action-section">
                        <h3 class="mb-3">Quick Actions</h3>
                        <asp:Button ID="btnRequestBlood" runat="server" Text="📋 Request Blood" CssClass="btn btn-success action-btn" OnClick="btnRequestBlood_Click" />
                        <asp:Button ID="btnMyRequests" runat="server" Text="📄 My Requests" CssClass="btn btn-primary action-btn" OnClick="btnMyRequests_Click" />
                        <asp:Button ID="btnViewDonors" runat="server" Text="🩸 View Donors" CssClass="btn btn-info action-btn" OnClick="btnViewDonors_Click" />
                        <asp:Button ID="btnPatients" runat="server" Text="👥 Patients" CssClass="btn btn-warning action-btn" OnClick="btnPatients_Click" />
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
