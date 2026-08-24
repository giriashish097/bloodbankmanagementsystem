using System;
using System.Data;
using System.Web.UI;

namespace bloodbankmanagementsystem.Reception
{
    public partial class RegisterDonor : System.Web.UI.Page
    {
        private int registeredDonorID = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Receptionist"))
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadBloodGroups();
            }
        }

        private void LoadBloodGroups()
        {
            try
            {
                string query = "SELECT BloodGroupID, BloodGroup FROM BloodGroups ORDER BY BloodGroup";
                DataTable dt = DBHelper.ExecuteQuery(query);
                
                ddlBloodGroup.DataSource = dt;
                ddlBloodGroup.DataBind();
                ddlBloodGroup.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select Blood Group", ""));
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading blood groups: " + ex.Message, "danger");
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                if (Page.IsValid)
                {
                    // Check age eligibility
                    DateTime dob = Convert.ToDateTime(txtDOB.Text);
                    int age = DateTime.Now.Year - dob.Year;
                    if (dob > DateTime.Now.AddYears(-age)) age--;

                    if (age < 18 || age > 65)
                    {
                        ShowMessage("Donor must be between 18 and 65 years old. Current age: " + age + " years.", "warning");
                        return;
                    }

                    UserInfo currentUser = UserManager.GetCurrentUser();

                    // Register donor
                    int donorID = DonorManager.RegisterDonor(
                        txtFullName.Text.Trim(),
                        dob,
                        ddlGender.SelectedValue,
                        Convert.ToInt32(ddlBloodGroup.SelectedValue),
                        txtPhone.Text.Trim(),
                        txtEmail.Text.Trim(),
                        txtAddress.Text.Trim(),
                        txtCity.Text.Trim(),
                        txtState.Text.Trim(),
                        txtZipCode.Text.Trim(),
                        ddlIDProofType.SelectedValue,
                        txtIDProofNumber.Text.Trim(),
                        txtMedicalConditions.Text.Trim(),
                        currentUser.UserID
                    );

                    if (donorID > 0)
                    {
                        registeredDonorID = donorID;

                        // Get donor details with barcode
                        string donorCode = DBHelper.ExecuteScalar($"SELECT DonorCode FROM Donors WHERE DonorID = {donorID}").ToString();
                        DataTable dt = DonorManager.GetDonorByCode(donorCode);

                        if (dt.Rows.Count > 0)
                        {
                            DataRow row = dt.Rows[0];
                            lblDonorCode.Text = row["DonorCode"].ToString();
                            imgBarcode.ImageUrl = row["Barcode"].ToString();

                            // Hide form, show barcode preview
                            pnlBarcodePreview.Visible = true;
                            ShowMessage($"Donor registered successfully! Donor Code: {row["DonorCode"]}", "success");

                            // Log activity
                            LogActivity(currentUser.UserID, "Register Donor", $"Registered donor: {txtFullName.Text}");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Registration Error: " + ex.Message, "danger");
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        protected void btnRegisterAnother_Click(object sender, EventArgs e)
        {
            ClearForm();
            pnlBarcodePreview.Visible = false;
        }

        protected void btnScheduleAppointment_Click(object sender, EventArgs e)
        {
            // Redirect to schedule appointment page with donor ID
            Response.Redirect($"ScheduleAppointment.aspx?donorId={registeredDonorID}");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("ReceptionDashboard.aspx");
        }

        private void ClearForm()
        {
            txtFullName.Text = "";
            txtDOB.Text = "";
            ddlGender.SelectedIndex = 0;
            ddlBloodGroup.SelectedIndex = 0;
            txtPhone.Text = "";
            txtEmail.Text = "";
            txtAddress.Text = "";
            txtCity.Text = "";
            txtState.Text = "";
            txtZipCode.Text = "";
            ddlIDProofType.SelectedIndex = 0;
            txtIDProofNumber.Text = "";
            txtMedicalConditions.Text = "";
            pnlMessage.Visible = false;
        }

        private void ShowMessage(string message, string type)
        {
            pnlMessage.Visible = true;
            pnlMessage.CssClass = "alert alert-" + type;
            pnlMessage.Controls.Clear();
            pnlMessage.Controls.Add(new LiteralControl(message));
        }

        private void LogActivity(int userID, string action, string description)
        {
            try
            {
                string query = @"INSERT INTO AuditLog (UserID, Action, TableName, Description, IPAddress) 
                               VALUES (@UserID, @Action, 'Donors', @Description, @IPAddress)";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@UserID", userID),
                    new MySql.Data.MySqlClient.MySqlParameter("@Action", action),
                    new MySql.Data.MySqlClient.MySqlParameter("@Description", description),
                    new MySql.Data.MySqlClient.MySqlParameter("@IPAddress", Request.UserHostAddress)
                };

                DBHelper.ExecuteNonQuery(query, parameters);
            }
            catch { }
        }
    }
}
