using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bloodbankmanagementsystem.Reception
{
    public partial class ViewDonors : System.Web.UI.Page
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
                LoadDonors();
            }
        }

        private void LoadDonors(string barcode = "", string name = "", string bloodGroup = "")
        {
            try
            {
                DataTable dt = DonorManager.SearchDonors(barcode, name, bloodGroup);
                gvDonors.DataSource = dt;
                gvDonors.DataBind();
                lblTotalCount.Text = dt.Rows.Count.ToString();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading donors: " + ex.Message, "danger");
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadDonors(txtSearchBarcode.Text.Trim(), txtSearchName.Text.Trim(), ddlBloodGroup.SelectedValue);
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearchBarcode.Text = "";
            txtSearchName.Text = "";
            ddlBloodGroup.SelectedIndex = 0;
            LoadDonors();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ReceptionDashboard.aspx");
        }

        protected void btnScanBarcode_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ScanDonorBarcode.aspx");
        }

        protected void gvDonors_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewDonor")
            {
                int donorId = Convert.ToInt32(e.CommandArgument);
                Response.Redirect("~/Reception/DonorDetails.aspx?id=" + donorId);
            }
            else if (e.CommandName == "ViewBarcode")
            {
                string barcode = e.CommandArgument.ToString();
                Response.Redirect("~/Reception/ViewDonorBarcode.aspx?barcode=" + barcode);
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
