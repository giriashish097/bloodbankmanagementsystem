using System;
using System.Web.UI;

namespace bloodbankmanagementsystem.Reception
{
    public partial class ViewDonorBarcode : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!UserManager.IsUserLoggedIn())
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string barcode = Request.QueryString["barcode"];
                if (!string.IsNullOrEmpty(barcode))
                {
                    lblBarcode.Text = barcode;
                    GenerateBarcodeImage(barcode);
                }
                else
                {
                    Response.Redirect("~/Reception/ViewDonors.aspx");
                }
            }
        }

        private void GenerateBarcodeImage(string barcode)
        {
            try
            {
                string barcodeBase64 = BarcodeHelper.GenerateBarcodeImage(barcode);
                imgBarcode.ImageUrl = "data:image/png;base64," + barcodeBase64;
                imgBarcode.Visible = true;
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error generating barcode: " + ex.Message;
                lblMessage.CssClass = "alert alert-danger";
                lblMessage.Visible = true;
            }
        }

        protected void btnPrint_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "print", "window.print();", true);
        }

        protected void btnClose_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Reception/ViewDonors.aspx");
        }
    }
}
