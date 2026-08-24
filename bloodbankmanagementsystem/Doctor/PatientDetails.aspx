<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PatientDetails.aspx.cs" Inherits="bloodbankmanagementsystem.Doctor.PatientDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Patient Details - Blood Bank</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f8f9fa; padding: 20px; }
        .container { max-width: 1000px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .header { background: linear-gradient(135deg, #2ecc71 0%, #27ae60 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .info-section { background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 20px; }
        .info-label { font-weight: 600; color: #666; }
        .qr-section { text-align: center; padding: 20px; background: white; border: 2px dashed #2ecc71; border-radius: 8px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>Patient Details</h2>
                <p>Complete patient information and medical history</p>
            </div>

            <div class="mb-3">
                <asp:Button ID="btnBack" runat="server" Text="Back" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
                <asp:Button ID="btnRequestBlood" runat="server" Text="Request Blood" CssClass="btn btn-success" OnClick="btnRequestBlood_Click" />
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

            <asp:Panel ID="pnlPatientInfo" runat="server" Visible="false">
                <div class="row">
                    <div class="col-md-8">
                        <div class="info-section">
                            <h4>Personal Information</h4>
                            <div class="row">
                                <div class="col-md-6">
                                    <p><span class="info-label">MRN:</span> <asp:Label ID="lblPatientCode" runat="server" /></p>
                                    <p><span class="info-label">Full Name:</span> <asp:Label ID="lblFullName" runat="server" /></p>
                                    <p><span class="info-label">Date of Birth:</span> <asp:Label ID="lblDOB" runat="server" /></p>
                                    <p><span class="info-label">Age:</span> <asp:Label ID="lblAge" runat="server" /></p>
                                </div>
                                <div class="col-md-6">
                                    <p><span class="info-label">Gender:</span> <asp:Label ID="lblGender" runat="server" /></p>
                                    <p><span class="info-label">Blood Group:</span> <asp:Label ID="lblBloodGroup" runat="server" CssClass="badge bg-danger" style="font-size: 16px;" /></p>
                                    <p><span class="info-label">Phone:</span> <asp:Label ID="lblPhone" runat="server" /></p>
                                    <p><span class="info-label">Status:</span> <asp:Label ID="lblStatus" runat="server" /></p>
                                </div>
                            </div>
                            <p><span class="info-label">Email:</span> <asp:Label ID="lblEmail" runat="server" /></p>
                            <p><span class="info-label">Address:</span> <asp:Label ID="lblAddress" runat="server" /></p>
                        </div>

                        <div class="info-section">
                            <h4>Emergency Contact</h4>
                            <div class="row">
                                <div class="col-md-6">
                                    <p><span class="info-label">Contact Name:</span> <asp:Label ID="lblEmergencyContact" runat="server" /></p>
                                </div>
                                <div class="col-md-6">
                                    <p><span class="info-label">Contact Phone:</span> <asp:Label ID="lblEmergencyPhone" runat="server" /></p>
                                </div>
                            </div>
                        </div>

                        <div class="info-section">
                            <h4>Medical Information</h4>
                            <p><span class="info-label">Registration Date:</span> <asp:Label ID="lblRegDate" runat="server" /></p>
                            <asp:Panel ID="pnlMedicalHistory" runat="server" Visible="false">
                                <p><span class="info-label">Medical History:</span> <asp:Label ID="lblMedicalHistory" runat="server" /></p>
                            </asp:Panel>
                            <asp:Panel ID="pnlAllergies" runat="server" Visible="false">
                                <p><span class="info-label">Allergies:</span> <asp:Label ID="lblAllergies" runat="server" /></p>
                            </asp:Panel>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="qr-section">
                            <h5>Patient QR Code</h5>
                            <asp:Image ID="imgQRCode" runat="server" CssClass="img-fluid" />
                            <p class="mt-2"><asp:Label ID="lblQRText" runat="server" /></p>
                        </div>
                    </div>
                </div>

                <div class="info-section">
                    <h4>Blood Request History</h4>
                    <asp:GridView ID="gvRequestHistory" runat="server" CssClass="table table-striped table-hover" AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="RequestDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                            <asp:BoundField DataField="UnitsRequired" HeaderText="Units" />
                            <asp:BoundField DataField="Priority" HeaderText="Priority" />
                            <asp:BoundField DataField="DoctorName" HeaderText="Requested By" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='badge bg-<%# GetStatusColor(Eval("Status").ToString()) %>'>
                                        <%# Eval("Status") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="alert alert-info">No blood request history found</div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </asp:Panel>
        </div>
    </form>
</body>
</html>
