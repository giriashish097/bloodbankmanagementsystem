using System;
using System.Data;

namespace bloodbankmanagementsystem.Doctor
{
    public partial class DoctorDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Doctor"))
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

            LoadStatistics();
            LoadBloodInventory();
        }

        private void LoadStatistics()
        {
            UserInfo currentUser = UserManager.GetCurrentUser();

            string query = "SELECT SUM(UnitsAvailable) FROM BloodInventory";
            lblTotalUnits.Text = DBHelper.ExecuteScalar(query)?.ToString() ?? "0";

            query = $"SELECT COUNT(*) FROM BloodRequests WHERE RequestedBy = {currentUser.UserID}";
            lblMyRequests.Text = DBHelper.ExecuteScalar(query)?.ToString() ?? "0";

            query = $"SELECT COUNT(*) FROM BloodRequests WHERE RequestedBy = {currentUser.UserID} AND Status = 'Pending'";
            lblPendingRequests.Text = DBHelper.ExecuteScalar(query)?.ToString() ?? "0";

            query = $"SELECT COUNT(*) FROM BloodRequests WHERE RequestedBy = {currentUser.UserID} AND Status = 'Approved'";
            lblApprovedRequests.Text = DBHelper.ExecuteScalar(query)?.ToString() ?? "0";
        }

        private void LoadBloodInventory()
        {
            string query = @"SELECT bg.BloodGroup, bi.UnitsAvailable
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

        protected void btnRequestBlood_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Doctor/RequestBlood.aspx");
        }

        protected void btnMyRequests_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Doctor/MyRequests.aspx");
        }

        protected void btnViewDonors_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Doctor/ViewDonors.aspx");
        }

        protected void btnPatients_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Doctor/Patients.aspx");
        }
    }
}
