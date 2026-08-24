using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Reception
{
    public partial class ViewSchedule : System.Web.UI.Page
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
                LoadAppointments();
                LoadStats();
            }
        }

        private void LoadAppointments()
        {
            try
            {
                string dateFilter = ddlDateFilter.SelectedValue;
                string status = ddlStatus.SelectedValue;
                string search = txtSearch.Text.Trim();

                string query = @"SELECT a.AppointmentID, a.AppointmentDate, d.FullName AS DonorName, d.Phone,
                               bg.BloodGroup, a.Status, a.Notes, u.FullName AS ScheduledBy
                               FROM Appointments a
                               INNER JOIN Donors d ON a.DonorID = d.DonorID
                               INNER JOIN BloodGroups bg ON d.BloodGroupID = bg.BloodGroupID
                               LEFT JOIN Users u ON a.ScheduledBy = u.UserID
                               WHERE 1=1";

                if (dateFilter == "today")
                    query += " AND DATE(a.AppointmentDate) = CURDATE()";
                else if (dateFilter == "tomorrow")
                    query += " AND DATE(a.AppointmentDate) = DATE_ADD(CURDATE(), INTERVAL 1 DAY)";
                else if (dateFilter == "week")
                    query += " AND YEARWEEK(a.AppointmentDate) = YEARWEEK(CURDATE())";
                else if (dateFilter == "month")
                    query += " AND MONTH(a.AppointmentDate) = MONTH(CURDATE()) AND YEAR(a.AppointmentDate) = YEAR(CURDATE())";

                if (!string.IsNullOrEmpty(status))
                    query += " AND a.Status = @Status";

                if (!string.IsNullOrEmpty(search))
                    query += " AND (d.FullName LIKE @Search OR d.Phone LIKE @Search)";

                query += " ORDER BY a.AppointmentDate ASC";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@Status", status),
                    new MySql.Data.MySqlClient.MySqlParameter("@Search", "%" + search + "%")
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                gvAppointments.DataSource = dt;
                gvAppointments.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading appointments: " + ex.Message, "danger");
            }
        }

        private void LoadStats()
        {
            try
            {
                string query = @"SELECT 
                               COUNT(CASE WHEN DATE(AppointmentDate) = CURDATE() THEN 1 END) AS TodayCount,
                               COUNT(CASE WHEN Status = 'Scheduled' THEN 1 END) AS PendingCount,
                               COUNT(CASE WHEN Status = 'Confirmed' THEN 1 END) AS ConfirmedCount
                               FROM Appointments WHERE Status != 'Cancelled'";

                DataTable dt = DBHelper.ExecuteQuery(query);
                if (dt.Rows.Count > 0)
                {
                    lblTodayCount.Text = dt.Rows[0]["TodayCount"].ToString();
                    lblPendingCount.Text = dt.Rows[0]["PendingCount"].ToString();
                    lblConfirmedCount.Text = dt.Rows[0]["ConfirmedCount"].ToString();
                }
            }
            catch { }
        }

        protected void ddlDateFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadAppointments();
        }

        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadAppointments();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadAppointments();
        }

        protected void gvAppointments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int appointmentId = Convert.ToInt32(e.CommandArgument);

            try
            {
                if (e.CommandName == "Confirm")
                {
                    UpdateAppointmentStatus(appointmentId, "Confirmed");
                    ShowMessage("Appointment confirmed", "success");
                }
                else if (e.CommandName == "CancelAppt")
                {
                    UpdateAppointmentStatus(appointmentId, "Cancelled");
                    ShowMessage("Appointment cancelled", "info");
                }
                else if (e.CommandName == "Complete")
                {
                    UpdateAppointmentStatus(appointmentId, "Completed");
                    ShowMessage("Appointment marked as completed", "success");
                }

                LoadAppointments();
                LoadStats();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "danger");
            }
        }

        private void UpdateAppointmentStatus(int appointmentId, string status)
        {
            string query = "UPDATE Appointments SET Status = @Status WHERE AppointmentID = @ID";
            MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                new MySql.Data.MySqlClient.MySqlParameter("@Status", status),
                new MySql.Data.MySqlClient.MySqlParameter("@ID", appointmentId)
            };
            DBHelper.ExecuteNonQuery(query, parameters);
        }

        protected void btnScheduleNew_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ScheduleDonation.aspx");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ReceptionDashboard.aspx");
        }

        protected string GetStatusClass(string status)
        {
            switch (status)
            {
                case "Scheduled": return "warning";
                case "Confirmed": return "info";
                case "Completed": return "success";
                case "Cancelled": return "secondary";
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
