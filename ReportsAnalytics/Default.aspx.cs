using System;
using System.Data;
using factorymanagment.Data;

namespace factorymanagment.ReportsAnalytics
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
                LoadSummaryMetrics();
                LoadProductionSummary();
            }
        }

        private void LoadSummaryMetrics()
        {
            lblTotalOrders.Text = Convert.ToString(DbHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.ProductionOrders"));
            lblCompletedOrders.Text = Convert.ToString(DbHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.ProductionOrders WHERE Status = 'Completed'"));
            lblAvgUtilization.Text = Convert.ToString(DbHelper.ExecuteScalar("SELECT ISNULL(CAST(AVG(UtilizationRate) AS DECIMAL(5,1)), 0) FROM dbo.Machines")) + "%";

            object passRate = DbHelper.ExecuteScalar(@"
                SELECT CASE WHEN SUM(SampleSize) > 0
                    THEN CAST(SUM(PassedCount) * 100.0 / SUM(SampleSize) AS DECIMAL(5,1))
                    ELSE 100.0 END
                FROM dbo.QualityInspections");
            lblQualityPassRate.Text = Convert.ToString(passRate) + "%";
        }

        private void LoadProductionSummary()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT Status, COUNT(*) AS OrderCount,
                       ISNULL(SUM(TargetQuantity), 0) AS TotalTarget,
                       ISNULL(SUM(CompletedQuantity), 0) AS TotalCompleted
                FROM dbo.ProductionOrders
                GROUP BY Status");

            rptProductionSummary.DataSource = dt;
            rptProductionSummary.DataBind();
        }
    }
}
