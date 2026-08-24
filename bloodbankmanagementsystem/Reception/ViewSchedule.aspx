<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewSchedule.aspx.cs" Inherits="bloodbankmanagementsystem.Reception.ViewSchedule" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Schedule - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1400px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #6c757d 0%, #495057 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .stats { display: flex; gap: 20px; margin-bottom: 30px; }
        .stat-card { flex: 1; background: #f8f9fa; padding: 20px; border-radius: 8px; text-align: center; }
        .stat-number { font-size: 2em; font-weight: bold; color: #dc3545; }
        .status-pending { background: #fff3cd; }
        .status-confirmed { background: #d1ecf1; }
        .status-completed { background: #d4edda; }
        .status-cancelled { background: #f8d7da; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>📅 Appointment Schedule</h2>
                <p>View and manage blood donation appointments</p>
            </div>

            <div class="stats">
                <div class="stat-card">
                    <div class="stat-number"><asp:Label ID="lblTodayCount" runat="server" Text="0" /></div>
                    <div>Today's Appointments</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number"><asp:Label ID="lblPendingCount" runat="server" Text="0" /></div>
                    <div>Pending</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number"><asp:Label ID="lblConfirmedCount" runat="server" Text="0" /></div>
                    <div>Confirmed</div>
                </div>
            </div>

            <div class="mb-3">
                <div class="row">
                    <div class="col-md-3">
                        <label>Filter by Date</label>
                        <asp:DropDownList ID="ddlDateFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDateFilter_SelectedIndexChanged">
                            <asp:ListItem Value="today">Today</asp:ListItem>
                            <asp:ListItem Value="tomorrow">Tomorrow</asp:ListItem>
                            <asp:ListItem Value="week" Selected="True">This Week</asp:ListItem>
                            <asp:ListItem Value="month">This Month</asp:ListItem>
                            <asp:ListItem Value="all">All</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label>Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                            <asp:ListItem Value="">All Status</asp:ListItem>
                            <asp:ListItem Value="Scheduled">Scheduled</asp:ListItem>
                            <asp:ListItem Value="Confirmed">Confirmed</asp:ListItem>
                            <asp:ListItem Value="Completed">Completed</asp:ListItem>
                            <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-4">
                        <label>Search Donor</label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Name or phone" />
                    </div>
                    <div class="col-md-2">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary form-control" OnClick="btnSearch_Click" />
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <asp:GridView ID="gvAppointments" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="False" 
                OnRowCommand="gvAppointments_RowCommand" DataKeyNames="AppointmentID">
                <Columns>
                    <asp:BoundField DataField="AppointmentID" HeaderText="ID" />
                    <asp:BoundField DataField="AppointmentDate" HeaderText="Date & Time" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                    <asp:BoundField DataField="DonorName" HeaderText="Donor Name" />
                    <asp:BoundField DataField="Phone" HeaderText="Phone" />
                    <asp:BoundField DataField="BloodGroup" HeaderText="Blood" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# "badge bg-" + GetStatusClass(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Notes" HeaderText="Notes" />
                    <asp:BoundField DataField="ScheduledBy" HeaderText="Scheduled By" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnConfirm" runat="server" CommandName="Confirm" CommandArgument='<%# Eval("AppointmentID") %>' 
                                CssClass="btn btn-sm btn-success" Text="Confirm" Visible='<%# Eval("Status").ToString() == "Scheduled" %>' />
                            <asp:LinkButton ID="btnCancel" runat="server" CommandName="CancelAppt" CommandArgument='<%# Eval("AppointmentID") %>' 
                                CssClass="btn btn-sm btn-danger" Text="Cancel" Visible='<%# Eval("Status").ToString() != "Cancelled" && Eval("Status").ToString() != "Completed" %>' />
                            <asp:LinkButton ID="btnComplete" runat="server" CommandName="Complete" CommandArgument='<%# Eval("AppointmentID") %>' 
                                CssClass="btn btn-sm btn-primary" Text="Complete" Visible='<%# Eval("Status").ToString() == "Confirmed" %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="alert alert-info">No appointments found.</div>
                </EmptyDataTemplate>
            </asp:GridView>

            <div class="mt-3">
                <asp:Button ID="btnScheduleNew" runat="server" Text="+ Schedule New" CssClass="btn btn-success" OnClick="btnScheduleNew_Click" />
                <asp:Button ID="btnBack" runat="server" Text="← Back to Dashboard" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
            </div>
        </div>
    </form>
</body>
</html>
