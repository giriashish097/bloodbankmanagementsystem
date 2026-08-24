using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.LabTech
{
    public partial class TestResults : System.Web.UI.Page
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
                LoadTestResults();
                LoadStats();
            }
        }

        private void LoadTestResults()
        {
            try
            {
                string dateFilter = ddlDateFilter.SelectedValue;
                string status = ddlStatus.SelectedValue;
                string bloodGroup = ddlBloodGroup.SelectedValue;
                string search = txtSearch.Text.Trim();

                string query = @"SELECT bd.DonationID, bd.DonationDate, bd.TestedDate, bd.UnitsCollected,
                               bd.Status, bd.HIVTest, bd.HepBTest, bd.HepCTest, bd.SyphilisTest, bd.MalariaTest,
                               bd.Hemoglobin, bd.PlateletCount, bd.WBCCount, bd.BloodTemperature, bd.TestNotes,
                               d.FullName AS DonorName, d.DonorCode, bg.BloodGroup,
                               u.FullName AS TestedBy
                               FROM BloodDonations bd
                               INNER JOIN Donors d ON bd.DonorID = d.DonorID
                               INNER JOIN BloodGroups bg ON bd.BloodGroupID = bg.BloodGroupID
                               LEFT JOIN Users u ON bd.TestedBy = u.UserID
                               WHERE bd.Status IN ('Tested', 'Rejected')";

                if (dateFilter == "today")
                    query += " AND DATE(bd.TestedDate) = CURDATE()";
                else if (dateFilter == "yesterday")
                    query += " AND DATE(bd.TestedDate) = DATE_SUB(CURDATE(), INTERVAL 1 DAY)";
                else if (dateFilter == "week")
                    query += " AND YEARWEEK(bd.TestedDate) = YEARWEEK(CURDATE())";
                else if (dateFilter == "month")
                    query += " AND MONTH(bd.TestedDate) = MONTH(CURDATE()) AND YEAR(bd.TestedDate) = YEAR(CURDATE())";

                if (!string.IsNullOrEmpty(status))
                    query += " AND bd.Status = @Status";

                if (!string.IsNullOrEmpty(bloodGroup))
                    query += " AND bg.BloodGroup = @BloodGroup";

                if (!string.IsNullOrEmpty(search))
                    query += " AND (d.FullName LIKE @Search OR d.DonorCode LIKE @Search)";

                query += " ORDER BY bd.TestedDate DESC";

                MySql.Data.MySqlClient.MySqlParameter[] parameters = {
                    new MySql.Data.MySqlClient.MySqlParameter("@Status", status),
                    new MySql.Data.MySqlClient.MySqlParameter("@BloodGroup", bloodGroup),
                    new MySql.Data.MySqlClient.MySqlParameter("@Search", "%" + search + "%")
                };

                DataTable dt = DBHelper.ExecuteQuery(query, parameters);
                gvTestResults.DataSource = dt;
                gvTestResults.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading results: " + ex.Message, "danger");
            }
        }

        private void LoadStats()
        {
            try
            {
                string query = @"SELECT 
                               COUNT(CASE WHEN Status IN ('Tested', 'Rejected') THEN 1 END) AS TotalTested,
                               COUNT(CASE WHEN Status = 'Tested' THEN 1 END) AS Approved,
                               COUNT(CASE WHEN Status = 'Rejected' THEN 1 END) AS Rejected,
                               COUNT(CASE WHEN Status IN ('Tested', 'Rejected') AND DATE(TestedDate) = CURDATE() THEN 1 END) AS TestedToday
                               FROM BloodDonations";

                DataTable dt = DBHelper.ExecuteQuery(query);
                if (dt.Rows.Count > 0)
                {
                    lblTotalTested.Text = dt.Rows[0]["TotalTested"].ToString();
                    lblApproved.Text = dt.Rows[0]["Approved"].ToString();
                    lblRejected.Text = dt.Rows[0]["Rejected"].ToString();
                    lblTestedToday.Text = dt.Rows[0]["TestedToday"].ToString();
                }
            }
            catch { }
        }

        protected void ddlDateFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadTestResults();
        }

        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadTestResults();
        }

        protected void ddlBloodGroup_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadTestResults();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadTestResults();
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadTestResults();
            LoadStats();
        }

        protected void gvTestResults_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int donationId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ViewFull")
            {
                Response.Redirect("~/LabTech/TestReport.aspx?id=" + donationId);
            }
            else if (e.CommandName == "PrintReport")
            {
                Response.Redirect("~/LabTech/PrintTestReport.aspx?id=" + donationId);
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/LabTech/LabTechDashboard.aspx");
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            try
            {
                Response.Clear();
                Response.Buffer = true;
                Response.AddHeader("content-disposition", "attachment;filename=TestResults_" + DateTime.Now.ToString("yyyyMMdd") + ".xls");
                Response.Charset = "";
                Response.ContentType = "application/vnd.ms-excel";

                System.IO.StringWriter sw = new System.IO.StringWriter();
                System.Web.UI.HtmlTextWriter hw = new System.Web.UI.HtmlTextWriter(sw);

                gvTestResults.RenderControl(hw);

                Response.Output.Write(sw.ToString());
                Response.Flush();
                Response.End();
            }
            catch (Exception ex)
            {
                ShowMessage("Export error: " + ex.Message, "danger");
            }
        }

        public override void VerifyRenderingInServerForm(Control control)
        {
            // Required for export
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-" + type;
            lblMessage.Visible = true;
        }
    }
}
