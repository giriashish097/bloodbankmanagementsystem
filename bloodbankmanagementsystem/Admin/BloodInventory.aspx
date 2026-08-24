<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BloodInventory.aspx.cs" Inherits="bloodbankmanagementsystem.Admin.BloodInventory" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Blood Inventory - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1200px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .filter-section { background: #f8f9fa; padding: 15px; border-radius: 8px; margin-bottom: 20px; }
        .section { background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Blood Inventory Management</h2>
                <p>View and manage blood stock levels</p>
            </div>

            <div class="mb-3">
                <asp:Button ID="btnBack" runat="server" Text="Back to Dashboard" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
            </div>

            <div class="filter-section">
                <div class="row">
                    <div class="col-md-4">
                        <label>Filter by Blood Group</label>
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
                        <label>&nbsp;</label>
                        <asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn btn-primary form-control" OnClick="btnFilter_Click" />
                    </div>
                    <div class="col-md-2">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn btn-secondary form-control" OnClick="btnReset_Click" />
                    </div>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <div class="section">
                <h4>Inventory Summary</h4>
                <asp:GridView ID="gvInventory" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="False" OnRowCommand="gvInventory_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                        <asp:TemplateField HeaderText="Units Available">
                            <ItemTemplate>
                                <span class='<%# Convert.ToDecimal(Eval("UnitsAvailable")) < 5 ? "badge bg-danger" : Convert.ToDecimal(Eval("UnitsAvailable")) < 10 ? "badge bg-warning" : "badge bg-success" %>' style="font-size: 16px;">
                                    <%# Eval("UnitsAvailable") %> units
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="LastUpdated" HeaderText="Last Updated" DataFormatString="{0:dd-MMM-yyyy HH:mm}" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnViewDetails" runat="server" CommandName="ViewDetails" CommandArgument='<%# Eval("BloodGroupID") %>' CssClass="btn btn-sm btn-info" Text="View Units" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

            <asp:Panel ID="pnlUnits" runat="server" Visible="false" CssClass="section">
                <h4>Blood Units Details</h4>
                <asp:GridView ID="gvUnits" runat="server" CssClass="table table-striped table-hover" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="DonorCode" HeaderText="Donor Code" />
                        <asp:BoundField DataField="DonorName" HeaderText="Donor Name" />
                        <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                        <asp:BoundField DataField="UnitsCollected" HeaderText="Units" />
                        <asp:BoundField DataField="DonationDate" HeaderText="Donation Date" DataFormatString="{0:dd-MMM-yyyy}" />
                        <asp:BoundField DataField="StorageLocation" HeaderText="Location" />
                        <asp:BoundField DataField="Status" HeaderText="Status" />
                        <asp:TemplateField HeaderText="Days in Storage">
                            <ItemTemplate>
                                <%# GetStorageDays(Eval("DonationDate")) %>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="alert alert-info">No blood units found</div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </asp:Panel>
        </div>
    </form>
</body>
</html>
