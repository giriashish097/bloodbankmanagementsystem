using System;
using System.Data;
using System.Web.UI;

namespace bloodbankmanagementsystem.LabTech
{
    public partial class TestReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn())
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                int donationId;
                if (int.TryParse(Request.QueryString["id"], out donationId))
                {
                    LoadTestReport(donationId);
                }
                else
                {
                    Response.Redirect("~/LabTech/TestResults.aspx");
                }
            }
        }

        private void LoadTestReport(int donationId)
        {
            try
            {
                string query = @"SELECT bd.*, d.FullName AS DonorName, d.DonorCode, bg.BloodGroup,
                               u1.FullName AS CollectedBy, u2.FullName AS TestedBy
                               FROM BloodDonations bd
                               INNER JOIN Donors d ON bd.DonorID = d.DonorID
                               INNER JOIN BloodGroups bg ON bd.BloodGroupID = bg.BloodGroupID
                               LEFT JOIN Users u1 ON bd.CollectedBy = u1.UserID
                               LEFT JOIN Users u2 ON bd.TestedBy = u2.UserID
                               WHERE bd.DonationID = @DonationID";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@DonationID", donationId)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];

                    lblReportID.Text = "BBM-" + donationId.ToString("D6");
                    lblDonorName.Text = row["DonorName"].ToString();
                    lblDonorCode.Text = row["DonorCode"].ToString();
                    lblBloodGroup.Text = row["BloodGroup"].ToString();
                    lblDonationDate.Text = Convert.ToDateTime(row["DonationDate"]).ToString("yyyy-MM-dd HH:mm");
                    lblUnits.Text = row["UnitsCollected"].ToString();
                    lblCollectedBy.Text = row["CollectedBy"].ToString();

                    SetTestResult(lblHIV, row["HIVTest"].ToString());
                    SetTestResult(lblHepB, row["HepBTest"].ToString());
                    SetTestResult(lblHepC, row["HepCTest"].ToString());
                    SetTestResult(lblSyphilis, row["SyphilisTest"].ToString());
                    SetTestResult(lblMalaria, row["MalariaTest"].ToString());

                    lblHemoglobin.Text = row["Hemoglobin"] == DBNull.Value ? "N/A" : row["Hemoglobin"].ToString();
                    lblPlatelet.Text = row["PlateletCount"] == DBNull.Value ? "N/A" : row["PlateletCount"].ToString();
                    lblWBC.Text = row["WBCCount"] == DBNull.Value ? "N/A" : row["WBCCount"].ToString();
                    lblTemperature.Text = row["BloodTemperature"] == DBNull.Value ? "N/A" : row["BloodTemperature"].ToString();

                    lblTestDate.Text = row["TestedDate"] == DBNull.Value ? "N/A" : Convert.ToDateTime(row["TestedDate"]).ToString("yyyy-MM-dd HH:mm");
                    lblTestedBy.Text = row["TestedBy"].ToString();

                    string status = row["Status"].ToString();
                    lblFinalStatus.Text = status == "Tested" ? "APPROVED" : "REJECTED";
                    lblFinalStatus.CssClass = status == "Tested" ? "badge bg-success" : "badge bg-danger";

                    if (!string.IsNullOrEmpty(row["TestNotes"].ToString()))
                    {
                        lblNotes.Text = row["TestNotes"].ToString();
                        pnlNotes.Visible = true;
                    }
                }
                else
                {
                    ShowMessage("Test report not found", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "danger");
            }
        }

        private void SetTestResult(System.Web.UI.WebControls.Label label, string result)
        {
            if (string.IsNullOrEmpty(result))
            {
                label.Text = "Not Tested";
                label.CssClass = "text-muted";
            }
            else if (result.Equals("Negative", StringComparison.OrdinalIgnoreCase))
            {
                label.Text = "Negative ✓";
                label.CssClass = "test-pass";
            }
            else if (result.Equals("Positive", StringComparison.OrdinalIgnoreCase))
            {
                label.Text = "Positive ✗";
                label.CssClass = "test-fail";
            }
            else
            {
                label.Text = result;
                label.CssClass = "test-inconclusive";
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/LabTech/TestResults.aspx");
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
