using System;
using System.Data;
using System.Web.UI;

namespace bloodbankmanagementsystem.Reception
{
    public partial class DonorDetails : System.Web.UI.Page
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
                int donorId;
                if (int.TryParse(Request.QueryString["id"], out donorId))
                {
                    LoadDonorDetails(donorId);
                    LoadDonationHistory(donorId);
                }
                else
                {
                    Response.Redirect("~/Reception/ViewDonors.aspx");
                }
            }
        }

        private void LoadDonorDetails(int donorId)
        {
            try
            {
                string query = @"SELECT d.*, bg.BloodGroup 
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
                    lblBloodGroup.Text = row["BloodGroup"].ToString();
                    lblGender.Text = row["Gender"].ToString();
                    lblDOB.Text = Convert.ToDateTime(row["DateOfBirth"]).ToString("yyyy-MM-dd");
                    lblAge.Text = CalculateAge(Convert.ToDateTime(row["DateOfBirth"])).ToString() + " years";
                    lblPhone.Text = row["Phone"].ToString();
                    lblEmail.Text = row["Email"].ToString();
                    lblAddress.Text = row["Address"].ToString() + ", " + row["City"].ToString() + ", " + row["State"].ToString() + " " + row["ZipCode"].ToString();
                    lblIDProof.Text = row["IDProofType"].ToString() + ": " + row["IDProofNumber"].ToString();
                    lblMedicalConditions.Text = string.IsNullOrEmpty(row["MedicalConditions"].ToString()) ? "None" : row["MedicalConditions"].ToString();
                    lblRegisteredDate.Text = Convert.ToDateTime(row["RegisteredDate"]).ToString("yyyy-MM-dd");
                    lblLastDonation.Text = row["LastDonationDate"] == DBNull.Value ? "Never" : Convert.ToDateTime(row["LastDonationDate"]).ToString("yyyy-MM-dd");
                    lblTotalDonations.Text = row["TotalDonations"].ToString();
                    
                    bool isEligible = Convert.ToBoolean(row["IsEligible"]);
                    lblEligibility.Text = isEligible ? "Eligible" : "Not Eligible";
                    lblEligibility.CssClass = isEligible ? "badge bg-success" : "badge bg-danger";
                    
                    bool isActive = Convert.ToBoolean(row["IsActive"]);
                    lblStatus.Text = isActive ? "Active" : "Inactive";
                    lblStatus.CssClass = isActive ? "badge bg-success" : "badge bg-secondary";

                    ViewState["DonorID"] = donorId;
                    ViewState["Barcode"] = row["DonorCode"].ToString();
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

        private void LoadDonationHistory(int donorId)
        {
            try
            {
                DataTable dt = DonorManager.GetDonorHistory(donorId);
                gvHistory.DataSource = dt;
                gvHistory.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading history: " + ex.Message, "danger");
            }
        }

        protected void btnSchedule_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ScheduleDonation.aspx?donorId=" + ViewState["DonorID"]);
        }

        protected void btnViewBarcode_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ViewDonorBarcode.aspx?barcode=" + ViewState["Barcode"]);
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/EditDonor.aspx?id=" + ViewState["DonorID"]);
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ViewDonors.aspx");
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
