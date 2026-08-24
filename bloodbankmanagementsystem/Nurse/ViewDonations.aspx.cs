using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Nurse
{
    public partial class ViewDonations : System.Web.UI.Page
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
                LoadDonations();
                LoadStats();
            }
        }

        private void LoadDonations()
        {
            try
            {
                string dateFilter = ddlDateFilter.SelectedValue;
                string status = ddlStatus.SelectedValue;
                string bloodGroup = ddlBloodGroup.SelectedValue;
                string search = txtSearch.Text.Trim();

                string query = @"SELECT bd.DonationID, bd.DonationDate, bd.UnitsCollected, bd.Status, bd.StorageLocation,
                               d.FullName AS DonorName, d.DonorCode, bg.BloodGroup,
                               u.FullName AS CollectedBy
                               FROM BloodDonations bd
                               INNER JOIN Donors d ON bd.DonorID = d.DonorID
                               INNER JOIN BloodGroups bg ON bd.BloodGroupID = bg.BloodGroupID
                               LEFT JOIN Users u ON bd.CollectedBy = u.UserID
                               WHERE bd.IsActive = 1";

                if (dateFilter == "today")
                    query += " AND DATE(bd.DonationDate) = CURDATE()";
                else if (dateFilter == "yesterday")
                    query += " AND DATE(bd.DonationDate) = DATE_SUB(CURDATE(), INTERVAL 1 DAY)";
                else if (dateFilter == "week")
                    query += " AND YEARWEEK(bd.DonationDate) = YEARWEEK(CURDATE())";
                else if (dateFilter == "month")
                    query += " AND MONTH(bd.DonationDate) = MONTH(CURDATE()) AND YEAR(bd.DonationDate) = YEAR(CURDATE())";

                if (!string.IsNullOrEmpty(status))
                    query += " AND bd.Status = @Status";

                if (!string.IsNullOrEmpty(bloodGroup))
                    query += " AND bg.BloodGroup = @BloodGroup";

                if (!string.IsNullOrEmpty(search))
                    query += " AND (d.FullName LIKE @Search OR d.DonorCode LIKE @Search)";

                query += " ORDER BY bd.DonationDate DESC";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@Status", status),
                    new MySql.Data.MySqlClient.MySqlParameter("@BloodGroup", bloodGroup),
                    new MySql.Data.MySqlClient.MySqlParameter("@Search", "%" + search + "%")
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                gvDonations.DataSource = dt;
                gvDonations.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading donations: " + ex.Message, "danger");
            }
        }

        private void LoadStats()
        {
            try
            {
                string query = @"SELECT 
                               COUNT(*) AS TotalDonations,
                               COUNT(CASE WHEN Status = 'Collected' THEN 1 END) AS Collected,
                               COUNT(CASE WHEN Status IN ('Tested', 'Testing') THEN 1 END) AS Tested,
                               COUNT(CASE WHEN Status = 'Stored' THEN 1 END) AS Stored
                               FROM BloodDonations WHERE IsActive = 1";

                DataTable dt = DBHelper.ExecuteQuery(query);
                if (dt.Rows.Count > 0)
                {
                    lblTotalDonations.Text = dt.Rows[0]["TotalDonations"].ToString();
                    lblCollected.Text = dt.Rows[0]["Collected"].ToString();
                    lblTested.Text = dt.Rows[0]["Tested"].ToString();
                    lblStored.Text = dt.Rows[0]["Stored"].ToString();
                }
            }
            catch { }
        }

        protected void ddlDateFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadDonations();
        }

        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadDonations();
        }

        protected void ddlBloodGroup_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadDonations();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadDonations();
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadDonations();
            LoadStats();
        }

        protected void gvDonations_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int donationId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ViewDetails")
            {
                Response.Redirect("~/Nurse/DonationDetails.aspx?id=" + donationId);
            }
        }

        protected void btnCollectBlood_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Nurse/ViewDonors.aspx");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Nurse/NurseDashboard.aspx");
        }

        protected string GetStatusColor(string status)
        {
            switch (status)
            {
                case "Collected": return "warning";
                case "Testing": return "info";
                case "Tested": return "success";
                case "Rejected": return "danger";
                case "Stored": return "primary";
                case "Issued": return "secondary";
                default: return "secondary";
            }
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
