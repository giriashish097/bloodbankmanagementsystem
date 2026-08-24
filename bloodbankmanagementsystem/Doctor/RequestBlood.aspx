<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RequestBlood.aspx.cs" Inherits="bloodbankmanagementsystem.Doctor.RequestBlood" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Request Blood - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 900px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #2ecc71 0%, #27ae60 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .form-section { background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Request Blood</h2>
                <p>Submit blood transfusion request for patient</p>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <div class="form-section">
                <h4>Patient Information</h4>
                <div class="row">
                    <div class="col-md-6">
                        <label>Search Patient</label>
                        <asp:TextBox ID="txtSearchPatient" runat="server" CssClass="form-control" placeholder="Enter patient name or MRN" />
                    </div>
                    <div class="col-md-3">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnSearchPatient" runat="server" Text="Search" CssClass="btn btn-primary form-control" OnClick="btnSearchPatient_Click" />
                    </div>
                    <div class="col-md-3">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnScanQR" runat="server" Text="Scan QR" CssClass="btn btn-success form-control" OnClick="btnScanQR_Click" />
                    </div>
                </div>

                <asp:Panel ID="pnlPatientList" runat="server" Visible="false" CssClass="mt-3">
                    <asp:GridView ID="gvPatients" runat="server" CssClass="table table-bordered" AutoGenerateColumns="False" OnRowCommand="gvPatients_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="PatientCode" HeaderText="MRN" />
                            <asp:BoundField DataField="FullName" HeaderText="Name" />
                            <asp:BoundField DataField="BloodGroup" HeaderText="Blood" />
                            <asp:TemplateField>
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnSelect" runat="server" CommandName="SelectPatient" CommandArgument='<%# Eval("PatientID") %>' CssClass="btn btn-sm btn-success" Text="Select" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </asp:Panel>

                <asp:Panel ID="pnlSelectedPatient" runat="server" Visible="false" CssClass="mt-3 alert alert-info">
                    <strong>Selected Patient:</strong> <asp:Label ID="lblPatientName" runat="server" /> | 
                    <strong>Blood Group:</strong> <asp:Label ID="lblPatientBlood" runat="server" />
                </asp:Panel>
            </div>

            <asp:Panel ID="pnlRequestForm" runat="server" Visible="false">
                <div class="form-section">
                    <h4>Blood Request Details</h4>
                    
                    <div class="row">
                        <div class="col-md-6">
                            <label>Blood Group Required *</label>
                            <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="form-control">
                                <asp:ListItem Value="">-- Select --</asp:ListItem>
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
                        <div class="col-md-6">
                            <label>Units Required *</label>
                            <asp:TextBox ID="txtUnits" runat="server" CssClass="form-control" TextMode="Number" step="0.5" />
                        </div>
                    </div>

                    <div class="row mt-3">
                        <div class="col-md-6">
                            <label>Priority *</label>
                            <asp:DropDownList ID="ddlPriority" runat="server" CssClass="form-control">
                                <asp:ListItem>Normal</asp:ListItem>
                                <asp:ListItem>High</asp:ListItem>
                                <asp:ListItem>Urgent</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-6">
                            <label>Required By Date *</label>
                            <asp:TextBox ID="txtRequiredDate" runat="server" CssClass="form-control" TextMode="Date" />
                        </div>
                    </div>

                    <div class="row mt-3">
                        <div class="col-md-12">
                            <label>Reason/Diagnosis *</label>
                            <asp:TextBox ID="txtReason" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter medical reason for blood transfusion" />
                        </div>
                    </div>
                </div>

                <div class="text-center">
                    <asp:Button ID="btnSubmitRequest" runat="server" Text="Submit Request" CssClass="btn btn-success btn-lg" OnClick="btnSubmitRequest_Click" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary btn-lg" OnClick="btnCancel_Click" />
                </div>
            </asp:Panel>
        </div>
    </form>
</body>
</html>
