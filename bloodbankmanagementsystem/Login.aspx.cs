using System;
using System.Web.UI;

namespace bloodbankmanagementsystem
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is already logged in
                if (UserManager.IsUserLoggedIn())
                {
                    RedirectToDashboard();
                }

                // Clear any existing sessions
                Session.Clear();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                string username = txtUsername.Text.Trim();
                string password = txtPassword.Text.Trim();

                // Authenticate user
                UserInfo user = UserManager.AuthenticateUser(username, password);

                if (user != null)
                {
                    // Create user session
                    UserManager.CreateUserSession(user);

                    // Log the login
                    LogActivity(user.UserID, "User logged in successfully");

                    // Redirect to appropriate dashboard
                    RedirectToDashboard();
                }
                else
                {
                    ShowMessage("Invalid username or password. Please try again.", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Login error: " + ex.Message, "danger");
            }
        }

        private void RedirectToDashboard()
        {
            UserInfo user = UserManager.GetCurrentUser();
            if (user != null)
            {
                switch (user.RoleName.ToLower())
                {
                    case "admin":
                        Response.Redirect("~/Admin/AdminDashboard.aspx");
                        break;
                    case "doctor":
                        Response.Redirect("~/Doctor/DoctorDashboard.aspx");
                        break;
                    case "nurse":
                        Response.Redirect("~/Nurse/NurseDashboard.aspx");
                        break;
                    case "lab technician":
                        Response.Redirect("~/LabTech/LabTechDashboard.aspx");
                        break;
                    case "receptionist":
                        Response.Redirect("~/Reception/ReceptionDashboard.aspx");
                        break;
                    default:
                        Response.Redirect("~/Dashboard.aspx");
                        break;
                }
            }
        }

        private void LogActivity(int userID, string action)
        {
            try
            {
                string query = @"INSERT INTO AuditLog (UserID, Action, Description, IPAddress) 
                               VALUES (@UserID, @Action, @Description, @IPAddress)";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@UserID", userID),
                    new MySql.Data.MySqlClient.MySqlParameter("@Action", "Login"),
                    new MySql.Data.MySqlClient.MySqlParameter("@Description", action),
                    new MySql.Data.MySqlClient.MySqlParameter("@IPAddress", Request.UserHostAddress)
                };

                DBHelper.ExecuteNonQuery(query, parameters);
            }
            catch { }
        }

        private void ShowMessage(string message, string type)
        {
            pnlMessage.Visible = true;
            pnlMessage.CssClass = "alert alert-" + type;
            pnlMessage.Controls.Clear();
            pnlMessage.Controls.Add(new LiteralControl(message));
        }
    }
}
