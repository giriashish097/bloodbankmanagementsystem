<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewDonations.aspx.cs" Inherits="bloodbankmanagementsystem.Nurse.ViewDonations" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Donations - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1400px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #28a745 0%, #20c997 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .stats { display: flex; gap: 20px; margin-bottom: 30px; }
        .stat-card { flex: 1; background: #f8f9fa; padding: 20px; border-radius: 8px; text-align: center; }
        .stat-number { font-size: 2em; font-weight: bold; color: #28a745; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>View Blood Donations</h2>
                <p>Track all blood donation collections</p>
            </div>

            <div class="stats">
                <div class="stat-card">
                    <div class="stat-number"><asp:Label ID="lblTotalDonations" runat="server">0</asp:Label></div>
                    <div>Total Donations</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number" style="color: #ffc107;"><asp:Label ID="lblCollected" runat="server">0</asp:Label></div>
                    <div>Collected</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number" style="color: #17a2b8;"><asp:Label ID="lblTested" runat="server">0</asp:Label></div>
                    <div>Tested</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number" style="color: #28a745;"><asp:Label ID="lblStored" runat="server">0</asp:Label></div>
                    <div>Stored</div>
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
                    <div class="col-md-2">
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
                    <div class="col-md-2">
                        <label>Blood Group</label>
                        <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlBloodGroup_SelectedIndexChanged">
                            <asp:ListItem Value="">All</asp:ListItem>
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
                    </div>
                    <div class="col-md-2">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary form-control" OnClick="btnSearch_Click" />
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <asp:GridView ID="gvDonations" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="False" 
                OnRowCommand="gvDonations_RowCommand" DataKeyNames="DonationID">
                <Columns>
                    <asp:BoundField DataField="DonationID" HeaderText="ID" />
                    <asp:BoundField DataField="DonationDate" HeaderText="Donation Date" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                    <asp:BoundField DataField="DonorName" HeaderText="Donor" />
                    <asp:BoundField DataField="DonorCode" HeaderText="Barcode" />
                    <asp:TemplateField HeaderText="Blood Group">
                        <ItemTemplate>
                            <span style="color: #dc3545; font-weight: bold; font-size: 1.1em;"><%# Eval("BloodGroup") %></span>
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
                    <asp:BoundField DataField="StorageLocation" HeaderText="Storage" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnViewDetails" runat="server" CommandName="ViewDetails" CommandArgument='<%# Eval("DonationID") %>' 
                                CssClass="btn btn-sm btn-info" Text="Details" />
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
                <asp:Button ID="btnCollectBlood" runat="server" Text="+ Collect Blood" CssClass="btn btn-success" OnClick="btnCollectBlood_Click" />
            </div>
        </div>
    </form>
</body>
</html>
