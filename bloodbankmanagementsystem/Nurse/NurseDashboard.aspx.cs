using System;
using System.Data;

namespace bloodbankmanagementsystem.Nurse
{
    public partial class NurseDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Nurse"))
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

            query = "SELECT COUNT(*) FROM BloodDonations";
            lblTotalDonations.Text = DBHelper.ExecuteScalar(query)?.ToString() ?? "0";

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

        protected void btnViewDonors_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Nurse/ViewDonors.aspx");
        }

        protected void btnViewDonations_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Nurse/ViewDonations.aspx");
        }

        protected void btnViewRequests_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Nurse/ViewRequests.aspx");
        }
    }
}
