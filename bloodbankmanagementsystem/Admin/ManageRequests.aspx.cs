using System;
using System.Data;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Admin
{
    public partial class ManageRequests : System.Web.UI.Page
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
                LoadRequests();
            }
        }

        private void LoadRequests()
        {
            try
            {
                string status = ddlStatus.SelectedValue;
                string priority = ddlPriority.SelectedValue;

                string query = @"SELECT br.RequestID, br.RequestDate, p.FullName AS PatientName, 
                               bg.BloodGroup, br.UnitsRequired, bi.UnitsAvailable AS AvailableUnits,
                               br.Priority, br.RequiredBy, u.FullName AS DoctorName, br.Status, br.Reason
                               FROM BloodRequests br
                               INNER JOIN Patients p ON br.PatientID = p.PatientID
                               INNER JOIN BloodGroups bg ON br.BloodGroupID = bg.BloodGroupID
                               INNER JOIN Users u ON br.RequestedBy = u.UserID
                               LEFT JOIN BloodInventory bi ON br.BloodGroupID = bi.BloodGroupID
                               WHERE 1=1";

                if (!string.IsNullOrEmpty(status))
                {
                    query += " AND br.Status = @Status";
                }

                if (!string.IsNullOrEmpty(priority))
                {
                    query += " AND br.Priority = @Priority";
                }

                query += " ORDER BY br.Priority DESC, br.RequestDate ASC";

                DataTable dt;
                if (!string.IsNullOrEmpty(status) && !string.IsNullOrEmpty(priority))
                {
                    MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                        new MySql.Data.MySqlClient.MySqlParameter("@Status", status),
                        new MySql.Data.MySqlClient.MySqlParameter("@Priority", priority)
                    };
                    dt = DBHelper.ExecuteQuery(query, parameters);
                }
                else if (!string.IsNullOrEmpty(status))
                {
                    MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                        new MySql.Data.MySqlClient.MySqlParameter("@Status", status)
                    };
                    dt = DBHelper.ExecuteQuery(query, parameters);
                }
                else if (!string.IsNullOrEmpty(priority))
                {
                    MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                        new MySql.Data.MySqlClient.MySqlParameter("@Priority", priority)
                    };
                    dt = DBHelper.ExecuteQuery(query, parameters);
                }
                else
                {
                    dt = DBHelper.ExecuteQuery(query);
                }

                gvRequests.DataSource = dt;
                gvRequests.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading requests: " + ex.Message, "danger");
            }
        }

        protected void gvRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int requestId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ViewDetails")
            {
                LoadRequestDetails(requestId);
            }
            else if (e.CommandName == "ApproveRequest")
            {
                ApproveRequest(requestId);
            }
            else if (e.CommandName == "RejectRequest")
            {
                RejectRequest(requestId);
            }
        }

        private void LoadRequestDetails(int requestId)
        {
            try
            {
                string query = @"SELECT br.RequestID, br.RequestDate, p.FullName AS PatientName, 
                               bg.BloodGroup, br.UnitsRequired, bi.UnitsAvailable AS AvailableUnits,
                               br.Priority, br.RequiredBy, u.FullName AS DoctorName, br.Status, br.Reason
                               FROM BloodRequests br
                               INNER JOIN Patients p ON br.PatientID = p.PatientID
                               INNER JOIN BloodGroups bg ON br.BloodGroupID = bg.BloodGroupID
                               INNER JOIN Users u ON br.RequestedBy = u.UserID
                               LEFT JOIN BloodInventory bi ON br.BloodGroupID = bi.BloodGroupID
                               WHERE br.RequestID = @RequestID";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@RequestID", requestId)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    lblRequestID.Text = row["RequestID"].ToString();
                    lblPatient.Text = row["PatientName"].ToString();
                    lblBloodGroup.Text = row["BloodGroup"].ToString();
                    lblUnits.Text = row["UnitsRequired"].ToString();
                    lblAvailable.Text = row["AvailableUnits"].ToString();
                    lblPriority.Text = row["Priority"].ToString();
                    lblStatus.Text = row["Status"].ToString();
                    lblRequiredBy.Text = Convert.ToDateTime(row["RequiredBy"]).ToString("dd-MMM-yyyy");
                    lblDoctor.Text = row["DoctorName"].ToString();
                    lblRequestDate.Text = Convert.ToDateTime(row["RequestDate"]).ToString("dd-MMM-yyyy HH:mm");
                    lblReason.Text = row["Reason"].ToString();

                    pnlDetails.Visible = true;
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading details: " + ex.Message, "danger");
            }
        }

        private void ApproveRequest(int requestId)
        {
            try
            {
                string query = "UPDATE BloodRequests SET Status = 'Approved' WHERE RequestID = @RequestID";
                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@RequestID", requestId)
                };

                int result = DBHelper.ExecuteNonQuery(query, parameters);
                ShowMessage("Request approved successfully", "success");
                LoadRequests();
                pnlDetails.Visible = false;
            }
            catch (Exception ex)
            {
                ShowMessage("Error approving request: " + ex.Message, "danger");
            }
        }

        private void RejectRequest(int requestId)
        {
            try
            {
                string query = "UPDATE BloodRequests SET Status = 'Rejected' WHERE RequestID = @RequestID";
                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@RequestID", requestId)
                };

                int result = DBHelper.ExecuteNonQuery(query, parameters);
                ShowMessage("Request rejected", "warning");
                LoadRequests();
                pnlDetails.Visible = false;
            }
            catch (Exception ex)
            {
                ShowMessage("Error rejecting request: " + ex.Message, "danger");
            }
        }

        protected string GetStatusColor(string status)
        {
            switch (status)
            {
                case "Pending": return "warning";
                case "Approved": return "info";
                case "Fulfilled": return "success";
                case "Rejected": return "danger";
                default: return "secondary";
            }
        }

        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadRequests();
        }

        protected void ddlPriority_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadRequests();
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
