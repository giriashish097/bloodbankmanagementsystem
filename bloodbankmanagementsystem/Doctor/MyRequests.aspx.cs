using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Doctor
{
    public partial class MyRequests : System.Web.UI.Page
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
                LoadRequests();
            }
        }

        private void LoadRequests()
        {
            try
            {
                int userId = UserManager.GetLoggedInUserId();
                string statusFilter = ddlStatusFilter.SelectedValue;
                string priorityFilter = ddlPriorityFilter.SelectedValue;

                string query = @"SELECT br.RequestID, br.RequestDate, p.FullName AS PatientName, 
                               bg.BloodGroup, br.UnitsRequired, br.Priority, br.RequiredBy, br.Status, br.Notes
                               FROM BloodRequests br
                               INNER JOIN Patients p ON br.PatientID = p.PatientID
                               INNER JOIN BloodGroups bg ON br.BloodGroupID = bg.BloodGroupID
                               WHERE br.RequestedBy = @UserID";

                if (!string.IsNullOrEmpty(statusFilter))
                {
                    query += " AND br.Status = @Status";
                }

                if (!string.IsNullOrEmpty(priorityFilter))
                {
                    query += " AND br.Priority = @Priority";
                }

                query += " ORDER BY br.RequestDate DESC";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = string.IsNullOrEmpty(statusFilter) && string.IsNullOrEmpty(priorityFilter)
                    ? new[] { new MySql.Data.MySqlClient.MySqlParameter("@UserID", userId) }
                    : !string.IsNullOrEmpty(statusFilter) && !string.IsNullOrEmpty(priorityFilter)
                        ? new[] {
                            new MySql.Data.MySqlClient.MySqlParameter("@UserID", userId),
                            new MySql.Data.MySqlClient.MySqlParameter("@Status", statusFilter),
                            new MySql.Data.MySqlClient.MySqlParameter("@Priority", priorityFilter)
                        }
                        : !string.IsNullOrEmpty(statusFilter)
                            ? new[] {
                                new MySql.Data.MySqlClient.MySqlParameter("@UserID", userId),
                                new MySql.Data.MySqlClient.MySqlParameter("@Status", statusFilter)
                            }
                            : new[] {
                                new MySql.Data.MySqlClient.MySqlParameter("@UserID", userId),
                                new MySql.Data.MySqlClient.MySqlParameter("@Priority", priorityFilter)
                            };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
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
            if (e.CommandName == "ViewDetails")
            {
                int requestId = Convert.ToInt32(e.CommandArgument);
                LoadRequestDetails(requestId);
            }
        }

        private void LoadRequestDetails(int requestId)
        {
            try
            {
                string query = @"SELECT br.RequestID, br.RequestDate, p.FullName AS PatientName, 
                               bg.BloodGroup, br.UnitsRequired, br.Priority, br.RequiredBy, br.Status, br.Reason, br.Notes
                               FROM BloodRequests br
                               INNER JOIN Patients p ON br.PatientID = p.PatientID
                               INNER JOIN BloodGroups bg ON br.BloodGroupID = bg.BloodGroupID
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
                    lblPriority.Text = row["Priority"].ToString();
                    lblStatus.Text = row["Status"].ToString();
                    lblRequiredBy.Text = Convert.ToDateTime(row["RequiredBy"]).ToString("dd-MMM-yyyy");
                    lblRequestDate.Text = Convert.ToDateTime(row["RequestDate"]).ToString("dd-MMM-yyyy HH:mm");
                    lblReason.Text = row["Reason"].ToString();

                    if (!string.IsNullOrEmpty(row["Notes"].ToString()))
                    {
                        lblNotes.Text = row["Notes"].ToString();
                        pnlNotes.Visible = true;
                    }
                    else
                    {
                        pnlNotes.Visible = false;
                    }

                    pnlDetails.Visible = true;
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading details: " + ex.Message, "danger");
            }
        }

        protected string GetStatusClass(string status)
        {
            switch (status)
            {
                case "Pending": return "badge bg-warning";
                case "Approved": return "badge bg-info";
                case "Fulfilled": return "badge bg-success";
                case "Rejected": return "badge bg-danger";
                default: return "badge bg-secondary";
            }
        }

        protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadRequests();
        }

        protected void ddlPriorityFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadRequests();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Doctor/DoctorDashboard.aspx");
        }

        protected void btnNewRequest_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Doctor/RequestBlood.aspx");
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
