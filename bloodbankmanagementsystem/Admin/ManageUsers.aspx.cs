using System;
using System.Data;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Admin
{
    public partial class ManageUsers : System.Web.UI.Page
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
                LoadUsers();
            }
        }

        private void LoadUsers()
        {
            try
            {
                string role = ddlRole.SelectedValue;
                string status = ddlStatus.SelectedValue;

                string query = @"SELECT u.UserID, u.Username, u.FullName, u.Email, u.Phone, 
                               r.RoleName, u.CreatedDate, u.LastLoginDate, u.IsActive
                               FROM Users u
                               INNER JOIN Roles r ON u.RoleID = r.RoleID
                               WHERE 1=1";

                if (!string.IsNullOrEmpty(role))
                {
                    query += " AND r.RoleName = @Role";
                }

                if (!string.IsNullOrEmpty(status))
                {
                    query += " AND u.IsActive = @Status";
                }

                query += " ORDER BY u.CreatedDate DESC";

                DataTable dt;
                if (!string.IsNullOrEmpty(role) && !string.IsNullOrEmpty(status))
                {
                    MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                        new MySql.Data.MySqlClient.MySqlParameter("@Role", role),
                        new MySql.Data.MySqlClient.MySqlParameter("@Status", status)
                    };
                    dt = DBHelper.ExecuteQuery(query, parameters);
                }
                else if (!string.IsNullOrEmpty(role))
                {
                    MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                        new MySql.Data.MySqlClient.MySqlParameter("@Role", role)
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
                else
                {
                    dt = DBHelper.ExecuteQuery(query);
                }

                gvUsers.DataSource = dt;
                gvUsers.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading users: " + ex.Message, "danger");
            }
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ToggleStatus")
            {
                int userId = Convert.ToInt32(e.CommandArgument);
                ToggleUserStatus(userId);
            }
        }

        private void ToggleUserStatus(int userId)
        {
            try
            {
                string query = "UPDATE Users SET IsActive = NOT IsActive WHERE UserID = @UserID";
                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@UserID", userId)
                };

                int result = DBHelper.ExecuteNonQuery(query, parameters);
                ShowMessage("User status updated successfully", "success");
                LoadUsers();
            }
            catch (Exception ex)
            {
                ShowMessage("Error updating user status: " + ex.Message, "danger");
            }
        }

        protected void ddlRole_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadUsers();
        }

        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadUsers();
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
