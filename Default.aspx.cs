using System;
using System.Data;
using System.Web.UI;
using factorymanagment.Data;

namespace factorymanagment
{
    public partial class _Default : Page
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
                LoadDashboardKpis();
                LoadRecentOrders();
                LoadRecentAlerts();
            }
        }

        private void LoadDashboardKpis()
        {
            lblActiveMachines.Text = Convert.ToString(DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.Machines WHERE Status IN ('Running', 'Idle')"));

            lblProductionOrders.Text = Convert.ToString(DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.ProductionOrders WHERE Status IN ('Pending', 'InProgress')"));

            lblLowStockCount.Text = Convert.ToString(DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.Materials WHERE CurrentStock <= ReorderLevel"));

            lblActiveAlerts.Text = Convert.ToString(DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.SystemAlerts WHERE IsResolved = 0"));
        }

        private void LoadRecentOrders()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT TOP 5 OrderNumber, ProductName, TargetQuantity, CompletedQuantity, Status, DueDate
                FROM dbo.ProductionOrders
                ORDER BY CreatedAt DESC");

            rptRecentOrders.DataSource = dt;
            rptRecentOrders.DataBind();
        }

        private void LoadRecentAlerts()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT TOP 5 AlertType, Severity, Message, CreatedAt
                FROM dbo.SystemAlerts
                WHERE IsResolved = 0
                ORDER BY CreatedAt DESC");

            rptRecentAlerts.DataSource = dt;
            rptRecentAlerts.DataBind();
        }
    }
}
