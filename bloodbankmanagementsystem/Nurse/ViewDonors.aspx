<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewDonors.aspx.cs" Inherits="bloodbankmanagementsystem.Nurse.ViewDonors" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Donors - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1400px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #28a745 0%, #20c997 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .stats { display: flex; gap: 20px; margin-bottom: 30px; }
        .stat-card { flex: 1; background: #f8f9fa; padding: 20px; border-radius: 8px; text-align: center; }
        .stat-number { font-size: 2em; font-weight: bold; color: #28a745; }
        .eligible { background: #d4edda; }
        .not-eligible { background: #f8d7da; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>View Donors</h2>
                <p>Search and view donor information for blood collection</p>
            </div>

            <div class="stats">
                <div class="stat-card">
                    <div class="stat-number"><asp:Label ID="lblTotalDonors" runat="server">0</asp:Label></div>
                    <div>Total Donors</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number" style="color: #28a745;"><asp:Label ID="lblEligible" runat="server">0</asp:Label></div>
                    <div>Eligible</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number" style="color: #ffc107;"><asp:Label ID="lblNotEligible" runat="server">0</asp:Label></div>
                    <div>Not Eligible</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number"><asp:Label ID="lblDonatedToday" runat="server">0</asp:Label></div>
                    <div>Donated Today</div>
                </div>
            </div>

            <div class="mb-3">
                <div class="row">
                    <div class="col-md-3">
                        <label>Search</label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Name or barcode" />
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
                    <div class="col-md-2">
                        <label>Eligibility</label>
                        <asp:DropDownList ID="ddlEligibility" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlEligibility_SelectedIndexChanged">
                            <asp:ListItem Value="">All</asp:ListItem>
                            <asp:ListItem Value="1">Eligible</asp:ListItem>
                            <asp:ListItem Value="0">Not Eligible</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-2">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary form-control" OnClick="btnSearch_Click" />
                    </div>
                    <div class="col-md-3">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnScanBarcode" runat="server" Text="Scan Barcode" CssClass="btn btn-success form-control" OnClick="btnScanBarcode_Click" />
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <asp:GridView ID="gvDonors" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="False" 
                OnRowCommand="gvDonors_RowCommand" DataKeyNames="DonorID">
                <Columns>
                    <asp:BoundField DataField="DonorID" HeaderText="ID" />
                    <asp:BoundField DataField="DonorCode" HeaderText="Barcode" />
                    <asp:BoundField DataField="FullName" HeaderText="Donor Name" />
                    <asp:TemplateField HeaderText="Blood Group">
                        <ItemTemplate>
                            <span style="color: #dc3545; font-weight: bold; font-size: 1.1em;"><%# Eval("BloodGroup") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Phone" HeaderText="Phone" />
                    <asp:BoundField DataField="LastDonationDate" HeaderText="Last Donation" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="TotalDonations" HeaderText="Total Donations" />
                    <asp:TemplateField HeaderText="Eligibility">
                        <ItemTemplate>
                            <span class='<%# Convert.ToBoolean(Eval("IsEligible")) ? "badge bg-success" : "badge bg-warning" %>'>
                                <%# Convert.ToBoolean(Eval("IsEligible")) ? "Eligible" : "Not Eligible" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnCollect" runat="server" CommandName="CollectBlood" CommandArgument='<%# Eval("DonorID") %>' 
                                CssClass='<%# Convert.ToBoolean(Eval("IsEligible")) ? "btn btn-sm btn-success" : "btn btn-sm btn-secondary disabled" %>' 
                                Text="Collect Blood" Enabled='<%# Convert.ToBoolean(Eval("IsEligible")) %>' />
                            <asp:LinkButton ID="btnView" runat="server" CommandName="ViewDetails" CommandArgument='<%# Eval("DonorID") %>' 
                                CssClass="btn btn-sm btn-info" Text="Details" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="alert alert-info">No donors found.</div>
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
