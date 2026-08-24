using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Reception
{
    public partial class ScheduleDonation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Receptionist"))
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                txtAppointmentDate.Text = DateTime.Now.AddDays(1).ToString("yyyy-MM-dd");
                txtAppointmentTime.Text = "09:00";
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string search = txtSearchDonor.Text.Trim();
            if (string.IsNullOrEmpty(search))
            {
                ShowMessage("Please enter donor name or barcode", "warning");
                return;
            }

            try
            {
                DataTable dt = DonorManager.SearchDonors(search);
                if (dt.Rows.Count > 0)
                {
                    gvDonors.DataSource = dt;
                    gvDonors.DataBind();
                    pnlDonorList.Visible = true;
                    pnlDonorInfo.Visible = false;
                }
                else
                {
                    ShowMessage("No donors found", "warning");
                    pnlDonorList.Visible = false;
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "danger");
            }
        }

        protected void gvDonors_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SelectDonor")
            {
                int donorID = Convert.ToInt32(e.CommandArgument);
                LoadDonorDetails(donorID);
            }
        }

        private void LoadDonorDetails(int donorID)
        {
            try
            {
                string query = @"SELECT d.DonorID, d.FullName, bg.BloodGroup, d.Phone, d.LastDonationDate, d.IsEligible
                               FROM Donors d
                               INNER JOIN BloodGroups bg ON d.BloodGroupID = bg.BloodGroupID
                               WHERE d.DonorID = @DonorID";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@DonorID", donorID)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    ViewState["SelectedDonorID"] = donorID;
                    
                    lblDonorName.Text = row["FullName"].ToString();
                    lblBloodGroup.Text = row["BloodGroup"].ToString();
                    lblPhone.Text = row["Phone"].ToString();
                    lblLastDonation.Text = row["LastDonationDate"] == DBNull.Value ? "Never" : Convert.ToDateTime(row["LastDonationDate"]).ToString("yyyy-MM-dd");
                    
                    bool isEligible = Convert.ToBoolean(row["IsEligible"]);
                    lblEligibility.Text = isEligible ? "✓ Eligible" : "✗ Not Eligible (wait 90 days)";
                    lblEligibility.CssClass = isEligible ? "badge bg-success" : "badge bg-danger";

                    pnlDonorList.Visible = false;
                    pnlDonorInfo.Visible = true;
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading donor: " + ex.Message, "danger");
            }
        }

        protected void btnSchedule_Click(object sender, EventArgs e)
        {
            if (ViewState["SelectedDonorID"] == null)
            {
                ShowMessage("Please select a donor first", "warning");
                return;
            }

            if (string.IsNullOrEmpty(txtAppointmentDate.Text))
            {
                ShowMessage("Please select appointment date", "warning");
                return;
            }

            try
            {
                int donorID = Convert.ToInt32(ViewState["SelectedDonorID"]);
                DateTime appointmentDate = DateTime.Parse(txtAppointmentDate.Text + " " + txtAppointmentTime.Text);
                
                if (appointmentDate < DateTime.Now)
                {
                    ShowMessage("Appointment date cannot be in the past", "warning");
                    return;
                }

                int userId = UserManager.GetLoggedInUserId();
                int result = DonorManager.ScheduleAppointment(donorID, appointmentDate, txtNotes.Text, userId);

                if (result > 0)
                {
                    ShowMessage("✓ Appointment scheduled successfully!", "success");
                    ClearForm();
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error scheduling appointment: " + ex.Message, "danger");
            }
        }

        protected void btnScan_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ScanDonorBarcode.aspx?return=schedule");
        }

        protected void btnChangeDonor_Click(object sender, EventArgs e)
        {
            pnlDonorInfo.Visible = false;
            txtSearchDonor.Text = "";
            ViewState["SelectedDonorID"] = null;
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ReceptionDashboard.aspx");
        }

        private void ClearForm()
        {
            txtSearchDonor.Text = "";
            txtNotes.Text = "";
            txtAppointmentDate.Text = DateTime.Now.AddDays(1).ToString("yyyy-MM-dd");
            txtAppointmentTime.Text = "09:00";
            pnlDonorList.Visible = false;
            pnlDonorInfo.Visible = false;
            ViewState["SelectedDonorID"] = null;
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
