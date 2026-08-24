using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Doctor
{
    public partial class Patients : System.Web.UI.Page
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
                LoadPatients();
            }
        }

        private void LoadPatients()
        {
            try
            {
                string search = txtSearch.Text.Trim();
                string bloodGroup = ddlBloodGroup.SelectedValue;

                string query = @"SELECT p.PatientID, p.PatientCode, p.FullName, 
                               TIMESTAMPDIFF(YEAR, p.DateOfBirth, CURDATE()) AS Age, 
                               p.Gender, bg.BloodGroup, p.Phone, p.RegisteredDate, p.IsActive
                               FROM Patients p
                               INNER JOIN BloodGroups bg ON p.BloodGroupID = bg.BloodGroupID
                               WHERE 1=1";

                if (!string.IsNullOrEmpty(search))
                {
                    query += " AND (p.FullName LIKE @Search OR p.PatientCode LIKE @Search OR p.Phone LIKE @Search)";
                }

                if (!string.IsNullOrEmpty(bloodGroup))
                {
                    query += " AND bg.BloodGroup = @BloodGroup";
                }

                query += " ORDER BY p.RegisteredDate DESC";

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
                gvPatients.DataSource = dt;
                gvPatients.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading patients: " + ex.Message, "danger");
            }
        }

        protected void gvPatients_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int patientId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ViewDetails")
            {
                Response.Redirect($"~/Doctor/PatientDetails.aspx?id={patientId}");
            }
            else if (e.CommandName == "RequestBlood")
            {
                Response.Redirect($"~/Doctor/RequestBlood.aspx?patientId={patientId}");
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadPatients();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlBloodGroup.SelectedIndex = 0;
            LoadPatients();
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
