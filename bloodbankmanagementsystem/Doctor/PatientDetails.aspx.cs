using System;
using System.Data;

namespace bloodbankmanagementsystem.Doctor
{
    public partial class PatientDetails : System.Web.UI.Page
    {
        private int currentPatientId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Doctor"))
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    currentPatientId = Convert.ToInt32(Request.QueryString["id"]);
                    ViewState["PatientID"] = currentPatientId;
                    LoadPatientDetails(currentPatientId);
                }
                else
                {
                    ShowMessage("Invalid patient ID", "danger");
                }
            }
        }

        private void LoadPatientDetails(int patientId)
        {
            try
            {
                string query = @"SELECT p.PatientID, p.PatientCode, p.QRCode, p.FullName, p.DateOfBirth, 
                               TIMESTAMPDIFF(YEAR, p.DateOfBirth, CURDATE()) AS Age,
                               p.Gender, bg.BloodGroup, p.Phone, p.Email, p.Address, 
                               p.City, p.State, p.ZipCode, p.EmergencyContact, p.EmergencyPhone,
                               p.MedicalHistory, p.Allergies, p.RegisteredDate, p.IsActive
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

                    lblPatientCode.Text = row["PatientCode"].ToString();
                    lblFullName.Text = row["FullName"].ToString();
                    lblDOB.Text = Convert.ToDateTime(row["DateOfBirth"]).ToString("dd-MMM-yyyy");
                    lblAge.Text = row["Age"].ToString() + " years";
                    lblGender.Text = row["Gender"].ToString();
                    lblBloodGroup.Text = row["BloodGroup"].ToString();
                    lblPhone.Text = row["Phone"].ToString();
                    lblEmail.Text = row["Email"].ToString();

                    string address = row["Address"].ToString();
                    if (!string.IsNullOrEmpty(row["City"].ToString()))
                        address += ", " + row["City"].ToString();
                    if (!string.IsNullOrEmpty(row["State"].ToString()))
                        address += ", " + row["State"].ToString();
                    if (!string.IsNullOrEmpty(row["ZipCode"].ToString()))
                        address += " - " + row["ZipCode"].ToString();
                    lblAddress.Text = address;

                    lblEmergencyContact.Text = row["EmergencyContact"].ToString();
                    lblEmergencyPhone.Text = row["EmergencyPhone"].ToString();
                    lblRegDate.Text = Convert.ToDateTime(row["RegisteredDate"]).ToString("dd-MMM-yyyy");

                    bool isActive = Convert.ToBoolean(row["IsActive"]);
                    lblStatus.Text = $"<span class='badge bg-{(isActive ? "success" : "secondary")}'>{(isActive ? "Active" : "Inactive")}</span>";

                    if (!string.IsNullOrEmpty(row["MedicalHistory"].ToString()))
                    {
                        lblMedicalHistory.Text = row["MedicalHistory"].ToString();
                        pnlMedicalHistory.Visible = true;
                    }

                    if (!string.IsNullOrEmpty(row["Allergies"].ToString()))
                    {
                        lblAllergies.Text = row["Allergies"].ToString();
                        pnlAllergies.Visible = true;
                    }

                    // Generate QR code
                    string patientCode = row["PatientCode"].ToString();
                    lblQRText.Text = patientCode;
                    imgQRCode.ImageUrl = BarcodeHelper.GenerateBarcode(patientCode);

                    LoadRequestHistory(patientId);

                    pnlPatientInfo.Visible = true;
                }
                else
                {
                    ShowMessage("Patient not found", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading patient details: " + ex.Message, "danger");
            }
        }

        private void LoadRequestHistory(int patientId)
        {
            try
            {
                string query = @"SELECT br.RequestDate, bg.BloodGroup, br.UnitsRequired, br.Priority, 
                               u.FullName AS DoctorName, br.Status
                               FROM BloodRequests br
                               INNER JOIN BloodGroups bg ON br.BloodGroupID = bg.BloodGroupID
                               INNER JOIN Users u ON br.RequestedBy = u.UserID
                               WHERE br.PatientID = @PatientID
                               ORDER BY br.RequestDate DESC";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@PatientID", patientId)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                gvRequestHistory.DataSource = dt;
                gvRequestHistory.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading request history: " + ex.Message, "danger");
            }
        }

        protected string GetStatusColor(string status)
        {
            switch (status)
            {
                case "Pending": return "warning";
                case "Approved": return "info";
                case "Fulfilled": return "success";
                case "Rejected": return "danger";
                default: return "secondary";
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Doctor/Patients.aspx");
        }

        protected void btnRequestBlood_Click(object sender, EventArgs e)
        {
            if (ViewState["PatientID"] != null)
            {
                int patientId = Convert.ToInt32(ViewState["PatientID"]);
                Response.Redirect($"~/Doctor/RequestBlood.aspx?patientId={patientId}");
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
