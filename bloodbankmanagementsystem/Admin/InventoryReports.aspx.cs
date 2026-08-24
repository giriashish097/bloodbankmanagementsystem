using System;
using System.Data;

namespace bloodbankmanagementsystem.Admin
{
    public partial class InventoryReports : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn() || !UserManager.HasRole("Admin"))
            {
                Response.Redirect("~/Login.aspx");
                return;
            }
        }

        protected void btnStockReport_Click(object sender, EventArgs e)
        {
            HideAllReports();
            LoadStockReport();
            pnlStockReport.Visible = true;
        }

        protected void btnDonationReport_Click(object sender, EventArgs e)
        {
            HideAllReports();
            LoadDonationReport();
            pnlDonationReport.Visible = true;
        }

        protected void btnRequestReport_Click(object sender, EventArgs e)
        {
            HideAllReports();
            LoadRequestReport();
            pnlRequestReport.Visible = true;
        }

        protected void btnExpiryReport_Click(object sender, EventArgs e)
        {
            HideAllReports();
            LoadExpiryReport();
            pnlExpiryReport.Visible = true;
        }

        private void HideAllReports()
        {
            pnlStockReport.Visible = false;
            pnlDonationReport.Visible = false;
            pnlRequestReport.Visible = false;
            pnlExpiryReport.Visible = false;
        }

        private void LoadStockReport()
        {
            try
            {
                string query = @"SELECT bg.BloodGroup, bi.UnitsAvailable, bi.LastUpdated
                               FROM BloodInventory bi
                               INNER JOIN BloodGroups bg ON bi.BloodGroupID = bg.BloodGroupID
                               ORDER BY bg.BloodGroup";

                DataTable dt = DBHelper.ExecuteQuery(query);
                gvStockReport.DataSource = dt;
                gvStockReport.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading stock report: " + ex.Message, "danger");
            }
        }

        private void LoadDonationReport()
        {
            try
            {
                string query = @"SELECT bd.DonationDate, d.FullName AS DonorName, bg.BloodGroup, 
                               bd.UnitsCollected, bd.Status
                               FROM BloodDonations bd
                               INNER JOIN Donors d ON bd.DonorID = d.DonorID
                               INNER JOIN BloodGroups bg ON bd.BloodGroupID = bg.BloodGroupID
                               WHERE bd.DonationDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
                               AND bd.IsActive = 1
                               ORDER BY bd.DonationDate DESC";

                DataTable dt = DBHelper.ExecuteQuery(query);
                gvDonationReport.DataSource = dt;
                gvDonationReport.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading donation report: " + ex.Message, "danger");
            }
        }

        private void LoadRequestReport()
        {
            try
            {
                string query = @"SELECT br.RequestDate, p.FullName AS PatientName, bg.BloodGroup,
                               br.UnitsRequired, br.Priority, br.Status
                               FROM BloodRequests br
                               INNER JOIN Patients p ON br.PatientID = p.PatientID
                               INNER JOIN BloodGroups bg ON br.BloodGroupID = bg.BloodGroupID
                               WHERE br.RequestDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
                               ORDER BY br.RequestDate DESC";

                DataTable dt = DBHelper.ExecuteQuery(query);
                gvRequestReport.DataSource = dt;
                gvRequestReport.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading request report: " + ex.Message, "danger");
            }
        }

        private void LoadExpiryReport()
        {
            try
            {
                string query = @"SELECT d.DonorCode, bg.BloodGroup, bd.DonationDate, bd.StorageLocation
                               FROM BloodDonations bd
                               INNER JOIN Donors d ON bd.DonorID = d.DonorID
                               INNER JOIN BloodGroups bg ON bd.BloodGroupID = bg.BloodGroupID
                               WHERE bd.Status = 'Stored' 
                               AND bd.IsActive = 1
                               AND DATEDIFF(CURDATE(), bd.DonationDate) > 35
                               ORDER BY bd.DonationDate ASC";

                DataTable dt = DBHelper.ExecuteQuery(query);
                gvExpiryReport.DataSource = dt;
                gvExpiryReport.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading expiry report: " + ex.Message, "danger");
            }
        }

        protected int GetStorageDays(object donationDate)
        {
            if (donationDate != null && donationDate != DBNull.Value)
            {
                DateTime donated = Convert.ToDateTime(donationDate);
                return (DateTime.Now - donated).Days;
            }
            return 0;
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
