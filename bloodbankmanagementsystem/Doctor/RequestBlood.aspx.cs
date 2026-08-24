using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Doctor
{
    public partial class RequestBlood : System.Web.UI.Page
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
                txtRequiredDate.Text = DateTime.Now.AddDays(1).ToString("yyyy-MM-dd");
                
                // Check if patient ID is passed from scan
                if (Request.QueryString["patientId"] != null)
                {
                    int patientId = Convert.ToInt32(Request.QueryString["patientId"]);
                    LoadPatientDetails(patientId);
                }
            }
        }

        protected void btnSearchPatient_Click(object sender, EventArgs e)
        {
            string search = txtSearchPatient.Text.Trim();
            if (string.IsNullOrEmpty(search))
            {
                ShowMessage("Please enter patient name or MRN", "warning");
                return;
            }

            try
            {
                string query = @"SELECT p.PatientID, p.PatientCode, p.FullName, bg.BloodGroup
                               FROM Patients p
                               INNER JOIN BloodGroups bg ON p.BloodGroupID = bg.BloodGroupID
                               WHERE (p.FullName LIKE @Search OR p.PatientCode LIKE @Search)
                               AND p.IsActive = 1 LIMIT 10";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@Search", "%" + search + "%")
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                if (dt.Rows.Count > 0)
                {
                    gvPatients.DataSource = dt;
                    gvPatients.DataBind();
                    pnlPatientList.Visible = true;
                }
                else
                {
                    ShowMessage("No patients found", "warning");
                    pnlPatientList.Visible = false;
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "danger");
            }
        }

        protected void gvPatients_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SelectPatient")
            {
                int patientId = Convert.ToInt32(e.CommandArgument);
                LoadPatientDetails(patientId);
            }
        }

        private void LoadPatientDetails(int patientId)
        {
            try
            {
                string query = @"SELECT p.PatientID, p.FullName, bg.BloodGroup, p.BloodGroupID
                               FROM Patients p
                               INNER JOIN BloodGroups bg ON p.BloodGroupID = bg.BloodGroupID
                               WHERE p.PatientID = @PatientID";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@PatientID", patientId)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    ViewState["PatientID"] = patientId;
                    ViewState["BloodGroupID"] = row["BloodGroupID"];

                    lblPatientName.Text = row["FullName"].ToString();
                    lblPatientBlood.Text = row["BloodGroup"].ToString();
                    ddlBloodGroup.SelectedValue = row["BloodGroup"].ToString();

                    pnlPatientList.Visible = false;
                    pnlSelectedPatient.Visible = true;
                    pnlRequestForm.Visible = true;
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "danger");
            }
        }

        protected void btnSubmitRequest_Click(object sender, EventArgs e)
        {
            if (ViewState["PatientID"] == null)
            {
                ShowMessage("Please select a patient", "warning");
                return;
            }

            if (!ValidateRequest())
            {
                ShowMessage("Please fill all required fields", "warning");
                return;
            }

            try
            {
                int patientId = Convert.ToInt32(ViewState["PatientID"]);
                int bloodGroupId = Convert.ToInt32(ViewState["BloodGroupID"]);
                int userId = UserManager.GetLoggedInUserId();

                // Generate unique request code
                string requestCode = "REQ" + DateTime.Now.ToString("yyyyMMddHHmmss") + new Random().Next(1000, 9999);

                string query = @"INSERT INTO BloodRequests 
                               (RequestCode, PatientID, BloodGroupID, UnitsRequired, Priority, Reason, RequiredBy, RequestedBy, Status)
                               VALUES (@RequestCode, @PatientID, @BloodGroupID, @Units, @Priority, @Reason, @RequiredBy, @RequestedBy, 'Pending')";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@RequestCode", requestCode),
                    new MySql.Data.MySqlClient.MySqlParameter("@PatientID", patientId),
                    new MySql.Data.MySqlClient.MySqlParameter("@BloodGroupID", bloodGroupId),
                    new MySql.Data.MySqlClient.MySqlParameter("@Units", Convert.ToDecimal(txtUnits.Text)),
                    new MySql.Data.MySqlClient.MySqlParameter("@Priority", ddlPriority.SelectedValue),
                    new MySql.Data.MySqlClient.MySqlParameter("@Reason", txtReason.Text),
                    new MySql.Data.MySqlClient.MySqlParameter("@RequiredBy", txtRequiredDate.Text),
                    new MySql.Data.MySqlClient.MySqlParameter("@RequestedBy", userId)
                };

                int result = DBHelper.ExecuteNonQuery(query, parameters);
                ShowMessage("Blood request submitted successfully!", "success");
                Response.Redirect("~/Doctor/MyRequests.aspx");
            }
            catch (Exception ex)
            {
                ShowMessage("Error submitting request: " + ex.Message, "danger");
            }
        }

        private bool ValidateRequest()
        {
            return !string.IsNullOrEmpty(ddlBloodGroup.SelectedValue) &&
                   !string.IsNullOrEmpty(txtUnits.Text) &&
                   !string.IsNullOrEmpty(txtReason.Text);
        }

        protected void btnScanQR_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Doctor/ScanPatient.aspx?return=request");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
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
