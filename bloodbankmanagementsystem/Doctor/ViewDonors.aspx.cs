using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Doctor
{
    public partial class ViewDonors : System.Web.UI.Page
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
                LoadDonors();
            }
        }

        private void LoadDonors()
        {
            try
            {
                string search = txtSearch.Text.Trim();
                string bloodGroup = ddlBloodGroup.SelectedValue;

                string query = @"SELECT d.DonorID, d.DonorCode, d.FullName, bg.BloodGroup, d.Phone, d.Email, 
                               d.LastDonationDate, d.IsActive
                               FROM Donors d
                               INNER JOIN BloodGroups bg ON d.BloodGroupID = bg.BloodGroupID
                               WHERE 1=1";

                if (!string.IsNullOrEmpty(search))
                {
                    query += " AND (d.FullName LIKE @Search OR d.Phone LIKE @Search OR d.DonorCode LIKE @Search)";
                }

                if (!string.IsNullOrEmpty(bloodGroup))
                {
                    query += " AND bg.BloodGroup = @BloodGroup";
                }

                query += " ORDER BY d.FullName";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = 
                    string.IsNullOrEmpty(search) && string.IsNullOrEmpty(bloodGroup) ? null :
                    !string.IsNullOrEmpty(search) && !string.IsNullOrEmpty(bloodGroup) ? new[] {
                        new MySql.Data.MySqlClient.MySqlParameter("@Search", "%" + search + "%"),
                        new MySql.Data.MySqlClient.MySqlParameter("@BloodGroup", bloodGroup)
                    } :
                    !string.IsNullOrEmpty(search) ? new[] {
                        new MySql.Data.MySqlClient.MySqlParameter("@Search", "%" + search + "%")
                    } :
                    new[] {
                        new MySql.Data.MySqlClient.MySqlParameter("@BloodGroup", bloodGroup)
                    };

                DataTable dt = parameters != null ? DBHelper.ExecuteQuery(query, parameters) : DBHelper.ExecuteQuery(query);
                gvDonors.DataSource = dt;
                gvDonors.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading donors: " + ex.Message, "danger");
            }
        }

        protected void gvDonors_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewDetails")
            {
                int donorId = Convert.ToInt32(e.CommandArgument);
                Response.Redirect($"~/Doctor/DonorDetails.aspx?id={donorId}");
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadDonors();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlBloodGroup.SelectedIndex = 0;
            LoadDonors();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Doctor/DoctorDashboard.aspx");
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
