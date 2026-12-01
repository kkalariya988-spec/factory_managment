using System;
using System.Data;
using factorymanagment.Data;

namespace factorymanagment.Machines
{
    public partial class ProductionMonitoring : System.Web.UI.Page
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
                LoadMonitoringData();
            }
        }

        private void LoadMonitoringData()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT m.MachineId, m.MachineName, m.ProductionLine, m.Status, m.UtilizationRate,
                       COUNT(c.PlanId) AS ActiveJobs,
                       ISNULL(SUM(c.Quantity), 0) AS PlannedUnits
                FROM dbo.Machines m
                LEFT JOIN dbo.CNCPlans c ON m.MachineId = c.MachineId AND c.Status IN ('Not Started', 'In Progress')
                GROUP BY m.MachineId, m.MachineName, m.ProductionLine, m.Status, m.UtilizationRate
                ORDER BY m.UtilizationRate DESC");

            rptMonitoring.DataSource = dt;
            rptMonitoring.DataBind();
        }
    }
}
