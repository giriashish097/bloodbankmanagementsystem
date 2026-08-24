using System;
using System.Data;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Admin
{
    public partial class BloodInventory : System.Web.UI.Page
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
                LoadInventory();
            }
        }

        private void LoadInventory()
        {
            try
            {
                string bloodGroup = ddlBloodGroup.SelectedValue;

                string query = @"SELECT bi.BloodGroupID, bg.BloodGroup, bi.UnitsAvailable, bi.LastUpdated
                               FROM BloodInventory bi
                               INNER JOIN BloodGroups bg ON bi.BloodGroupID = bg.BloodGroupID
                               WHERE 1=1";

                if (!string.IsNullOrEmpty(bloodGroup))
                {
                    query += " AND bg.BloodGroup = @BloodGroup";
                }

                query += " ORDER BY bg.BloodGroup";

                DataTable dt;
                if (!string.IsNullOrEmpty(bloodGroup))
                {
                    MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                        new MySql.Data.MySqlClient.MySqlParameter("@BloodGroup", bloodGroup)
                    };
                    dt = DBHelper.ExecuteQuery(query, parameters);
                }
                else
                {
                    dt = DBHelper.ExecuteQuery(query);
                }

                gvInventory.DataSource = dt;
                gvInventory.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading inventory: " + ex.Message, "danger");
            }
        }

        protected void gvInventory_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewDetails")
            {
                int bloodGroupId = Convert.ToInt32(e.CommandArgument);
                LoadBloodUnits(bloodGroupId);
            }
        }

        private void LoadBloodUnits(int bloodGroupId)
        {
            try
            {
                string query = @"SELECT d.DonorCode, d.FullName AS DonorName, bg.BloodGroup, 
                               bd.UnitsCollected, bd.DonationDate, bd.StorageLocation, bd.Status
                               FROM BloodDonations bd
                               INNER JOIN Donors d ON bd.DonorID = d.DonorID
                               INNER JOIN BloodGroups bg ON bd.BloodGroupID = bg.BloodGroupID
                               WHERE bd.BloodGroupID = @BloodGroupID 
                               AND bd.Status = 'Stored' 
                               AND bd.IsActive = 1
                               ORDER BY bd.DonationDate DESC";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@BloodGroupID", bloodGroupId)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                gvUnits.DataSource = dt;
                gvUnits.DataBind();
                pnlUnits.Visible = true;
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading blood units: " + ex.Message, "danger");
            }
        }

        protected string GetStorageDays(object donationDate)
        {
            if (donationDate != null && donationDate != DBNull.Value)
            {
                DateTime donated = Convert.ToDateTime(donationDate);
                int days = (DateTime.Now - donated).Days;
                
                if (days > 35)
                    return $"<span class='badge bg-danger'>{days} days</span>";
                else if (days > 28)
                    return $"<span class='badge bg-warning'>{days} days</span>";
                else
                    return $"<span class='badge bg-success'>{days} days</span>";
            }
            return "N/A";
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            LoadInventory();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ddlBloodGroup.SelectedIndex = 0;
            LoadInventory();
            pnlUnits.Visible = false;
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/AdminDashboard.aspx");
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
