using System;
using System.Data;
using System.Web.UI;

namespace bloodbankmanagementsystem.LabTech
{
    public partial class UpdateInventory : System.Web.UI.Page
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
                    CalculateExpiryDate();
                }
                else
                {
                    Response.Redirect("~/LabTech/TestResults.aspx");
                }
            }
        }

        private void LoadDonationInfo(int donationId)
        {
            try
            {
                string query = @"SELECT bd.DonationID, bd.DonationDate, bd.UnitsCollected, bd.Status,
                               d.FullName AS DonorName, d.DonorCode, bg.BloodGroup
                               FROM BloodDonations bd
                               INNER JOIN Donors d ON bd.DonorID = d.DonorID
                               INNER JOIN BloodGroups bg ON bd.BloodGroupID = bg.BloodGroupID
                               WHERE bd.DonationID = @DonationID AND bd.Status = 'Tested'";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@DonationID", donationId)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    ViewState["DonationID"] = donationId;
                    ViewState["DonationDate"] = row["DonationDate"];

                    lblDonationID.Text = donationId.ToString();
                    lblDonorName.Text = row["DonorName"].ToString();
                    lblBloodGroup.Text = row["BloodGroup"].ToString();
                    lblDonationDate.Text = Convert.ToDateTime(row["DonationDate"]).ToString("yyyy-MM-dd HH:mm");
                    lblUnits.Text = row["UnitsCollected"].ToString();
                    lblTestStatus.Text = "APPROVED";
                    lblTestStatus.CssClass = "badge bg-success";

                    txtBagNumber.Text = row["DonorCode"].ToString();
                }
                else
                {
                    ShowMessage("Donation not found or not yet tested", "danger");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "danger");
            }
        }

        private void CalculateExpiryDate()
        {
            if (ViewState["DonationDate"] != null)
            {
                DateTime donationDate = Convert.ToDateTime(ViewState["DonationDate"]);
                DateTime expiryDate = donationDate.AddDays(35); // Blood shelf life is 35 days
                txtExpiryDate.Text = expiryDate.ToString("yyyy-MM-dd");
            }
        }

        protected void chkSeparateComponents_CheckedChanged(object sender, EventArgs e)
        {
            pnlComponents.Visible = chkSeparateComponents.Checked;
        }

        protected void btnAddToInventory_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlLocation.SelectedValue))
            {
                ShowMessage("Please select storage location", "warning");
                return;
            }

            try
            {
                int donationId = Convert.ToInt32(ViewState["DonationID"]);
                int userId = UserManager.GetLoggedInUserId();

                // Update BloodDonations table
                string updateQuery = @"UPDATE BloodDonations SET 
                                     Status = 'Stored',
                                     StorageLocation = @Location,
                                     ExpiryDate = @ExpiryDate
                                     WHERE DonationID = @DonationID";

                MySql.Data.MySqlClient.MySqlParameter[] updateParams = {
                    new MySql.Data.MySqlClient.MySqlParameter("@Location", ddlLocation.SelectedValue + (string.IsNullOrEmpty(txtShelf.Text) ? "" : " - " + txtShelf.Text)),
                    new MySql.Data.MySqlClient.MySqlParameter("@ExpiryDate", txtExpiryDate.Text),
                    new MySql.Data.MySqlClient.MySqlParameter("@DonationID", donationId)
                };

                int result = DBHelper.ExecuteNonQuery(updateQuery, updateParams);

                // Add to BloodInventory table
                string inventoryQuery = @"INSERT INTO BloodInventory 
                                        (DonationID, StorageLocation, StorageTemperature, BagNumber, 
                                         ExpiryDate, Status, AddedBy, Notes)
                                        VALUES (@DonationID, @Location, @Temperature, @BagNumber, 
                                                @ExpiryDate, 'Available', @AddedBy, @Notes)";

                MySql.Data.MySqlClient.MySqlParameter[] invParams = {
                    new MySql.Data.MySqlClient.MySqlParameter("@DonationID", donationId),
                    new MySql.Data.MySqlClient.MySqlParameter("@Location", ddlLocation.SelectedValue + (string.IsNullOrEmpty(txtShelf.Text) ? "" : " - " + txtShelf.Text)),
                    new MySql.Data.MySqlClient.MySqlParameter("@Temperature", string.IsNullOrEmpty(txtTemperature.Text) ? (object)DBNull.Value : Convert.ToDecimal(txtTemperature.Text)),
                    new MySql.Data.MySqlClient.MySqlParameter("@BagNumber", txtBagNumber.Text),
                    new MySql.Data.MySqlClient.MySqlParameter("@ExpiryDate", txtExpiryDate.Text),
                    new MySql.Data.MySqlClient.MySqlParameter("@AddedBy", userId),
                    new MySql.Data.MySqlClient.MySqlParameter("@Notes", txtNotes.Text ?? (object)DBNull.Value)
                };

                DBHelper.ExecuteNonQuery(inventoryQuery, invParams);

                // Handle component separation if checked
                if (chkSeparateComponents.Checked)
                {
                    SaveComponents(donationId);
                }

                ShowMessage("Blood added to inventory successfully!", "success");
                Response.Redirect("~/LabTech/TestResults.aspx");
            }
            catch (Exception ex)
            {
                ShowMessage("Error adding to inventory: " + ex.Message, "danger");
            }
        }

        private void SaveComponents(int donationId)
        {
            try
            {
                if (!string.IsNullOrEmpty(txtRBC.Text) && Convert.ToDecimal(txtRBC.Text) > 0)
                {
                    SaveComponent(donationId, "Red Blood Cells", Convert.ToDecimal(txtRBC.Text));
                }
                if (!string.IsNullOrEmpty(txtPlasma.Text) && Convert.ToDecimal(txtPlasma.Text) > 0)
                {
                    SaveComponent(donationId, "Plasma", Convert.ToDecimal(txtPlasma.Text));
                }
                if (!string.IsNullOrEmpty(txtPlatelets.Text) && Convert.ToDecimal(txtPlatelets.Text) > 0)
                {
                    SaveComponent(donationId, "Platelets", Convert.ToDecimal(txtPlatelets.Text));
                }
            }
            catch { }
        }

        private void SaveComponent(int donationId, string componentType, decimal units)
        {
            string query = @"INSERT INTO DonationComponents 
                           (DonationID, ComponentType, UnitsAvailable, Status)
                           VALUES (@DonationID, @Type, @Units, 'Available')";

            MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                new MySql.Data.MySqlClient.MySqlParameter("@DonationID", donationId),
                new MySql.Data.MySqlClient.MySqlParameter("@Type", componentType),
                new MySql.Data.MySqlClient.MySqlParameter("@Units", units)
            };

            DBHelper.ExecuteNonQuery(query, parameters);
        }

        protected void btnCancel_Click(object sender, EventArgs e)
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
