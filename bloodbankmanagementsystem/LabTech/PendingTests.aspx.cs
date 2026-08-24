using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.LabTech
{
    public partial class PendingTests : System.Web.UI.Page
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
                LoadPendingTests();
                LoadStats();
            }
        }

        private void LoadPendingTests()
        {
            try
            {
                string dateFilter = ddlDateFilter.SelectedValue;
                string bloodGroup = ddlBloodGroup.SelectedValue;
                string search = txtSearch.Text.Trim();

                string query = @"SELECT bd.DonationID, bd.DonationDate, d.FullName AS DonorName, d.DonorCode,
                               bg.BloodGroup, bd.UnitsCollected, u.FullName AS CollectedBy, bd.Status
                               FROM BloodDonations bd
                               INNER JOIN Donors d ON bd.DonorID = d.DonorID
                               INNER JOIN BloodGroups bg ON bd.BloodGroupID = bg.BloodGroupID
                               LEFT JOIN Users u ON bd.CollectedBy = u.UserID
                               WHERE bd.Status = 'Collected'";

                if (dateFilter == "today")
                    query += " AND DATE(bd.DonationDate) = CURDATE()";
                else if (dateFilter == "yesterday")
                    query += " AND DATE(bd.DonationDate) = DATE_SUB(CURDATE(), INTERVAL 1 DAY)";
                else if (dateFilter == "week")
                    query += " AND YEARWEEK(bd.DonationDate) = YEARWEEK(CURDATE())";

                if (!string.IsNullOrEmpty(bloodGroup))
                    query += " AND bg.BloodGroup = @BloodGroup";

                if (!string.IsNullOrEmpty(search))
                    query += " AND (d.FullName LIKE @Search OR d.DonorCode LIKE @Search)";

                query += " ORDER BY bd.DonationDate ASC";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@BloodGroup", bloodGroup),
                    new MySql.Data.MySqlClient.MySqlParameter("@Search", "%" + search + "%")
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                gvPendingTests.DataSource = dt;
                gvPendingTests.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading tests: " + ex.Message, "danger");
            }
        }

        private void LoadStats()
        {
            try
            {
                string query = @"SELECT 
                               COUNT(CASE WHEN Status = 'Collected' THEN 1 END) AS PendingCount,
                               COUNT(CASE WHEN Status = 'Collected' AND DATE(DonationDate) = CURDATE() THEN 1 END) AS UrgentCount,
                               COUNT(CASE WHEN Status = 'Tested' AND DATE(TestedDate) = CURDATE() THEN 1 END) AS CompletedToday
                               FROM BloodDonations";

                DataTable dt = DBHelper.ExecuteQuery(query);
                if (dt.Rows.Count > 0)
                {
                    lblPendingCount.Text = dt.Rows[0]["PendingCount"].ToString();
                    lblUrgentCount.Text = dt.Rows[0]["UrgentCount"].ToString();
                    lblCompletedToday.Text = dt.Rows[0]["CompletedToday"].ToString();
                }
            }
            catch { }
        }

        protected void ddlDateFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadPendingTests();
        }

        protected void ddlBloodGroup_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadPendingTests();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadPendingTests();
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadPendingTests();
            LoadStats();
        }

        protected void gvPendingTests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int donationId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "StartTest")
            {
                Response.Redirect("~/LabTech/PerformTest.aspx?id=" + donationId);
            }
            else if (e.CommandName == "ViewDetails")
            {
                Response.Redirect("~/LabTech/DonationDetails.aspx?id=" + donationId);
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/LabTech/LabTechDashboard.aspx");
        }

        protected string GetPriorityClass(object donationDate)
        {
            DateTime date = Convert.ToDateTime(donationDate);
            TimeSpan diff = DateTime.Now - date;

            if (diff.TotalHours <= 24)
                return "priority-high";
            else if (diff.TotalHours <= 48)
                return "priority-medium";
            else
                return "priority-low";
        }

        protected string GetPriorityText(object donationDate)
        {
            DateTime date = Convert.ToDateTime(donationDate);
            TimeSpan diff = DateTime.Now - date;

            if (diff.TotalHours <= 24)
                return "URGENT";
            else if (diff.TotalHours <= 48)
                return "High";
            else
                return "Normal";
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
