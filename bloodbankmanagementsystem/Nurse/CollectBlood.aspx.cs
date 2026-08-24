using System;
using System.Data;
using System.Web.UI;

namespace bloodbankmanagementsystem.Nurse
{
    public partial class CollectBlood : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Nurse"))
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                int donorId;
                if (int.TryParse(Request.QueryString["donorId"], out donorId))
                {
                    LoadDonorInfo(donorId);
                    txtCollectionDate.Text = DateTime.Now.ToString("yyyy-MM-ddTHH:mm");
                }
                else
                {
                    Response.Redirect("~/Nurse/ViewDonors.aspx");
                }
            }
        }

        private void LoadDonorInfo(int donorId)
        {
            try
            {
                string query = @"SELECT d.DonorID, d.DonorCode, d.FullName, d.DateOfBirth, d.Phone,
                               bg.BloodGroup, d.LastDonationDate, d.IsEligible
                               FROM Donors d
                               INNER JOIN BloodGroups bg ON d.BloodGroupID = bg.BloodGroupID
                               WHERE d.DonorID = @DonorID AND d.IsActive = 1";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@DonorID", donorId)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    ViewState["DonorID"] = donorId;
                    ViewState["BloodGroupID"] = GetBloodGroupID(row["BloodGroup"].ToString());

                    lblDonorName.Text = row["FullName"].ToString();
                    lblDonorCode.Text = row["DonorCode"].ToString();
                    lblBloodGroup.Text = row["BloodGroup"].ToString();
                    lblAge.Text = CalculateAge(Convert.ToDateTime(row["DateOfBirth"])).ToString() + " years";
                    lblPhone.Text = row["Phone"].ToString();
                    lblLastDonation.Text = row["LastDonationDate"] == DBNull.Value ? "Never" : Convert.ToDateTime(row["LastDonationDate"]).ToString("yyyy-MM-dd");

                    txtBagNumber.Text = row["DonorCode"].ToString() + "-" + DateTime.Now.ToString("yyyyMMdd");

                    bool isEligible = Convert.ToBoolean(row["IsEligible"]);
                    if (!isEligible)
                    {
                        pnlEligibilityWarning.Visible = true;
                    }
                }
                else
                {
                    ShowMessage("Donor not found", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "danger");
            }
        }

        protected void btnCollect_Click(object sender, EventArgs e)
        {
            if (!ValidateInput())
            {
                ShowMessage("Please fill all required fields", "warning");
                return;
            }

            try
            {
                int donorId = Convert.ToInt32(ViewState["DonorID"]);
                int bloodGroupId = Convert.ToInt32(ViewState["BloodGroupID"]);
                int userId = UserManager.GetLoggedInUserId();

                string query = @"INSERT INTO BloodDonations 
                               (DonorID, BloodGroupID, DonationDate, UnitsCollected, Status, CollectedBy)
                               VALUES (@DonorID, @BloodGroupID, @DonationDate, @Units, 'Collected', @CollectedBy)";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@DonorID", donorId),
                    new MySql.Data.MySqlClient.MySqlParameter("@BloodGroupID", bloodGroupId),
                    new MySql.Data.MySqlClient.MySqlParameter("@DonationDate", txtCollectionDate.Text),
                    new MySql.Data.MySqlClient.MySqlParameter("@Units", Convert.ToDecimal(ddlUnits.SelectedValue)),
                    new MySql.Data.MySqlClient.MySqlParameter("@CollectedBy", userId)
                };

                int result = DBHelper.ExecuteNonQuery(query, parameters);

                // Update donor's last donation date and eligibility
                UpdateDonorStatus(donorId);

                ShowMessage("Blood collection completed successfully!", "success");
                Response.Redirect("~/Nurse/ViewDonations.aspx");
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "danger");
            }
        }

        private void UpdateDonorStatus(int donorId)
        {
            string query = @"UPDATE Donors SET 
                           LastDonationDate = NOW(),
                           TotalDonations = TotalDonations + 1,
                           IsEligible = 0
                           WHERE DonorID = @DonorID";

            MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                new MySql.Data.MySqlClient.MySqlParameter("@DonorID", donorId)
            };

            DBHelper.ExecuteNonQuery(query, parameters);
        }

        private int GetBloodGroupID(string bloodGroup)
        {
            string query = "SELECT BloodGroupID FROM BloodGroups WHERE BloodGroup = @BloodGroup";
            MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                new MySql.Data.MySqlClient.MySqlParameter("@BloodGroup", bloodGroup)
            };

            object result = DBHelper.ExecuteScalar(query, parameters);
            return result != null ? Convert.ToInt32(result) : 1;
        }

        private bool ValidateInput()
        {
            return !string.IsNullOrEmpty(txtWeight.Text) &&
                   !string.IsNullOrEmpty(txtBloodPressure.Text) &&
                   !string.IsNullOrEmpty(txtPulse.Text) &&
                   !string.IsNullOrEmpty(txtTemperature.Text);
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Nurse/ViewDonors.aspx");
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
