using System;
using System.Data;

namespace bloodbankmanagementsystem.Admin
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Admin"))
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadDashboardStats();
                LoadInventorySummary();
                LoadPendingRequests();
            }
        }

        private void LoadDashboardStats()
        {
            try
            {
                // Total Users
                string query1 = "SELECT COUNT(*) FROM Users WHERE IsActive = 1";
                DataTable dt1 = DBHelper.ExecuteQuery(query1);
                lblTotalUsers.Text = dt1.Rows[0][0].ToString();

                // Total Donors
                string query2 = "SELECT COUNT(*) FROM Donors WHERE IsActive = 1";
                DataTable dt2 = DBHelper.ExecuteQuery(query2);
                lblTotalDonors.Text = dt2.Rows[0][0].ToString();

                // Total Patients
                string query3 = "SELECT COUNT(*) FROM Patients WHERE IsActive = 1";
                DataTable dt3 = DBHelper.ExecuteQuery(query3);
                lblTotalPatients.Text = dt3.Rows[0][0].ToString();

                // Total Blood Units
                string query4 = "SELECT COALESCE(SUM(UnitsAvailable), 0) FROM BloodInventory";
                DataTable dt4 = DBHelper.ExecuteQuery(query4);
                lblTotalUnits.Text = dt4.Rows[0][0].ToString();

                // Pending Requests
                string query5 = "SELECT COUNT(*) FROM BloodRequests WHERE Status = 'Pending'";
                DataTable dt5 = DBHelper.ExecuteQuery(query5);
                lblPendingRequests.Text = dt5.Rows[0][0].ToString();

                // Donations This Month
                string query6 = "SELECT COUNT(*) FROM BloodDonations WHERE MONTH(DonationDate) = MONTH(CURDATE()) AND YEAR(DonationDate) = YEAR(CURDATE())";
                DataTable dt6 = DBHelper.ExecuteQuery(query6);
                lblMonthlyDonations.Text = dt6.Rows[0][0].ToString();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading stats: " + ex.Message, "danger");
            }
        }

        private void LoadInventorySummary()
        {
            try
            {
                string query = @"SELECT bg.BloodGroup, bi.UnitsAvailable
                               FROM BloodInventory bi
                               INNER JOIN BloodGroups bg ON bi.BloodGroupID = bg.BloodGroupID
                               ORDER BY bg.BloodGroup";

                DataTable dt = DBHelper.ExecuteQuery(query);
                gvInventory.DataSource = dt;
                gvInventory.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading inventory: " + ex.Message, "danger");
            }
        }

        private void LoadPendingRequests()
        {
            try
            {
                string query = @"SELECT br.RequestID, br.RequestDate, p.FullName AS PatientName, 
                               bg.BloodGroup, br.UnitsRequired, br.Priority, u.FullName AS DoctorName
                               FROM BloodRequests br
                               INNER JOIN Patients p ON br.PatientID = p.PatientID
                               INNER JOIN BloodGroups bg ON br.BloodGroupID = bg.BloodGroupID
                               INNER JOIN Users u ON br.RequestedBy = u.UserID
                               WHERE br.Status = 'Pending'
                               ORDER BY br.Priority DESC, br.RequestDate ASC
                               LIMIT 10";

                DataTable dt = DBHelper.ExecuteQuery(query);
                gvRequests.DataSource = dt;
                gvRequests.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading requests: " + ex.Message, "danger");
            }
        }

        protected void btnInventory_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/BloodInventory.aspx");
        }

        protected void btnManageRequests_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/ManageRequests.aspx");
        }

        protected void btnIssueBlood_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/IssueBlood.aspx");
        }

        protected void btnReports_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/InventoryReports.aspx");
        }

        protected void btnManageUsers_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/ManageUsers.aspx");
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            UserManager.LogoutUser();
            Response.Redirect("~/Login.aspx");
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
