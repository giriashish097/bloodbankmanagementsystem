using System;
using System.Data;
using System.Web.UI;

namespace bloodbankmanagementsystem.LabTech
{
    public partial class PerformTest : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Lab Technician"))
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                int donationId;
                if (int.TryParse(Request.QueryString["id"], out donationId))
                {
                    LoadDonationInfo(donationId);
                }
                else
                {
                    Response.Redirect("~/LabTech/PendingTests.aspx");
                }
            }
        }

        private void LoadDonationInfo(int donationId)
        {
            try
            {
                string query = @"SELECT bd.DonationID, bd.DonationDate, bd.UnitsCollected,
                               d.FullName AS DonorName, d.DonorCode, bg.BloodGroup,
                               u.FullName AS CollectedBy
                               FROM BloodDonations bd
                               INNER JOIN Donors d ON bd.DonorID = d.DonorID
                               INNER JOIN BloodGroups bg ON bd.BloodGroupID = bg.BloodGroupID
                               LEFT JOIN Users u ON bd.CollectedBy = u.UserID
                               WHERE bd.DonationID = @DonationID";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@DonationID", donationId)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    ViewState["DonationID"] = donationId;

                    lblDonorName.Text = row["DonorName"].ToString();
                    lblBarcode.Text = row["DonorCode"].ToString();
                    lblBloodGroup.Text = row["BloodGroup"].ToString();
                    lblDonationDate.Text = Convert.ToDateTime(row["DonationDate"]).ToString("yyyy-MM-dd HH:mm");
                    lblUnits.Text = row["UnitsCollected"].ToString();
                    lblCollectedBy.Text = row["CollectedBy"].ToString();
                }
                else
                {
                    ShowMessage("Donation not found", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "danger");
            }
        }

        protected void btnSaveTest_Click(object sender, EventArgs e)
        {
            if (!ValidateTests())
            {
                ShowMessage("Please complete all mandatory tests", "warning");
                return;
            }

            SaveTestResults("Tested");
        }

        protected void btnSaveDraft_Click(object sender, EventArgs e)
        {
            SaveTestResults("Testing");
        }

        private void SaveTestResults(string status)
        {
            try
            {
                int donationId = Convert.ToInt32(ViewState["DonationID"]);
                int userId = UserManager.GetLoggedInUserId();

                // Check if all tests are negative
                bool allNegative = ddlHIV.SelectedValue == "Negative" &&
                                  ddlHepB.SelectedValue == "Negative" &&
                                  ddlHepC.SelectedValue == "Negative" &&
                                  ddlSyphilis.SelectedValue == "Negative" &&
                                  ddlMalaria.SelectedValue == "Negative";

                string finalStatus = (status == "Tested" && !allNegative) ? "Rejected" : status;

                string query = @"UPDATE BloodDonations SET 
                               Status = @Status,
                               TestedBy = @TestedBy,
                               TestedDate = NOW(),
                               HIVTest = @HIV,
                               HepBTest = @HepB,
                               HepCTest = @HepC,
                               SyphilisTest = @Syphilis,
                               MalariaTest = @Malaria,
                               Hemoglobin = @Hemoglobin,
                               PlateletCount = @Platelet,
                               WBCCount = @WBC,
                               BloodTemperature = @Temperature,
                               TestNotes = @Notes
                               WHERE DonationID = @DonationID";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@Status", finalStatus),
                    new MySql.Data.MySqlClient.MySqlParameter("@TestedBy", userId),
                    new MySql.Data.MySqlClient.MySqlParameter("@HIV", ddlHIV.SelectedValue ?? (object)DBNull.Value),
                    new MySql.Data.MySqlClient.MySqlParameter("@HepB", ddlHepB.SelectedValue ?? (object)DBNull.Value),
                    new MySql.Data.MySqlClient.MySqlParameter("@HepC", ddlHepC.SelectedValue ?? (object)DBNull.Value),
                    new MySql.Data.MySqlClient.MySqlParameter("@Syphilis", ddlSyphilis.SelectedValue ?? (object)DBNull.Value),
                    new MySql.Data.MySqlClient.MySqlParameter("@Malaria", ddlMalaria.SelectedValue ?? (object)DBNull.Value),
                    new MySql.Data.MySqlClient.MySqlParameter("@Hemoglobin", string.IsNullOrEmpty(txtHemoglobin.Text) ? (object)DBNull.Value : Convert.ToDecimal(txtHemoglobin.Text)),
                    new MySql.Data.MySqlClient.MySqlParameter("@Platelet", string.IsNullOrEmpty(txtPlatelet.Text) ? (object)DBNull.Value : Convert.ToInt32(txtPlatelet.Text)),
                    new MySql.Data.MySqlClient.MySqlParameter("@WBC", string.IsNullOrEmpty(txtWBC.Text) ? (object)DBNull.Value : Convert.ToDecimal(txtWBC.Text)),
                    new MySql.Data.MySqlClient.MySqlParameter("@Temperature", string.IsNullOrEmpty(txtTemperature.Text) ? (object)DBNull.Value : Convert.ToDecimal(txtTemperature.Text)),
                    new MySql.Data.MySqlClient.MySqlParameter("@Notes", txtNotes.Text ?? (object)DBNull.Value),
                    new MySql.Data.MySqlClient.MySqlParameter("@DonationID", donationId)
                };

                int result = DBHelper.ExecuteNonQuery(query, parameters);

                if (result > 0)
                {
                    if (finalStatus == "Rejected")
                    {
                        ShowMessage("Test completed - Blood REJECTED due to positive screening results", "danger");
                    }
                    else if (status == "Tested")
                    {
                        ShowMessage("Test completed successfully - Blood APPROVED for storage", "success");
                    }
                    else
                    {
                        ShowMessage("Draft saved successfully", "info");
                    }

                    if (status == "Tested")
                    {
                        Response.Redirect("~/LabTech/PendingTests.aspx");
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error saving test: " + ex.Message, "danger");
            }
        }

        private bool ValidateTests()
        {
            return !string.IsNullOrEmpty(ddlHIV.SelectedValue) &&
                   !string.IsNullOrEmpty(ddlHepB.SelectedValue) &&
                   !string.IsNullOrEmpty(ddlHepC.SelectedValue) &&
                   !string.IsNullOrEmpty(ddlSyphilis.SelectedValue) &&
                   !string.IsNullOrEmpty(ddlMalaria.SelectedValue);
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/LabTech/PendingTests.aspx");
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
