using System;
using System.Data.SqlClient;
using factorymanagment.Data;

namespace factorymanagment.Materials
{
    public partial class Add : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Auth/Login.aspx");
            }
        }

        protected void btnSaveMaterial_Click(object sender, EventArgs e)
        {
            string itemCode = txtItemCode.Text.Trim();
            string name = txtMaterialName.Text.Trim();
            string category = ddlCategory.SelectedValue;
            string unit = ddlUnit.SelectedValue;
            int stock, minStock, reorder;
            decimal price;

            if (string.IsNullOrEmpty(itemCode) || string.IsNullOrEmpty(name)
                || !int.TryParse(txtCurrentStock.Text, out stock) || stock < 0
                || !int.TryParse(txtMinStock.Text, out minStock) || minStock < 0
                || !int.TryParse(txtReorderLevel.Text, out reorder) || reorder < 0
                || !decimal.TryParse(txtUnitPrice.Text, out price) || price < 0)
            {
                ShowAlert("Please fill in all required fields with valid numbers.", false);
                return;
            }

            object existing = DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.Materials WHERE ItemCode = @ItemCode",
                new SqlParameter("@ItemCode", itemCode));

            if (Convert.ToInt32(existing) > 0)
            {
                ShowAlert("A material with this Item Code already exists.", false);
                return;
            }

            DbHelper.ExecuteNonQuery(@"
                INSERT INTO dbo.Materials (ItemCode, MaterialName, Category, CurrentStock, MinimumStockLevel, ReorderLevel, UnitOfMeasure, UnitPrice)
                VALUES (@ItemCode, @MaterialName, @Category, @CurrentStock, @MinimumStockLevel, @ReorderLevel, @UnitOfMeasure, @UnitPrice)",
                new SqlParameter("@ItemCode", itemCode),
                new SqlParameter("@MaterialName", name),
                new SqlParameter("@Category", category),
                new SqlParameter("@CurrentStock", stock),
                new SqlParameter("@MinimumStockLevel", minStock),
                new SqlParameter("@ReorderLevel", reorder),
                new SqlParameter("@UnitOfMeasure", unit),
                new SqlParameter("@UnitPrice", price));

            Response.Redirect("~/Materials/Default.aspx");
        }

        private void ShowAlert(string message, bool isSuccess)
        {
            pnlAlert.Visible = true;
            pnlAlert.CssClass = isSuccess ? "alert alert-success mb-3" : "alert alert-danger mb-3";
            lblAlert.Text = message;
        }
    }
}
