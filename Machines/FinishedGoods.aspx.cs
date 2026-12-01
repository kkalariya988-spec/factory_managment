using System;
using System.Data;
using System.Data.SqlClient;
using factorymanagment.Data;

namespace factorymanagment.Machines
{
    public partial class FinishedGoods : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Auth/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadFinishedGoods();
            }
        }

        private void LoadFinishedGoods()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT SkuCode, ProductName, BatchNumber, QuantityInStock, WarehouseLocation, ManufacturingDate
                FROM dbo.FinishedGoods
                ORDER BY CreatedAt DESC");

            rptFinishedGoods.DataSource = dt;
            rptFinishedGoods.DataBind();
        }

        protected void btnAddGood_Click(object sender, EventArgs e)
        {
            string sku = txtSkuCode.Text.Trim();
            string productName = txtProductName.Text.Trim();
            string batch = txtBatchNumber.Text.Trim();
            string location = txtWarehouseLocation.Text.Trim();
            int qty;

            if (string.IsNullOrEmpty(sku) || string.IsNullOrEmpty(productName) || string.IsNullOrEmpty(batch)
                || !int.TryParse(txtQuantity.Text, out qty) || qty < 0)
            {
                ShowAlert("Please provide valid SKU, Product Name, Batch Number, and Quantity.", false);
                return;
            }

            object existing = DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.FinishedGoods WHERE SkuCode = @SkuCode",
                new SqlParameter("@SkuCode", sku));

            if (Convert.ToInt32(existing) > 0)
            {
                ShowAlert("A finished good with this SKU Code already exists.", false);
                return;
            }

            DbHelper.ExecuteNonQuery(@"
                INSERT INTO dbo.FinishedGoods (SkuCode, ProductName, BatchNumber, QuantityInStock, WarehouseLocation)
                VALUES (@SkuCode, @ProductName, @BatchNumber, @QuantityInStock, @WarehouseLocation)",
                new SqlParameter("@SkuCode", sku),
                new SqlParameter("@ProductName", productName),
                new SqlParameter("@BatchNumber", batch),
                new SqlParameter("@QuantityInStock", qty),
                new SqlParameter("@WarehouseLocation", string.IsNullOrEmpty(location) ? (object)DBNull.Value : location));

            txtSkuCode.Text = "";
            txtProductName.Text = "";
            txtBatchNumber.Text = "";
            txtQuantity.Text = "";
            txtWarehouseLocation.Text = "";

            ShowAlert("Finished good added to inventory.", true);
            LoadFinishedGoods();
        }

        private void ShowAlert(string message, bool isSuccess)
        {
            pnlAlert.Visible = true;
            pnlAlert.CssClass = isSuccess ? "alert alert-success mb-3" : "alert alert-danger mb-3";
            lblAlert.Text = message;
        }
    }
}
