<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="bloodbankmanagementsystem.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dashboard - Blood Bank Management System</title>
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
        .dashboard-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.3);
            padding: 50px;
            max-width: 600px;
            text-align: center;
        }
        .blood-icon {
            font-size: 80px;
            margin-bottom: 20px;
        }
        h2 {
            color: #333;
            margin-bottom: 10px;
        }
        .user-info {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin: 30px 0;
        }
        .btn-redirect {
            padding: 15px 40px;
            font-size: 18px;
            font-weight: 600;
            margin: 10px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="dashboard-container">
            <div class="blood-icon">🩸</div>
            <h2>Welcome to Blood Bank Management System</h2>
            <p class="text-muted">You are successfully logged in</p>
            
            <div class="user-info">
                <h4>User Information</h4>
                <p><strong>Name:</strong> <asp:Label ID="lblFullName" runat="server"></asp:Label></p>
                <p><strong>Role:</strong> <asp:Label ID="lblRole" runat="server"></asp:Label></p>
                <p><strong>Email:</strong> <asp:Label ID="lblEmail" runat="server"></asp:Label></p>
            </div>
            
            <asp:Button ID="btnGoToDashboard" runat="server" Text="Go to My Dashboard" CssClass="btn btn-primary btn-redirect" OnClick="btnGoToDashboard_Click" />
            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-danger btn-redirect" OnClick="btnLogout_Click" />
        </div>
    </form>
</body>
</html>
