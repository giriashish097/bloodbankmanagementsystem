using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Nurse
{
    public partial class ViewDonors : System.Web.UI.Page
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
                LoadDonors();
                LoadStats();
            }
        }

        private void LoadDonors()
        {
            try
            {
                string search = txtSearch.Text.Trim();
                string bloodGroup = ddlBloodGroup.SelectedValue;
                string eligibility = ddlEligibility.SelectedValue;

                string query = @"SELECT d.DonorID, d.DonorCode, d.FullName, bg.BloodGroup, d.Phone,
                               d.LastDonationDate, d.TotalDonations, d.IsEligible, d.IsActive
                               FROM Donors d
                               INNER JOIN BloodGroups bg ON d.BloodGroupID = bg.BloodGroupID
                               WHERE d.IsActive = 1";

                if (!string.IsNullOrEmpty(search))
                    query += " AND (d.FullName LIKE @Search OR d.DonorCode LIKE @Search)";

                if (!string.IsNullOrEmpty(bloodGroup))
                    query += " AND bg.BloodGroup = @BloodGroup";

                if (!string.IsNullOrEmpty(eligibility))
                    query += " AND d.IsEligible = @Eligibility";

                query += " ORDER BY d.LastDonationDate DESC, d.FullName ASC";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@Search", "%" + search + "%"),
                    new MySql.Data.MySqlClient.MySqlParameter("@BloodGroup", bloodGroup),
                    new MySql.Data.MySqlClient.MySqlParameter("@Eligibility", eligibility == "1" ? 1 : 0)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                gvDonors.DataSource = dt;
                gvDonors.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading donors: " + ex.Message, "danger");
            }
        }

        private void LoadStats()
        {
            try
            {
                string query = @"SELECT 
                               COUNT(*) AS TotalDonors,
                               COUNT(CASE WHEN IsEligible = 1 THEN 1 END) AS Eligible,
                               COUNT(CASE WHEN IsEligible = 0 THEN 1 END) AS NotEligible,
                               (SELECT COUNT(*) FROM BloodDonations WHERE DATE(DonationDate) = CURDATE()) AS DonatedToday
                               FROM Donors WHERE IsActive = 1";

                DataTable dt = DBHelper.ExecuteQuery(query);
                if (dt.Rows.Count > 0)
                {
                    lblTotalDonors.Text = dt.Rows[0]["TotalDonors"].ToString();
                    lblEligible.Text = dt.Rows[0]["Eligible"].ToString();
                    lblNotEligible.Text = dt.Rows[0]["NotEligible"].ToString();
                    lblDonatedToday.Text = dt.Rows[0]["DonatedToday"].ToString();
                }
            }
            catch { }
        }

        protected void ddlBloodGroup_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadDonors();
        }

        protected void ddlEligibility_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadDonors();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadDonors();
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadDonors();
            LoadStats();
        }

        protected void gvDonors_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int donorId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "CollectBlood")
            {
                Response.Redirect("~/Nurse/CollectBlood.aspx?donorId=" + donorId);
            }
            else if (e.CommandName == "ViewDetails")
            {
                Response.Redirect("~/Nurse/DonorDetails.aspx?id=" + donorId);
            }
        }

        protected void btnScanBarcode_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Nurse/ScanDonorBarcode.aspx");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Nurse/NurseDashboard.aspx");
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
