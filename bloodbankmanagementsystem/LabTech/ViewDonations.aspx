<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewDonations.aspx.cs" Inherits="bloodbankmanagementsystem.LabTech.ViewDonations" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Donations - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1400px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #17a2b8 0%, #138496 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .stats { display: flex; gap: 20px; margin-bottom: 30px; }
        .stat-card { flex: 1; background: #f8f9fa; padding: 20px; border-radius: 8px; text-align: center; }
        .stat-number { font-size: 2em; font-weight: bold; color: #17a2b8; }
        .status-collected { background: #fff3cd; }
        .status-testing { background: #cfe2ff; }
        .status-tested { background: #d1e7dd; }
        .status-rejected { background: #f8d7da; }
        .status-stored { background: #d4edda; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Blood Donations</h2>
                <p>View and track all blood donations</p>
            </div>

            <div class="stats">
                <div class="stat-card">
                    <div class="stat-number"><asp:Label ID="lblTotalDonations" runat="server">0</asp:Label></div>
                    <div>Total Donations</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number" style="color: #ffc107;"><asp:Label ID="lblPendingTests" runat="server">0</asp:Label></div>
                    <div>Pending Tests</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number" style="color: #28a745;"><asp:Label ID="lblTested" runat="server">0</asp:Label></div>
                    <div>Tested</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number" style="color: #dc3545;"><asp:Label ID="lblRejected" runat="server">0</asp:Label></div>
                    <div>Rejected</div>
                </div>
            </div>

            <div class="mb-3">
                <div class="row">
                    <div class="col-md-3">
                        <label>Filter by Date</label>
                        <asp:DropDownList ID="ddlDateFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDateFilter_SelectedIndexChanged">
                            <asp:ListItem Value="today">Today</asp:ListItem>
                            <asp:ListItem Value="yesterday">Yesterday</asp:ListItem>
                            <asp:ListItem Value="week" Selected="True">This Week</asp:ListItem>
                            <asp:ListItem Value="month">This Month</asp:ListItem>
                            <asp:ListItem Value="all">All Time</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label>Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                            <asp:ListItem Value="">All Status</asp:ListItem>
                            <asp:ListItem Value="Collected">Collected</asp:ListItem>
                            <asp:ListItem Value="Testing">Testing</asp:ListItem>
                            <asp:ListItem Value="Tested">Tested</asp:ListItem>
                            <asp:ListItem Value="Rejected">Rejected</asp:ListItem>
                            <asp:ListItem Value="Stored">Stored</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label>Blood Group</label>
                        <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlBloodGroup_SelectedIndexChanged">
                            <asp:ListItem Value="">All Blood Groups</asp:ListItem>
                            <asp:ListItem>A+</asp:ListItem>
                            <asp:ListItem>A-</asp:ListItem>
                            <asp:ListItem>B+</asp:ListItem>
                            <asp:ListItem>B-</asp:ListItem>
                            <asp:ListItem>AB+</asp:ListItem>
                            <asp:ListItem>AB-</asp:ListItem>
                            <asp:ListItem>O+</asp:ListItem>
                            <asp:ListItem>O-</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label>Search</label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Donor name/barcode" />
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary btn-sm mt-1" OnClick="btnSearch_Click" />
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <asp:GridView ID="gvDonations" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="False" 
                OnRowCommand="gvDonations_RowCommand" DataKeyNames="DonationID">
                <Columns>
                    <asp:BoundField DataField="DonationID" HeaderText="ID" />
                    <asp:BoundField DataField="DonationDate" HeaderText="Donation Date" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                    <asp:BoundField DataField="DonorName" HeaderText="Donor Name" />
                    <asp:BoundField DataField="DonorCode" HeaderText="Barcode" />
                    <asp:TemplateField HeaderText="Blood Group">
                        <ItemTemplate>
                            <span style="color: #dc3545; font-weight: bold;"><%# Eval("BloodGroup") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="UnitsCollected" HeaderText="Units" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# "badge bg-" + GetStatusColor(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="CollectedBy" HeaderText="Collected By" />
                    <asp:BoundField DataField="TestedBy" HeaderText="Tested By" />
                    <asp:BoundField DataField="TestedDate" HeaderText="Test Date" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnViewDetails" runat="server" CommandName="ViewDetails" CommandArgument='<%# Eval("DonationID") %>' 
                                CssClass="btn btn-sm btn-info" Text="Details" />
                            <asp:LinkButton ID="btnStartTest" runat="server" CommandName="StartTest" CommandArgument='<%# Eval("DonationID") %>' 
                                CssClass="btn btn-sm btn-success" Text="Test" Visible='<%# Eval("Status").ToString() == "Collected" %>' />
                            <asp:LinkButton ID="btnViewReport" runat="server" CommandName="ViewReport" CommandArgument='<%# Eval("DonationID") %>' 
                                CssClass="btn btn-sm btn-primary" Text="Report" Visible='<%# Eval("Status").ToString() == "Tested" || Eval("Status").ToString() == "Rejected" %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="alert alert-info">No donations found.</div>
                </EmptyDataTemplate>
            </asp:GridView>

            <div class="mt-3">
                <asp:Button ID="btnBack" runat="server" Text="Back to Dashboard" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
                <asp:Button ID="btnRefresh" runat="server" Text="Refresh" CssClass="btn btn-primary" OnClick="btnRefresh_Click" />
                <asp:Button ID="btnPendingTests" runat="server" Text="Pending Tests" CssClass="btn btn-warning" OnClick="btnPendingTests_Click" />
                <asp:Button ID="btnTestResults" runat="server" Text="Test Results" CssClass="btn btn-success" OnClick="btnTestResults_Click" />
            </div>
        </div>
    </form>
</body>
</html>
