<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewRequests.aspx.cs" Inherits="bloodbankmanagementsystem.Nurse.ViewRequests" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Blood Requests - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1400px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #28a745 0%, #20c997 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .stats { display: flex; gap: 20px; margin-bottom: 30px; }
        .stat-card { flex: 1; background: #f8f9fa; padding: 20px; border-radius: 8px; text-align: center; }
        .stat-number { font-size: 2em; font-weight: bold; color: #28a745; }
        .urgent { background: #fff3cd; border-left: 4px solid #ffc107; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Blood Requests</h2>
                <p>View and manage blood transfusion requests</p>
            </div>

            <div class="stats">
                <div class="stat-card">
                    <div class="stat-number"><asp:Label ID="lblTotalRequests" runat="server">0</asp:Label></div>
                    <div>Total Requests</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number" style="color: #ffc107;"><asp:Label ID="lblPending" runat="server">0</asp:Label></div>
                    <div>Pending</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number" style="color: #dc3545;"><asp:Label ID="lblUrgent" runat="server">0</asp:Label></div>
                    <div>Urgent</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number" style="color: #28a745;"><asp:Label ID="lblFulfilled" runat="server">0</asp:Label></div>
                    <div>Fulfilled</div>
                </div>
            </div>

            <div class="mb-3">
                <div class="row">
                    <div class="col-md-3">
                        <label>Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                            <asp:ListItem Value="">All</asp:ListItem>
                            <asp:ListItem Value="Pending" Selected="True">Pending</asp:ListItem>
                            <asp:ListItem Value="Approved">Approved</asp:ListItem>
                            <asp:ListItem Value="Fulfilled">Fulfilled</asp:ListItem>
                            <asp:ListItem Value="Rejected">Rejected</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-2">
                        <label>Priority</label>
                        <asp:DropDownList ID="ddlPriority" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPriority_SelectedIndexChanged">
                            <asp:ListItem Value="">All</asp:ListItem>
                            <asp:ListItem Value="Urgent">Urgent</asp:ListItem>
                            <asp:ListItem Value="High">High</asp:ListItem>
                            <asp:ListItem Value="Normal">Normal</asp:ListItem>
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
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Patient name" />
                    </div>
                    <div class="col-md-2">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary form-control" OnClick="btnSearch_Click" />
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <asp:GridView ID="gvRequests" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="False" 
                OnRowCommand="gvRequests_RowCommand" DataKeyNames="RequestID">
                <Columns>
                    <asp:BoundField DataField="RequestID" HeaderText="ID" />
                    <asp:BoundField DataField="RequestDate" HeaderText="Request Date" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                    <asp:BoundField DataField="PatientName" HeaderText="Patient" />
                    <asp:TemplateField HeaderText="Blood Group">
                        <ItemTemplate>
                            <span style="color: #dc3545; font-weight: bold; font-size: 1.1em;"><%# Eval("BloodGroup") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="UnitsRequired" HeaderText="Units" />
                    <asp:TemplateField HeaderText="Priority">
                        <ItemTemplate>
                            <span class='<%# "badge bg-" + GetPriorityColor(Eval("Priority").ToString()) %>'>
                                <%# Eval("Priority") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Reason" HeaderText="Reason" />
                    <asp:BoundField DataField="RequiredBy" HeaderText="Required By" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# "badge bg-" + GetStatusColor(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="RequestedBy" HeaderText="Requested By" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnView" runat="server" CommandName="ViewDetails" CommandArgument='<%# Eval("RequestID") %>' 
                                CssClass="btn btn-sm btn-info" Text="Details" />
                            <asp:LinkButton ID="btnFulfill" runat="server" CommandName="Fulfill" CommandArgument='<%# Eval("RequestID") %>' 
                                CssClass="btn btn-sm btn-success" Text="Fulfill" Visible='<%# Eval("Status").ToString() == "Approved" %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="alert alert-info">No blood requests found.</div>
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
