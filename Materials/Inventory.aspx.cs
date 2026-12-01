using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using factorymanagment.Data;

namespace factorymanagment.Materials
{
    public partial class Inventory : System.Web.UI.Page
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
                LoadInventory();
            }
        }

        private void LoadInventory()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT MaterialId, ItemCode, MaterialName, Category, CurrentStock, MinimumStockLevel, ReorderLevel, UnitOfMeasure
                FROM dbo.Materials
                ORDER BY (CASE WHEN CurrentStock <= ReorderLevel THEN 0 ELSE 1 END), MaterialName");

            rptInventory.DataSource = dt;
            rptInventory.DataBind();
        }

        protected void rptInventory_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "UpdateStock")
            {
                int materialId = Convert.ToInt32(e.CommandArgument);
                TextBox txtStock = (TextBox)e.Item.FindControl("txtRowStock");
                int newStock;
                if (txtStock != null && int.TryParse(txtStock.Text, out newStock) && newStock >= 0)
                {
                    DbHelper.ExecuteNonQuery(
                        "UPDATE dbo.Materials SET CurrentStock = @Stock WHERE MaterialId = @MaterialId",
                        new SqlParameter("@Stock", newStock),
                        new SqlParameter("@MaterialId", materialId));

                    pnlAlert.Visible = true;
                    lblAlert.Text = "Stock level updated.";
                    LoadInventory();
                }
            }
        }
    }
}
