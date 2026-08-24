using System;

namespace bloodbankmanagementsystem
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn())
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadUserInfo();
            }
        }

        private void LoadUserInfo()
        {
            UserInfo user = UserManager.GetCurrentUser();
            if (user != null)
            {
                lblFullName.Text = user.FullName;
                lblRole.Text = user.RoleName;
                lblEmail.Text = user.Email;
            }
        }

        protected void btnGoToDashboard_Click(object sender, EventArgs e)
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

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            UserManager.LogoutUser();
            Response.Redirect("~/Login.aspx");
        }
    }
}
