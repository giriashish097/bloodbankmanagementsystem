<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegisterDonor.aspx.cs" Inherits="bloodbankmanagementsystem.Reception.RegisterDonor" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register Donor - Blood Bank Management</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f4f6f9; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .navbar { background: linear-gradient(135deg, #f39c12 0%, #e67e22 100%); box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .navbar-brand, .nav-link { color: white !important; }
        .content-wrapper { max-width: 1200px; margin: 30px auto; padding: 30px; background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .form-section { margin-bottom: 30px; padding: 20px; border-left: 4px solid #e74c3c; background: #f8f9fa; border-radius: 5px; }
        .form-section h4 { color: #e74c3c; margin-bottom: 20px; }
        .barcode-preview { text-align: center; padding: 20px; background: white; border: 2px dashed #ddd; border-radius: 10px; margin-top: 20px; }
        .barcode-preview img { max-width: 400px; border: 1px solid #ddd; padding: 10px; background: white; }
        .btn-register { background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%); color: white; padding: 12px 40px; font-weight: 600; border: none; }
        .btn-register:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(231, 76, 60, 0.3); }
        .required { color: red; }
        .eligibility-info { background: #fff3cd; padding: 15px; border-radius: 5px; border-left: 4px solid #ffc107; margin-bottom: 20px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark">
            <div class="container-fluid">
                <a class="navbar-brand" href="ReceptionDashboard.aspx">📋 Reception - Donor Registration</a>
                <div class="navbar-nav ms-auto">
                    <asp:LinkButton ID="btnBack" runat="server" CssClass="nav-link" OnClick="btnBack_Click">← Back to Dashboard</asp:LinkButton>
                </div>
            </div>
        </nav>

        <div class="content-wrapper">
            <h2 class="mb-4">🩸 Register New Blood Donor</h2>
            
            <div class="eligibility-info">
                <h5>⚕️ Donor Eligibility Criteria</h5>
                <ul class="mb-0">
                    <li>Age: 18-65 years</li>
                    <li>Weight: Minimum 50 kg</li>
                    <li>Hemoglobin: Minimum 12.5 g/dL</li>
                    <li>Must wait 90 days (3 months) between donations</li>
                    <li>Good health with no infections</li>
                </ul>
            </div>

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

            <!-- ID Proof -->
            <div class="form-section">
                <h4>🪪 Identification</h4>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label>ID Proof Type</label>
                        <asp:DropDownList ID="ddlIDProofType" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select ID Type</asp:ListItem>
                            <asp:ListItem Value="Aadhaar Card">Aadhaar Card</asp:ListItem>
                            <asp:ListItem Value="PAN Card">PAN Card</asp:ListItem>
                            <asp:ListItem Value="Driving License">Driving License</asp:ListItem>
                            <asp:ListItem Value="Voter ID">Voter ID</asp:ListItem>
                            <asp:ListItem Value="Passport">Passport</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label>ID Proof Number</label>
                        <asp:TextBox ID="txtIDProofNumber" runat="server" CssClass="form-control" placeholder="Enter ID number" />
                    </div>
                </div>
            </div>

            <!-- Medical Information -->
            <div class="form-section">
                <h4>⚕️ Medical Information</h4>
                <div class="row">
                    <div class="col-md-12 mb-3">
                        <label>Medical Conditions / Allergies</label>
                        <asp:TextBox ID="txtMedicalConditions" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" 
                            placeholder="Enter any medical conditions, allergies, or medications (if any)" />
                        <small class="text-muted">Please mention if donor has any chronic diseases, recent surgeries, or takes regular medication</small>
                    </div>
                </div>
            </div>

            <!-- Buttons -->
            <div class="text-center mt-4">
                <asp:Button ID="btnRegister" runat="server" Text="Register Donor & Generate Barcode" CssClass="btn btn-register btn-lg" OnClick="btnRegister_Click" />
                <asp:Button ID="btnReset" runat="server" Text="Reset Form" CssClass="btn btn-secondary btn-lg ms-2" OnClick="btnReset_Click" CausesValidation="false" />
            </div>

            <!-- Barcode Preview -->
            <asp:Panel ID="pnlBarcodePreview" runat="server" Visible="false" CssClass="barcode-preview">
                <h4>✅ Donor Registered Successfully!</h4>
                <p><strong>Donor Code:</strong> <asp:Label ID="lblDonorCode" runat="server" CssClass="text-primary fs-5"></asp:Label></p>
                <p>Barcode Generated - Scan for Quick Access</p>
                <asp:Image ID="imgBarcode" runat="server" CssClass="img-fluid" />
                <div class="mt-3">
                    <asp:Button ID="btnPrintCard" runat="server" Text="🖨️ Print Donor Card" CssClass="btn btn-primary" OnClientClick="window.print(); return false;" />
                    <asp:Button ID="btnRegisterAnother" runat="server" Text="Register Another Donor" CssClass="btn btn-success ms-2" OnClick="btnRegisterAnother_Click" CausesValidation="false" />
                    <asp:Button ID="btnScheduleAppointment" runat="server" Text="📅 Schedule Donation" CssClass="btn btn-info ms-2" OnClick="btnScheduleAppointment_Click" CausesValidation="false" />
                </div>
            </asp:Panel>
        </div>
    </form>
</body>
</html>
