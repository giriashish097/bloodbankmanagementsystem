using System;
using System.Data;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Admin
{
    public partial class IssueBlood : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Admin"))
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadApprovedRequests();
            }
        }

        private void LoadApprovedRequests()
        {
            try
            {
                string query = @"SELECT br.RequestID, br.RequestDate, p.FullName AS PatientName, p.PatientCode,
                               bg.BloodGroup, br.UnitsRequired, bi.UnitsAvailable,
                               br.Priority, br.RequiredBy, u.FullName AS DoctorName
                               FROM BloodRequests br
                               INNER JOIN Patients p ON br.PatientID = p.PatientID
                               INNER JOIN BloodGroups bg ON br.BloodGroupID = bg.BloodGroupID
                               INNER JOIN Users u ON br.RequestedBy = u.UserID
                               LEFT JOIN BloodInventory bi ON br.BloodGroupID = bi.BloodGroupID
                               WHERE br.Status = 'Approved'
                               ORDER BY br.Priority DESC, br.RequiredBy ASC";

                DataTable dt = DBHelper.ExecuteQuery(query);
                gvApprovedRequests.DataSource = dt;
                gvApprovedRequests.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading approved requests: " + ex.Message, "danger");
            }
        }

        protected void gvApprovedRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "IssueBlood")
            {
                int requestId = Convert.ToInt32(e.CommandArgument);
                IssueBloodForRequest(requestId);
            }
        }

        private void IssueBloodForRequest(int requestId)
        {
            try
            {
                // Get request details
                string query1 = @"SELECT BloodGroupID, UnitsRequired FROM BloodRequests WHERE RequestID = @RequestID";
                MySql.Data.MySqlClient.MySqlParameter[] param1 = {
                    new MySql.Data.MySqlClient.MySqlParameter("@RequestID", requestId)
                };

                DataTable dt = DBHelper.ExecuteQuery(query1, param1);
                if (dt.Rows.Count == 0)
                {
                    ShowMessage("Request not found", "danger");
                    return;
                }

                int bloodGroupId = Convert.ToInt32(dt.Rows[0]["BloodGroupID"]);
                decimal unitsRequired = Convert.ToDecimal(dt.Rows[0]["UnitsRequired"]);

                // Check if enough blood is available
                string query2 = @"SELECT UnitsAvailable FROM BloodInventory WHERE BloodGroupID = @BloodGroupID";
                MySql.Data.MySqlClient.MySqlParameter[] param2 = {
                    new MySql.Data.MySqlClient.MySqlParameter("@BloodGroupID", bloodGroupId)
                };

                DataTable dt2 = DBHelper.ExecuteQuery(query2, param2);
                if (dt2.Rows.Count == 0 || Convert.ToDecimal(dt2.Rows[0]["UnitsAvailable"]) < unitsRequired)
                {
                    ShowMessage("Not enough blood units available in inventory", "danger");
                    return;
                }

                // Update inventory
                string query3 = @"UPDATE BloodInventory 
                                SET UnitsAvailable = UnitsAvailable - @Units,
                                    LastUpdated = NOW()
                                WHERE BloodGroupID = @BloodGroupID";

                MySql.Data.MySqlClient.MySqlParameter[] param3 = {
                    new MySql.Data.MySqlClient.MySqlParameter("@Units", unitsRequired),
                    new MySql.Data.MySqlClient.MySqlParameter("@BloodGroupID", bloodGroupId)
                };

                DBHelper.ExecuteNonQuery(query3, param3);

                // Update blood donation status
                string query4 = @"UPDATE BloodDonations 
                                SET Status = 'Issued' 
                                WHERE BloodGroupID = @BloodGroupID 
                                AND Status = 'Stored' 
                                AND IsActive = 1
                                ORDER BY DonationDate ASC
                                LIMIT @Limit";

                MySql.Data.MySqlClient.MySqlParameter[] param4 = {
                    new MySql.Data.MySqlClient.MySqlParameter("@BloodGroupID", bloodGroupId),
                    new MySql.Data.MySqlClient.MySqlParameter("@Limit", (int)Math.Ceiling(unitsRequired))
                };

                DBHelper.ExecuteNonQuery(query4, param4);

                // Update request status to Fulfilled
                string query5 = @"UPDATE BloodRequests 
                                SET Status = 'Fulfilled',
                                    FulfilledDate = NOW()
                                WHERE RequestID = @RequestID";

                MySql.Data.MySqlClient.MySqlParameter[] param5 = {
                    new MySql.Data.MySqlClient.MySqlParameter("@RequestID", requestId)
                };

                DBHelper.ExecuteNonQuery(query5, param5);

                ShowMessage($"Blood issued successfully! {unitsRequired} units delivered.", "success");
                LoadApprovedRequests();
            }
            catch (Exception ex)
            {
                ShowMessage("Error issuing blood: " + ex.Message, "danger");
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/AdminDashboard.aspx");
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
