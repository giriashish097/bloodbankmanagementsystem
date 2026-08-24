<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UpdateInventory.aspx.cs" Inherits="bloodbankmanagementsystem.LabTech.UpdateInventory" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Update Inventory - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1000px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #17a2b8 0%, #138496 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .donation-info { background: #e7f3ff; padding: 15px; border-left: 4px solid #17a2b8; margin-bottom: 20px; }
        .form-section { background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
        .storage-info { background: #fff3cd; padding: 10px; border-radius: 5px; margin-bottom: 15px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Update Blood Inventory</h2>
                <p>Move tested blood to storage</p>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <div class="donation-info">
                <h5>Donation Information</h5>
                <div class="row">
                    <div class="col-md-6">
                        <strong>Donation ID:</strong> <asp:Label ID="lblDonationID" runat="server" /><br />
                        <strong>Donor:</strong> <asp:Label ID="lblDonorName" runat="server" /><br />
                        <strong>Blood Group:</strong> <span style="color: #dc3545; font-weight: bold; font-size: 1.3em;"><asp:Label ID="lblBloodGroup" runat="server" /></span>
                    </div>
                    <div class="col-md-6">
                        <strong>Donation Date:</strong> <asp:Label ID="lblDonationDate" runat="server" /><br />
                        <strong>Units Collected:</strong> <asp:Label ID="lblUnits" runat="server" /><br />
                        <strong>Test Status:</strong> <asp:Label ID="lblTestStatus" runat="server" CssClass="badge" />
                    </div>
                </div>
            </div>

            <div class="storage-info">
                <strong>Note:</strong> Blood can be stored for 35 days from donation date. Expiry will be auto-calculated.
            </div>

            <div class="form-section">
                <h4>Storage Details</h4>
                
                <div class="row">
                    <div class="col-md-6">
                        <label>Storage Location *</label>
                        <asp:DropDownList ID="ddlLocation" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">-- Select Location --</asp:ListItem>
                            <asp:ListItem>Refrigerator A1</asp:ListItem>
                            <asp:ListItem>Refrigerator A2</asp:ListItem>
                            <asp:ListItem>Refrigerator B1</asp:ListItem>
                            <asp:ListItem>Refrigerator B2</asp:ListItem>
                            <asp:ListItem>Freezer C1</asp:ListItem>
                            <asp:ListItem>Freezer C2</asp:ListItem>
                            <asp:ListItem>Cold Room D1</asp:ListItem>
                            <asp:ListItem>Cold Room D2</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-6">
                        <label>Shelf/Rack Number</label>
                        <asp:TextBox ID="txtShelf" runat="server" CssClass="form-control" placeholder="e.g., Shelf-3-A" />
                    </div>
                </div>

                <div class="row mt-3">
                    <div class="col-md-6">
                        <label>Storage Temperature (°C)</label>
                        <asp:TextBox ID="txtTemperature" runat="server" CssClass="form-control" TextMode="Number" step="0.1" Text="4" />
                        <small class="text-muted">Whole blood: 2-6°C, Plasma: -18°C or below</small>
                    </div>
                    <div class="col-md-6">
                        <label>Expiry Date (Auto-calculated)</label>
                        <asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-control" TextMode="Date" ReadOnly="true" />
                    </div>
                </div>

                <div class="row mt-3">
                    <div class="col-md-12">
                        <label>Barcode/Bag Number</label>
                        <asp:TextBox ID="txtBagNumber" runat="server" CssClass="form-control" placeholder="Scan or enter bag barcode" />
                    </div>
                </div>

                <div class="row mt-3">
                    <div class="col-md-12">
                        <label>Storage Notes</label>
                        <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Any special handling or storage instructions" />
                    </div>
                </div>
            </div>

            <div class="form-section">
                <h4>Component Separation (Optional)</h4>
                <div class="form-check">
                    <asp:CheckBox ID="chkSeparateComponents" runat="server" CssClass="form-check-input" AutoPostBack="true" OnCheckedChanged="chkSeparateComponents_CheckedChanged" />
                    <label class="form-check-label">Separate blood into components</label>
                </div>

                <asp:Panel ID="pnlComponents" runat="server" Visible="false" CssClass="mt-3">
                    <div class="row">
                        <div class="col-md-4">
                            <label>Red Blood Cells (Units)</label>
                            <asp:TextBox ID="txtRBC" runat="server" CssClass="form-control" TextMode="Number" step="0.1" Text="0" />
                        </div>
                        <div class="col-md-4">
                            <label>Plasma (Units)</label>
                            <asp:TextBox ID="txtPlasma" runat="server" CssClass="form-control" TextMode="Number" step="0.1" Text="0" />
                        </div>
                        <div class="col-md-4">
                            <label>Platelets (Units)</label>
                            <asp:TextBox ID="txtPlatelets" runat="server" CssClass="form-control" TextMode="Number" step="0.1" Text="0" />
                        </div>
                    </div>
                </asp:Panel>
            </div>

            <div class="text-center">
                <asp:Button ID="btnAddToInventory" runat="server" Text="Add to Inventory" CssClass="btn btn-success btn-lg" OnClick="btnAddToInventory_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary btn-lg" OnClick="btnCancel_Click" />
            </div>
        </div>
    </form>
</body>
</html>
