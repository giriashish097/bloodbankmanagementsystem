<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="IssueBlood.aspx.cs" Inherits="bloodbankmanagementsystem.Admin.IssueBlood" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Issue Blood - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1200px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Issue Blood</h2>
                <p>Issue blood for approved requests</p>
            </div>

            <div class="mb-3">
                <asp:Button ID="btnBack" runat="server" Text="Back to Dashboard" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <div class="alert alert-info">
                <strong>Instructions:</strong>
                <ul class="mb-0">
                    <li>Only approved requests are shown below</li>
                    <li>System will automatically deduct units from inventory</li>
                    <li>FIFO (First In First Out) - oldest blood units will be issued first</li>
                    <li>Request status will change to "Fulfilled" after issuing</li>
                </ul>
            </div>

            <h5>Approved Requests Ready for Blood Issue</h5>
            <asp:GridView ID="gvApprovedRequests" runat="server" CssClass="table table-striped table-hover" AutoGenerateColumns="False" OnRowCommand="gvApprovedRequests_RowCommand">
                <Columns>
                    <asp:BoundField DataField="RequestID" HeaderText="Request #" />
                    <asp:BoundField DataField="RequestDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:BoundField DataField="PatientName" HeaderText="Patient" />
                    <asp:BoundField DataField="PatientCode" HeaderText="MRN" />
                    <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                    <asp:BoundField DataField="UnitsRequired" HeaderText="Units Required" />
                    <asp:TemplateField HeaderText="Available">
                        <ItemTemplate>
                            <span class='<%# Convert.ToDecimal(Eval("UnitsAvailable")) >= Convert.ToDecimal(Eval("UnitsRequired")) ? "badge bg-success" : "badge bg-danger" %>'>
                                <%# Eval("UnitsAvailable") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Priority" HeaderText="Priority" />
                    <asp:BoundField DataField="RequiredBy" HeaderText="Required By" DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:BoundField DataField="DoctorName" HeaderText="Doctor" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnIssue" runat="server" CommandName="IssueBlood" CommandArgument='<%# Eval("RequestID") %>' 
                                CssClass='<%# Convert.ToDecimal(Eval("UnitsAvailable")) >= Convert.ToDecimal(Eval("UnitsRequired")) ? "btn btn-sm btn-success" : "btn btn-sm btn-secondary disabled" %>' 
                                Text="Issue Blood" 
                                Enabled='<%# Convert.ToDecimal(Eval("UnitsAvailable")) >= Convert.ToDecimal(Eval("UnitsRequired")) %>'
                                OnClientClick="return confirm('Confirm issuing blood for this request?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="alert alert-info">No approved requests pending blood issue</div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
