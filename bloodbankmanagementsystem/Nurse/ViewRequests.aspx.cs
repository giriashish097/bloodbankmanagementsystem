using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Nurse
{
    public partial class ViewRequests : System.Web.UI.Page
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
                LoadRequests();
                LoadStats();
            }
        }

        private void LoadRequests()
        {
            try
            {
                string status = ddlStatus.SelectedValue;
                string priority = ddlPriority.SelectedValue;
                string bloodGroup = ddlBloodGroup.SelectedValue;
                string search = txtSearch.Text.Trim();

                string query = @"SELECT br.RequestID, br.RequestDate, p.FullName AS PatientName,
                               bg.BloodGroup, br.UnitsRequired, br.Priority, br.Reason,
                               br.RequiredBy, br.Status, u.FullName AS RequestedBy
                               FROM BloodRequests br
                               INNER JOIN Patients p ON br.PatientID = p.PatientID
                               INNER JOIN BloodGroups bg ON br.BloodGroupID = bg.BloodGroupID
                               LEFT JOIN Users u ON br.RequestedBy = u.UserID
                               WHERE 1=1";

                if (!string.IsNullOrEmpty(status))
                    query += " AND br.Status = @Status";

                if (!string.IsNullOrEmpty(priority))
                    query += " AND br.Priority = @Priority";

                if (!string.IsNullOrEmpty(bloodGroup))
                    query += " AND bg.BloodGroup = @BloodGroup";

                if (!string.IsNullOrEmpty(search))
                    query += " AND p.FullName LIKE @Search";

                query += " ORDER BY br.Priority DESC, br.RequestDate DESC";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@Status", status),
                    new MySql.Data.MySqlClient.MySqlParameter("@Priority", priority),
                    new MySql.Data.MySqlClient.MySqlParameter("@BloodGroup", bloodGroup),
                    new MySql.Data.MySqlClient.MySqlParameter("@Search", "%" + search + "%")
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

        private void LoadStats()
        {
            try
            {
                string query = @"SELECT 
                               COUNT(*) AS TotalRequests,
                               COUNT(CASE WHEN Status = 'Pending' THEN 1 END) AS Pending,
                               COUNT(CASE WHEN Priority = 'Urgent' AND Status != 'Fulfilled' THEN 1 END) AS Urgent,
                               COUNT(CASE WHEN Status = 'Fulfilled' THEN 1 END) AS Fulfilled
                               FROM BloodRequests";

                DataTable dt = DBHelper.ExecuteQuery(query);
                if (dt.Rows.Count > 0)
                {
                    lblTotalRequests.Text = dt.Rows[0]["TotalRequests"].ToString();
                    lblPending.Text = dt.Rows[0]["Pending"].ToString();
                    lblUrgent.Text = dt.Rows[0]["Urgent"].ToString();
                    lblFulfilled.Text = dt.Rows[0]["Fulfilled"].ToString();
                }
            }
            catch { }
        }

        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadRequests();
        }

        protected void ddlPriority_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadRequests();
        }

        protected void ddlBloodGroup_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadRequests();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadRequests();
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadRequests();
            LoadStats();
        }

        protected void gvRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int requestId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ViewDetails")
            {
                Response.Redirect("~/Nurse/RequestDetails.aspx?id=" + requestId);
            }
            else if (e.CommandName == "Fulfill")
            {
                Response.Redirect("~/Nurse/FulfillRequest.aspx?id=" + requestId);
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Nurse/NurseDashboard.aspx");
        }

        protected string GetPriorityColor(string priority)
        {
            switch (priority)
            {
                case "Urgent": return "danger";
                case "High": return "warning";
                case "Normal": return "info";
                default: return "secondary";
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

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
