using System;
using System.Data;
using factorymanagment.Data;

namespace factorymanagment.Materials
{
    public partial class Default : System.Web.UI.Page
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
                LoadMetrics();
                LoadMaterials();
            }
        }

        private void LoadMetrics()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT
                    COUNT(*) AS TotalMaterials,
                    SUM(CASE WHEN CurrentStock <= ReorderLevel THEN 1 ELSE 0 END) AS LowStockCount,
                    ISNULL(SUM(CurrentStock * UnitPrice), 0) AS TotalValue
                FROM dbo.Materials");

            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                lblTotalMaterials.Text = r["TotalMaterials"].ToString();
                lblLowStockCount.Text = r["LowStockCount"].ToString();
                lblTotalValue.Text = Convert.ToDecimal(r["TotalValue"]).ToString("N2");
            }
        }

        private void LoadMaterials()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT ItemCode, MaterialName, Category, CurrentStock, ReorderLevel, UnitOfMeasure, UnitPrice
                FROM dbo.Materials
                ORDER BY CreatedAt DESC");

            rptMaterials.DataSource = dt;
            rptMaterials.DataBind();
        }
    }
}
