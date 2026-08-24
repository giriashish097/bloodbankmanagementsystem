using System;
using System.Data;

namespace bloodbankmanagementsystem.Doctor
{
    public partial class DonorDetails : System.Web.UI.Page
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
                if (Request.QueryString["id"] != null)
                {
                    int donorId = Convert.ToInt32(Request.QueryString["id"]);
                    LoadDonorDetails(donorId);
                }
                else
                {
                    ShowMessage("Invalid donor ID", "danger");
                }
            }
        }

        private void LoadDonorDetails(int donorId)
        {
            try
            {
                string query = @"SELECT d.DonorID, d.DonorCode, d.FullName, d.Age, d.Gender, 
                               bg.BloodGroup, d.Phone, d.Email, d.Address, d.Weight, 
                               d.MedicalHistory, d.LastDonationDate, d.RegistrationDate, d.IsActive,
                               (SELECT COUNT(*) FROM BloodDonations WHERE DonorID = d.DonorID) AS TotalDonations
                               FROM Donors d
                               INNER JOIN BloodGroups bg ON d.BloodGroupID = bg.BloodGroupID
                               WHERE d.DonorID = @DonorID";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@DonorID", donorId)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];

                    lblDonorCode.Text = row["DonorCode"].ToString();
                    lblFullName.Text = row["FullName"].ToString();
                    lblAge.Text = row["Age"].ToString();
                    lblGender.Text = row["Gender"].ToString();
                    lblBloodGroup.Text = row["BloodGroup"].ToString();
                    lblPhone.Text = row["Phone"].ToString();
                    lblEmail.Text = row["Email"].ToString();
                    lblAddress.Text = row["Address"].ToString();
                    lblWeight.Text = row["Weight"].ToString();
                    lblTotalDonations.Text = row["TotalDonations"].ToString();
                    lblRegDate.Text = Convert.ToDateTime(row["RegistrationDate"]).ToString("dd-MMM-yyyy");

                    if (row["LastDonationDate"] != DBNull.Value)
                    {
                        lblLastDonation.Text = Convert.ToDateTime(row["LastDonationDate"]).ToString("dd-MMM-yyyy");
                    }
                    else
                    {
                        lblLastDonation.Text = "Never";
                    }

                    bool isActive = Convert.ToBoolean(row["IsActive"]);
                    lblStatus.Text = $"<span class='badge bg-{(isActive ? "success" : "secondary")}'>{(isActive ? "Active" : "Inactive")}</span>";

                    if (!string.IsNullOrEmpty(row["MedicalHistory"].ToString()))
                    {
                        lblMedicalHistory.Text = row["MedicalHistory"].ToString();
                        pnlMedicalHistory.Visible = true;
                    }

                    // Generate barcode
                    string donorCode = row["DonorCode"].ToString();
                    lblBarcodeText.Text = donorCode;
                    imgBarcode.ImageUrl = BarcodeHelper.GenerateBarcode(donorCode);

                    LoadDonationHistory(donorId);

                    pnlDonorInfo.Visible = true;
                }
                else
                {
                    ShowMessage("Donor not found", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading donor details: " + ex.Message, "danger");
            }
        }

        private void LoadDonationHistory(int donorId)
        {
            try
            {
                string query = @"SELECT bd.DonationDate, bg.BloodGroup, bd.UnitsCollected, bd.Status
                               FROM BloodDonations bd
                               INNER JOIN BloodGroups bg ON bd.BloodGroupID = bg.BloodGroupID
                               WHERE bd.DonorID = @DonorID AND bd.IsActive = 1
                               ORDER BY bd.DonationDate DESC";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@DonorID", donorId)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                gvDonationHistory.DataSource = dt;
                gvDonationHistory.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading donation history: " + ex.Message, "danger");
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Doctor/ViewDonors.aspx");
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
