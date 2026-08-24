<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="bloodbankmanagementsystem.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login - Blood Bank Management System</title>
    <link href="~/Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .login-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.3);
            overflow: hidden;
            max-width: 900px;
            width: 100%;
        }
        .login-left {
            background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
            padding: 50px;
            color: white;
            text-align: center;
        }
        .login-left i {
            font-size: 80px;
            margin-bottom: 20px;
        }
        .login-right {
            padding: 50px;
        }
        .login-title {
            color: #333;
            font-weight: 600;
            margin-bottom: 30px;
            text-align: center;
        }
        .blood-icon {
            font-size: 60px;
            color: white;
            margin-bottom: 20px;
        }
        .form-control:focus {
            border-color: #e74c3c;
            box-shadow: 0 0 0 0.2rem rgba(231, 76, 60, 0.25);
        }
        .btn-login {
            background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
            border: none;
            color: white;
            padding: 12px;
            font-weight: 600;
            border-radius: 5px;
            width: 100%;
            transition: all 0.3s;
        }
        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(231, 76, 60, 0.3);
        }
        .alert {
            border-radius: 5px;
        }
        .info-card {
            background: rgba(255,255,255,0.2);
            padding: 20px;
            border-radius: 10px;
            margin-top: 30px;
            text-align: left;
        }
        .info-card h5 {
            margin-bottom: 15px;
            font-weight: 600;
        }
        .info-card ul {
            list-style: none;
            padding-left: 0;
        }
        .info-card li {
            padding: 5px 0;
            font-size: 14px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            font-weight: 500;
            color: #555;
            margin-bottom: 8px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="row g-0">
                <div class="col-md-5 login-left">
                    <div class="blood-icon">🩸</div>
                    <h2>Blood Bank Management</h2>
                    <p>Save Lives, Donate Blood</p>
                    
                    <div class="info-card">
                        <h5>Test Credentials</h5>
                        <ul>
                            <li><strong>Admin:</strong> admin / Pass@123</li>
                            <li><strong>Doctor:</strong> doctor1 / Pass@123</li>
                            <li><strong>Nurse:</strong> nurse1 / Pass@123</li>
                            <li><strong>Lab Tech:</strong> labtech1 / Pass@123</li>
                            <li><strong>Reception:</strong> reception1 / Pass@123</li>
                        </ul>
                    </div>
                </div>
                
                <div class="col-md-7 login-right">
                    <h3 class="login-title">Welcome Back!</h3>
                    
                    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert mb-3"></asp:Panel>
                    
                    <div class="form-group">
                        <label for="txtUsername">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username" />
                        <asp:RequiredFieldValidator ID="rfvUsername" runat="server" 
                            ControlToValidate="txtUsername" 
                            ErrorMessage="Username is required" 
                            ForeColor="Red" 
                            Display="Dynamic" />
                    </div>
                    
                    <div class="form-group">
                        <label for="txtPassword">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter your password" />
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                            ControlToValidate="txtPassword" 
                            ErrorMessage="Password is required" 
                            ForeColor="Red" 
                            Display="Dynamic" />
                    </div>
                    
                    <div class="form-group">
                        <div class="form-check">
                            <asp:CheckBox ID="chkRememberMe" runat="server" CssClass="form-check-input" />
                            <label class="form-check-label" for="chkRememberMe">
                                Remember Me
                            </label>
                        </div>
                    </div>
                    
                    <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-login" OnClick="btnLogin_Click" />
                    
                    <div class="text-center mt-3">
                        <small class="text-muted">Blood Bank Management System v1.0</small>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
