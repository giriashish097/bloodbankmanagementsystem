<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegisterPatient.aspx.cs" Inherits="bloodbankmanagementsystem.Reception.RegisterPatient" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register Patient - Blood Bank Management</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f4f6f9; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .navbar { background: linear-gradient(135deg, #f39c12 0%, #e67e22 100%); box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .navbar-brand, .nav-link { color: white !important; }
        .content-wrapper { max-width: 1200px; margin: 30px auto; padding: 30px; background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .form-section { margin-bottom: 30px; padding: 20px; border-left: 4px solid #f39c12; background: #f8f9fa; border-radius: 5px; }
        .form-section h4 { color: #f39c12; margin-bottom: 20px; }
        .qr-preview { text-align: center; padding: 20px; background: white; border: 2px dashed #ddd; border-radius: 10px; margin-top: 20px; }
        .qr-preview img { max-width: 250px; border: 1px solid #ddd; padding: 10px; background: white; }
        .btn-register { background: linear-gradient(135deg, #f39c12 0%, #e67e22 100%); color: white; padding: 12px 40px; font-weight: 600; border: none; }
        .btn-register:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(243, 156, 18, 0.3); }
        .required { color: red; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark">
            <div class="container-fluid">
                <a class="navbar-brand" href="ReceptionDashboard.aspx">📋 Reception - Patient Registration</a>
                <div class="navbar-nav ms-auto">
                    <asp:LinkButton ID="btnBack" runat="server" CssClass="nav-link" OnClick="btnBack_Click">← Back to Dashboard</asp:LinkButton>
                </div>
            </div>
        </nav>

        <div class="content-wrapper">
            <h2 class="mb-4">🏥 Register New Patient</h2>
            
            <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert mb-3"></asp:Panel>

            <!-- Personal Information -->
            <div class="form-section">
                <h4>📝 Personal Information</h4>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label>Full Name <span class="required">*</span></label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Enter full name" />
                        <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" 
                            ErrorMessage="Full name is required" ForeColor="Red" Display="Dynamic" />
                    </div>
                    <div class="col-md-3 mb-3">
                        <label>Date of Birth <span class="required">*</span></label>
                        <asp:TextBox ID="txtDOB" runat="server" TextMode="Date" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvDOB" runat="server" ControlToValidate="txtDOB" 
                            ErrorMessage="DOB is required" ForeColor="Red" Display="Dynamic" />
                    </div>
                    <div class="col-md-3 mb-3">
                        <label>Gender <span class="required">*</span></label>
                        <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select Gender</asp:ListItem>
                            <asp:ListItem Value="Male">Male</asp:ListItem>
                            <asp:ListItem Value="Female">Female</asp:ListItem>
                            <asp:ListItem Value="Other">Other</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvGender" runat="server" ControlToValidate="ddlGender" 
                            InitialValue="" ErrorMessage="Gender is required" ForeColor="Red" Display="Dynamic" />
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label>Blood Group <span class="required">*</span></label>
                        <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="form-control" 
                            DataTextField="BloodGroup" DataValueField="BloodGroupID" />
                        <asp:RequiredFieldValidator ID="rfvBloodGroup" runat="server" ControlToValidate="ddlBloodGroup" 
                            InitialValue="" ErrorMessage="Blood group is required" ForeColor="Red" Display="Dynamic" />
                    </div>
                    <div class="col-md-6 mb-3">
                        <label>Phone Number <span class="required">*</span></label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Enter phone number" />
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" 
                            ErrorMessage="Phone is required" ForeColor="Red" Display="Dynamic" />
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label>Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" placeholder="Enter email" />
                    </div>
                </div>
            </div>

            <!-- Address Information -->
            <div class="form-section">
                <h4>🏠 Address Information</h4>
                <div class="row">
                    <div class="col-md-12 mb-3">
                        <label>Address</label>
                        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Enter address" />
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-4 mb-3">
                        <label>City</label>
                        <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" placeholder="Enter city" />
                    </div>
                    <div class="col-md-4 mb-3">
                        <label>State</label>
                        <asp:TextBox ID="txtState" runat="server" CssClass="form-control" placeholder="Enter state" />
                    </div>
                    <div class="col-md-4 mb-3">
                        <label>Zip Code</label>
                        <asp:TextBox ID="txtZipCode" runat="server" CssClass="form-control" placeholder="Enter zip code" />
                    </div>
                </div>
            </div>

            <!-- Emergency Contact -->
            <div class="form-section">
                <h4>🚨 Emergency Contact</h4>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label>Emergency Contact Name</label>
                        <asp:TextBox ID="txtEmergencyContact" runat="server" CssClass="form-control" placeholder="Enter emergency contact name" />
                    </div>
                    <div class="col-md-6 mb-3">
                        <label>Emergency Phone</label>
                        <asp:TextBox ID="txtEmergencyPhone" runat="server" CssClass="form-control" placeholder="Enter emergency phone" />
                    </div>
                </div>
            </div>

            <!-- Medical Information -->
            <div class="form-section">
                <h4>⚕️ Medical Information</h4>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label>Medical History</label>
                        <asp:TextBox ID="txtMedicalHistory" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Enter medical history" />
                    </div>
                    <div class="col-md-6 mb-3">
                        <label>Allergies</label>
                        <asp:TextBox ID="txtAllergies" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Enter allergies" />
                    </div>
                </div>
            </div>

            <!-- Buttons -->
            <div class="text-center mt-4">
                <asp:Button ID="btnRegister" runat="server" Text="Register Patient & Generate QR Code" CssClass="btn btn-register btn-lg" OnClick="btnRegister_Click" />
                <asp:Button ID="btnReset" runat="server" Text="Reset Form" CssClass="btn btn-secondary btn-lg ms-2" OnClick="btnReset_Click" CausesValidation="false" />
            </div>

            <!-- QR Code Preview -->
            <asp:Panel ID="pnlQRPreview" runat="server" Visible="false" CssClass="qr-preview">
                <h4>✅ Patient Registered Successfully!</h4>
                <p><strong>Patient Code:</strong> <asp:Label ID="lblPatientCode" runat="server" CssClass="text-primary fs-5"></asp:Label></p>
                <p>QR Code Generated - Scan for Quick Access</p>
                <asp:Image ID="imgQRCode" runat="server" CssClass="img-fluid" />
                <div class="mt-3">
                    <asp:Button ID="btnPrintQR" runat="server" Text="🖨️ Print QR Code" CssClass="btn btn-primary" OnClientClick="window.print(); return false;" />
                    <asp:Button ID="btnRegisterAnother" runat="server" Text="Register Another Patient" CssClass="btn btn-success ms-2" OnClick="btnRegisterAnother_Click" CausesValidation="false" />
                </div>
            </asp:Panel>
        </div>
    </form>
</body>
</html>
