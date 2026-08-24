<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewDonors.aspx.cs" Inherits="bloodbankmanagementsystem.Reception.ViewDonors" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Donors - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1400px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #dc3545 0%, #c82333 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .btn-scan { background: #28a745; color: white; }
        .btn-scan:hover { background: #218838; color: white; }
        .search-box { margin-bottom: 20px; }
        .donor-grid { margin-top: 20px; }
        .blood-type { font-weight: bold; color: #dc3545; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2><i class="bi bi-people"></i> View Donors</h2>
                <p>Search and view all registered blood donors</p>
            </div>

            <div class="row mb-3">
                <div class="col-md-3">
                    <asp:Button ID="btnBack" runat="server" Text="← Back to Dashboard" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
                </div>
                <div class="col-md-3">
                    <asp:Button ID="btnScanBarcode" runat="server" Text="🔍 Scan Barcode" CssClass="btn btn-scan" OnClick="btnScanBarcode_Click" />
                </div>
            </div>

            <div class="search-box">
                <div class="row">
                    <div class="col-md-3">
                        <asp:TextBox ID="txtSearchBarcode" runat="server" CssClass="form-control" placeholder="Barcode" />
                    </div>
                    <div class="col-md-3">
                        <asp:TextBox ID="txtSearchName" runat="server" CssClass="form-control" placeholder="Name" />
                    </div>
                    <div class="col-md-2">
                        <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="form-control">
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
                    <div class="col-md-2">
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
                        <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn btn-secondary" OnClick="btnReset_Click" />
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-info" Visible="false" />

            <div class="donor-grid">
                <asp:GridView ID="gvDonors" runat="server" CssClass="table table-striped table-hover" AutoGenerateColumns="False" 
                    OnRowCommand="gvDonors_RowCommand" DataKeyNames="DonorID">
                    <Columns>
                        <asp:BoundField DataField="DonorID" HeaderText="ID" />
                        <asp:BoundField DataField="Barcode" HeaderText="Barcode" />
                        <asp:BoundField DataField="FirstName" HeaderText="First Name" />
                        <asp:BoundField DataField="LastName" HeaderText="Last Name" />
                        <asp:TemplateField HeaderText="Blood Group">
                            <ItemTemplate>
                                <span class="blood-type"><%# Eval("BloodGroup") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="Phone" HeaderText="Phone" />
                        <asp:BoundField DataField="Email" HeaderText="Email" />
                        <asp:BoundField DataField="LastDonationDate" HeaderText="Last Donation" DataFormatString="{0:yyyy-MM-dd}" />
                        <asp:BoundField DataField="TotalDonations" HeaderText="Donations" />
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='<%# Eval("IsEligible").ToString() == "True" ? "badge bg-success" : "badge bg-warning" %>'>
                                    <%# Eval("IsEligible").ToString() == "True" ? "Eligible" : "Not Eligible" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnView" runat="server" CommandName="ViewDonor" CommandArgument='<%# Eval("DonorID") %>' 
                                    CssClass="btn btn-sm btn-info" Text="View" />
                                <asp:LinkButton ID="btnBarcode" runat="server" CommandName="ViewBarcode" CommandArgument='<%# Eval("Barcode") %>' 
                                    CssClass="btn btn-sm btn-secondary" Text="Barcode" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="alert alert-warning">No donors found.</div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>

            <div class="mt-3">
                <strong>Total Donors: <asp:Label ID="lblTotalCount" runat="server" Text="0" /></strong>
            </div>
        </div>
    </form>
</body>
</html>
