using System;
using System.Data;
using System.Web.UI;

namespace bloodbankmanagementsystem.Reception
{
    public partial class ScanDonorBarcode : System.Web.UI.Page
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
                txtBarcode.Focus();
            }
        }

        protected void btnScan_Click(object sender, EventArgs e)
        {
            SearchDonor();
        }

        protected void txtBarcode_TextChanged(object sender, EventArgs e)
        {
            SearchDonor();
        }

        private void SearchDonor()
        {
            string barcode = txtBarcode.Text.Trim();
            if (string.IsNullOrEmpty(barcode))
            {
                ShowMessage("Please enter or scan barcode", "warning");
                return;
            }

            try
            {
                string query = @"SELECT d.DonorID, d.DonorCode, d.FullName, bg.BloodGroup, d.Phone, d.Email,
                               d.LastDonationDate, d.TotalDonations, d.IsEligible, d.DateOfBirth
                               FROM Donors d
                               INNER JOIN BloodGroups bg ON d.BloodGroupID = bg.BloodGroupID
                               WHERE d.DonorCode = @Barcode AND d.IsActive = 1";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@Barcode", barcode)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    ViewState["DonorID"] = row["DonorID"];

                    lblDonorCode.Text = row["DonorCode"].ToString();
                    lblName.Text = row["FullName"].ToString();
                    lblBloodGroup.Text = row["BloodGroup"].ToString();
                    lblPhone.Text = row["Phone"].ToString();
                    lblEmail.Text = row["Email"].ToString();
                    lblAge.Text = CalculateAge(Convert.ToDateTime(row["DateOfBirth"])).ToString() + " years";
                    lblLastDonation.Text = row["LastDonationDate"] == DBNull.Value ? "Never" : Convert.ToDateTime(row["LastDonationDate"]).ToString("yyyy-MM-dd");
                    lblTotalDonations.Text = row["TotalDonations"].ToString();
                    
                    bool isEligible = Convert.ToBoolean(row["IsEligible"]);
                    lblEligibility.Text = isEligible ? "✓ Eligible for Donation" : "✗ Not Eligible (wait 90 days)";
                    lblEligibility.CssClass = isEligible ? "badge bg-success" : "badge bg-danger";

                    pnlDonorInfo.Visible = true;
                    ShowMessage("✓ Donor found!", "success");
                }
                else
                {
                    pnlDonorInfo.Visible = false;
                    ShowMessage("Donor not found with barcode: " + barcode, "warning");
                }
            }
            catch (Exception ex)
            {
                pnlDonorInfo.Visible = false;
                ShowMessage("Error: " + ex.Message, "danger");
            }
        }

        protected void btnCollectBlood_Click(object sender, EventArgs e)
        {
            if (ViewState["DonorID"] != null)
            {
                Response.Redirect("~/Nurse/CollectBlood.aspx?donorId=" + ViewState["DonorID"]);
            }
        }

        protected void btnViewHistory_Click(object sender, EventArgs e)
        {
            if (ViewState["DonorID"] != null)
            {
                Response.Redirect("~/Reception/DonorHistory.aspx?id=" + ViewState["DonorID"]);
            }
        }

        protected void btnSchedule_Click(object sender, EventArgs e)
        {
            if (ViewState["DonorID"] != null)
            {
                Response.Redirect("~/Reception/ScheduleDonation.aspx?donorId=" + ViewState["DonorID"]);
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtBarcode.Text = "";
            pnlDonorInfo.Visible = false;
            ViewState["DonorID"] = null;
            lblMessage.Visible = false;
            txtBarcode.Focus();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            string returnUrl = Request.QueryString["return"];
            if (!string.IsNullOrEmpty(returnUrl))
            {
                if (returnUrl == "schedule")
                    Response.Redirect("~/Reception/ScheduleDonation.aspx");
                else
                    Response.Redirect("~/Reception/ReceptionDashboard.aspx");
            }
            else
            {
                Response.Redirect("~/Reception/ReceptionDashboard.aspx");
            }
        }

        private int CalculateAge(DateTime birthDate)
        {
            int age = DateTime.Now.Year - birthDate.Year;
            if (DateTime.Now < birthDate.AddYears(age)) age--;
            return age;
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
