<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PendingTests.aspx.cs" Inherits="bloodbankmanagementsystem.LabTech.PendingTests" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Pending Tests - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1400px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #17a2b8 0%, #138496 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .stats { display: flex; gap: 20px; margin-bottom: 30px; }
        .stat-card { flex: 1; background: #f8f9fa; padding: 20px; border-radius: 8px; text-align: center; }
        .stat-number { font-size: 2em; font-weight: bold; color: #17a2b8; }
        .urgent { background: #fff3cd; }
        .priority-high { color: #dc3545; font-weight: bold; }
        .priority-medium { color: #ffc107; font-weight: bold; }
        .priority-low { color: #28a745; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Pending Blood Tests</h2>
                <p>Review and process blood donations for testing</p>
            </div>

            <div class="stats">
                <div class="stat-card">
                    <div class="stat-number"><asp:Label ID="lblPendingCount" runat="server">0</asp:Label></div>
                    <div>Pending Tests</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number"><asp:Label ID="lblUrgentCount" runat="server">0</asp:Label></div>
                    <div>Urgent (Today)</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number"><asp:Label ID="lblCompletedToday" runat="server">0</asp:Label></div>
                    <div>Completed Today</div>
                </div>
            </div>

            <div class="mb-3">
                <div class="row">
                    <div class="col-md-3">
                        <label>Filter by Date</label>
                        <asp:DropDownList ID="ddlDateFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDateFilter_SelectedIndexChanged">
                            <asp:ListItem Value="all" Selected="True">All Pending</asp:ListItem>
                            <asp:ListItem Value="today">Today</asp:ListItem>
                            <asp:ListItem Value="yesterday">Yesterday</asp:ListItem>
                            <asp:ListItem Value="week">This Week</asp:ListItem>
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
                    <div class="col-md-4">
                        <label>Search</label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Donor name or barcode" />
                    </div>
                    <div class="col-md-2">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary form-control" OnClick="btnSearch_Click" />
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <asp:GridView ID="gvPendingTests" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="False" 
                OnRowCommand="gvPendingTests_RowCommand" DataKeyNames="DonationID">
                <Columns>
                    <asp:BoundField DataField="DonationID" HeaderText="ID" />
                    <asp:BoundField DataField="DonationDate" HeaderText="Donation Date" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                    <asp:BoundField DataField="DonorName" HeaderText="Donor" />
                    <asp:BoundField DataField="DonorCode" HeaderText="Barcode" />
                    <asp:TemplateField HeaderText="Blood Group">
                        <ItemTemplate>
                            <span style="color: #dc3545; font-weight: bold;"><%# Eval("BloodGroup") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="UnitsCollected" HeaderText="Units" />
                    <asp:TemplateField HeaderText="Priority">
                        <ItemTemplate>
                            <span class='<%# GetPriorityClass(Eval("DonationDate")) %>'>
                                <%# GetPriorityText(Eval("DonationDate")) %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="CollectedBy" HeaderText="Collected By" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnStartTest" runat="server" CommandName="StartTest" CommandArgument='<%# Eval("DonationID") %>' 
                                CssClass="btn btn-sm btn-success" Text="Start Test" />
                            <asp:LinkButton ID="btnViewDetails" runat="server" CommandName="ViewDetails" CommandArgument='<%# Eval("DonationID") %>' 
                                CssClass="btn btn-sm btn-info" Text="Details" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="alert alert-info">No pending tests found.</div>
                </EmptyDataTemplate>
            </asp:GridView>

            <div class="mt-3">
                <asp:Button ID="btnBack" runat="server" Text="Back to Dashboard" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
                <asp:Button ID="btnRefresh" runat="server" Text="Refresh" CssClass="btn btn-primary" OnClick="btnRefresh_Click" />
            </div>
        </div>
    </form>
</body>
</html>
