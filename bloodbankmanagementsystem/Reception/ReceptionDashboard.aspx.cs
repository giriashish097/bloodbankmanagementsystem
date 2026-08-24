using System;
using System.Data;

namespace bloodbankmanagementsystem.Reception
{
    public partial class ReceptionDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Receptionist"))
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadDashboardData();
            }
        }

        private void LoadDashboardData()
        {
            UserInfo currentUser = UserManager.GetCurrentUser();
            lblUserName.Text = currentUser.FullName;

            string query = "SELECT COUNT(*) FROM Donors WHERE IsActive = 1";
            lblTotalDonors.Text = DBHelper.ExecuteScalar(query)?.ToString() ?? "0";

            query = "SELECT COUNT(*) FROM Donors WHERE DATE(RegisteredDate) = CURDATE()";
            lblNewDonorsToday.Text = DBHelper.ExecuteScalar(query)?.ToString() ?? "0";

            query = "SELECT SUM(UnitsAvailable) FROM BloodInventory";
            lblTotalUnits.Text = DBHelper.ExecuteScalar(query)?.ToString() ?? "0";

            query = @"SELECT bg.BloodGroup, bi.UnitsAvailable
                     FROM BloodInventory bi
                     INNER JOIN BloodGroups bg ON bi.BloodGroupID = bg.BloodGroupID
                     ORDER BY bg.BloodGroup";
            DataTable dt = DBHelper.ExecuteQuery(query);
            gvBloodInventory.DataSource = dt;
            gvBloodInventory.DataBind();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            UserManager.LogoutUser();
            Response.Redirect("~/Login.aspx");
        }

        protected void btnRegisterPatient_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/RegisterPatient.aspx");
        }

        protected void btnRegisterDonor_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/RegisterDonor.aspx");
        }

        protected void btnViewDonors_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ViewDonors.aspx");
        }

        protected void btnScheduleDonation_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ScheduleDonation.aspx");
        }

        protected void btnViewSchedule_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ViewSchedule.aspx");
        }
    }
}
