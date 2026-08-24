<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageRequests.aspx.cs" Inherits="bloodbankmanagementsystem.Admin.ManageRequests" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Blood Requests - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1200px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .filter-section { background: #f8f9fa; padding: 15px; border-radius: 8px; margin-bottom: 20px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Manage Blood Requests</h2>
                <p>Approve or reject blood transfusion requests</p>
            </div>

            <div class="mb-3">
                <asp:Button ID="btnBack" runat="server" Text="Back to Dashboard" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
            </div>

            <div class="filter-section">
                <div class="row">
                    <div class="col-md-3">
                        <label>Status Filter</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                            <asp:ListItem Value="Pending">Pending</asp:ListItem>
                            <asp:ListItem Value="Approved">Approved</asp:ListItem>
                            <asp:ListItem Value="Rejected">Rejected</asp:ListItem>
                            <asp:ListItem Value="">All Requests</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label>Priority Filter</label>
                        <asp:DropDownList ID="ddlPriority" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPriority_SelectedIndexChanged">
                            <asp:ListItem Value="">All Priorities</asp:ListItem>
                            <asp:ListItem Value="Urgent">Urgent</asp:ListItem>
                            <asp:ListItem Value="High">High</asp:ListItem>
                            <asp:ListItem Value="Normal">Normal</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <asp:GridView ID="gvRequests" runat="server" CssClass="table table-striped table-hover" AutoGenerateColumns="False" OnRowCommand="gvRequests_RowCommand">
                <Columns>
                    <asp:BoundField DataField="RequestID" HeaderText="Request #" />
                    <asp:BoundField DataField="RequestDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:BoundField DataField="PatientName" HeaderText="Patient" />
                    <asp:BoundField DataField="BloodGroup" HeaderText="Blood" />
                    <asp:BoundField DataField="UnitsRequired" HeaderText="Units" />
                    <asp:BoundField DataField="AvailableUnits" HeaderText="Available" />
                    <asp:BoundField DataField="Priority" HeaderText="Priority" />
                    <asp:BoundField DataField="RequiredBy" HeaderText="Required By" DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:BoundField DataField="DoctorName" HeaderText="Doctor" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='badge bg-<%# GetStatusColor(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnView" runat="server" CommandName="ViewDetails" CommandArgument='<%# Eval("RequestID") %>' CssClass="btn btn-sm btn-info" Text="View" />
                            <asp:LinkButton ID="btnApprove" runat="server" CommandName="ApproveRequest" CommandArgument='<%# Eval("RequestID") %>' CssClass="btn btn-sm btn-success" Text="Approve" Visible='<%# Eval("Status").ToString() == "Pending" %>' OnClientClick="return confirm('Approve this request?');" />
                            <asp:LinkButton ID="btnReject" runat="server" CommandName="RejectRequest" CommandArgument='<%# Eval("RequestID") %>' CssClass="btn btn-sm btn-danger" Text="Reject" Visible='<%# Eval("Status").ToString() == "Pending" %>' OnClientClick="return confirm('Reject this request?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="alert alert-info">No blood requests found</div>
                </EmptyDataTemplate>
            </asp:GridView>

            <asp:Panel ID="pnlDetails" runat="server" Visible="false" CssClass="mt-4 p-3" style="border: 2px solid #e74c3c; border-radius: 8px;">
                <h4>Request Details</h4>
                <div class="row">
                    <div class="col-md-6">
                        <p><strong>Request ID:</strong> <asp:Label ID="lblRequestID" runat="server" /></p>
                        <p><strong>Patient:</strong> <asp:Label ID="lblPatient" runat="server" /></p>
                        <p><strong>Blood Group:</strong> <asp:Label ID="lblBloodGroup" runat="server" /></p>
                        <p><strong>Units Required:</strong> <asp:Label ID="lblUnits" runat="server" /></p>
                        <p><strong>Available Units:</strong> <asp:Label ID="lblAvailable" runat="server" /></p>
                    </div>
                    <div class="col-md-6">
                        <p><strong>Priority:</strong> <asp:Label ID="lblPriority" runat="server" /></p>
                        <p><strong>Status:</strong> <asp:Label ID="lblStatus" runat="server" /></p>
                        <p><strong>Required By:</strong> <asp:Label ID="lblRequiredBy" runat="server" /></p>
                        <p><strong>Requested By:</strong> <asp:Label ID="lblDoctor" runat="server" /></p>
                        <p><strong>Request Date:</strong> <asp:Label ID="lblRequestDate" runat="server" /></p>
                    </div>
                </div>
                <p><strong>Reason:</strong> <asp:Label ID="lblReason" runat="server" /></p>
            </asp:Panel>
        </div>
    </form>
</body>
</html>
