using System;
using System.Data;

namespace bloodbankmanagementsystem.LabTech
{
    public partial class LabTechDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Lab Technician"))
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

            string query = "SELECT COUNT(*) FROM BloodDonations WHERE Status = 'Collected'";
            lblTotalCollected.Text = DBHelper.ExecuteScalar(query)?.ToString() ?? "0";

            query = "SELECT COUNT(*) FROM BloodDonations WHERE Status = 'Tested'";
            lblTotalTested.Text = DBHelper.ExecuteScalar(query)?.ToString() ?? "0";

            query = "SELECT COUNT(*) FROM BloodDonations WHERE Status = 'Approved'";
            lblTotalApproved.Text = DBHelper.ExecuteScalar(query)?.ToString() ?? "0";

            query = "SELECT COUNT(*) FROM BloodDonations WHERE Status = 'Rejected'";
            lblTotalRejected.Text = DBHelper.ExecuteScalar(query)?.ToString() ?? "0";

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

        protected void btnPendingTests_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/LabTech/PendingTests.aspx");
        }

        protected void btnTestResults_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/LabTech/TestResults.aspx");
        }

        protected void btnViewDonations_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/LabTech/ViewDonations.aspx");
        }

        protected void btnInventoryUpdate_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/LabTech/UpdateInventory.aspx");
        }
    }
}
