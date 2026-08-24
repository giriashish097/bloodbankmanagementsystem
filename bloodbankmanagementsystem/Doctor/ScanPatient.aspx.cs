using System;
using System.Data;

namespace bloodbankmanagementsystem.Doctor
{
    public partial class ScanPatient : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Doctor"))
            {
                Response.Redirect("~/Login.aspx");
                return;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string patientCode = txtPatientCode.Text.Trim();
            if (string.IsNullOrEmpty(patientCode))
            {
                ShowMessage("Please enter or scan patient code", "warning");
                return;
            }

            try
            {
                // Search for patient by code
                string query = @"SELECT p.PatientID, p.PatientCode, p.FullName, bg.BloodGroup
                               FROM Patients p
                               INNER JOIN BloodGroups bg ON p.BloodGroupID = bg.BloodGroupID
                               WHERE p.PatientCode = @PatientCode AND p.IsActive = 1";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@PatientCode", patientCode)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                if (dt.Rows.Count > 0)
                {
                    int patientId = Convert.ToInt32(dt.Rows[0]["PatientID"]);
                    
                    // Get return parameter
                    string returnPage = Request.QueryString["return"];
                    
                    if (returnPage == "request")
                    {
                        Response.Redirect($"~/Doctor/RequestBlood.aspx?patientId={patientId}");
                    }
                    else
                    {
                        Response.Redirect($"~/Doctor/PatientDetails.aspx?id={patientId}");
                    }
                }
                else
                {
                    ShowMessage("Patient not found with code: " + patientCode, "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "danger");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            string returnPage = Request.QueryString["return"];
            
            if (returnPage == "request")
            {
                Response.Redirect("~/Doctor/RequestBlood.aspx");
            }
            else
            {
                Response.Redirect("~/Doctor/DoctorDashboard.aspx");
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
