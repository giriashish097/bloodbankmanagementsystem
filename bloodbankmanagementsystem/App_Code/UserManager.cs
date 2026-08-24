using System;
using System.Data;
using MySql.Data.MySqlClient;
using System.Web;
using System.Web.Security;

namespace bloodbankmanagementsystem
{
    /// <summary>
    /// User authentication and management
    /// </summary>
    public class UserManager
    {
        /// <summary>
        /// Authenticate user credentials
        /// </summary>
        public static UserInfo AuthenticateUser(string username, string password)
        {
            try
            {
                string query = @"SELECT u.UserID, u.Username, u.FullName, u.Email, u.Phone, 
                               u.RoleID, r.RoleName, u.IsActive
                               FROM Users u
                               INNER JOIN Roles r ON u.RoleID = r.RoleID
                               WHERE u.Username = @Username AND u.Password = @Password AND u.IsActive = 1";

                MySqlParameter[] parameters = {
                    new MySqlParameter("@Username", username),
                    new MySqlParameter("@Password", password)
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    
                    // Update last login date
                    UpdateLastLogin(Convert.ToInt32(row["UserID"]));

                    return new UserInfo
                    {
                        UserID = Convert.ToInt32(row["UserID"]),
                        Username = row["Username"].ToString(),
                        FullName = row["FullName"].ToString(),
                        Email = row["Email"].ToString(),
                        Phone = row["Phone"].ToString(),
                        RoleID = Convert.ToInt32(row["RoleID"]),
                        RoleName = row["RoleName"].ToString(),
                        IsActive = Convert.ToBoolean(row["IsActive"])
                    };
                }
                return null;
            }
            catch (Exception ex)
            {
                throw new Exception("Authentication Error: " + ex.Message);
            }
        }

        /// <summary>
        /// Update last login date
        /// </summary>
        private static void UpdateLastLogin(int userID)
        {
            try
            {
                string query = "UPDATE Users SET LastLoginDate = NOW() WHERE UserID = @UserID";
                MySqlParameter[] parameters = {
                    new MySqlParameter("@UserID", userID)
                };
                DBHelper.ExecuteNonQuery(query, parameters);
            }
            catch { }
        }

        /// <summary>
        /// Create user session
        /// </summary>
        public static void CreateUserSession(UserInfo user)
        {
            HttpContext.Current.Session["UserID"] = user.UserID;
            HttpContext.Current.Session["Username"] = user.Username;
            HttpContext.Current.Session["FullName"] = user.FullName;
            HttpContext.Current.Session["Email"] = user.Email;
            HttpContext.Current.Session["RoleID"] = user.RoleID;
            HttpContext.Current.Session["RoleName"] = user.RoleName;

            // Create Forms Authentication ticket
            FormsAuthentication.SetAuthCookie(user.Username, false);
        }

        /// <summary>
        /// Get current logged in user
        /// </summary>
        public static UserInfo GetCurrentUser()
        {
            if (HttpContext.Current.Session["UserID"] != null)
            {
                return new UserInfo
                {
                    UserID = Convert.ToInt32(HttpContext.Current.Session["UserID"]),
                    Username = HttpContext.Current.Session["Username"].ToString(),
                    FullName = HttpContext.Current.Session["FullName"].ToString(),
                    Email = HttpContext.Current.Session["Email"].ToString(),
                    RoleID = Convert.ToInt32(HttpContext.Current.Session["RoleID"]),
                    RoleName = HttpContext.Current.Session["RoleName"].ToString()
                };
            }
            return null;
        }

        /// <summary>
        /// Check if user is logged in
        /// </summary>
        public static bool IsUserLoggedIn()
        {
            return HttpContext.Current.Session["UserID"] != null;
        }

        /// <summary>
        /// Logout user
        /// </summary>
        public static void LogoutUser()
        {
            HttpContext.Current.Session.Clear();
            HttpContext.Current.Session.Abandon();
            FormsAuthentication.SignOut();
        }

        /// <summary>
        /// Check if user has specific role
        /// </summary>
        public static bool HasRole(string roleName)
        {
            if (HttpContext.Current.Session["RoleName"] != null)
            {
                return HttpContext.Current.Session["RoleName"].ToString().Equals(roleName, StringComparison.OrdinalIgnoreCase);
            }
            return false;
        }

        /// <summary>
        /// Get logged in user ID
        /// </summary>
        public static int GetLoggedInUserId()
        {
            if (HttpContext.Current.Session["UserID"] != null)
            {
                return Convert.ToInt32(HttpContext.Current.Session["UserID"]);
            }
            return 0;
        }

        /// <summary>
        /// Get all users
        /// </summary>
        public static DataTable GetAllUsers()
        {
            string query = @"SELECT u.UserID, u.Username, u.FullName, u.Email, u.Phone, 
                           r.RoleName, u.IsActive, u.CreatedDate, u.LastLoginDate
                           FROM Users u
                           INNER JOIN Roles r ON u.RoleID = r.RoleID
                           ORDER BY u.CreatedDate DESC";
            return DBHelper.ExecuteQuery(query);
        }

        /// <summary>
        /// Get all roles
        /// </summary>
        public static DataTable GetAllRoles()
        {
            string query = "SELECT RoleID, RoleName, Description FROM Roles WHERE IsActive = 1 ORDER BY RoleName";
            return DBHelper.ExecuteQuery(query);
        }
    }

    /// <summary>
    /// User information class
    /// </summary>
    public class UserInfo
    {
        public int UserID { get; set; }
        public string Username { get; set; }
        public string FullName { get; set; }
        public string Email { get; set; }
        public string Phone { get; set; }
        public int RoleID { get; set; }
        public string RoleName { get; set; }
        public bool IsActive { get; set; }
    }
}
