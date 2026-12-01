using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using factorymanagment.Data;

namespace factorymanagment.Machines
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
                LoadMachines();
            }
        }

        private void LoadMetrics()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT
                    COUNT(*) AS TotalMachines,
                    SUM(CASE WHEN Status = 'Online' THEN 1 ELSE 0 END) AS OnlineMachines,
                    SUM(CASE WHEN Status = 'Maintenance' THEN 1 ELSE 0 END) AS MaintenanceMachines,
                    SUM(CASE WHEN Status IN ('Stopped', 'Offline') THEN 1 ELSE 0 END) AS OfflineMachines
                FROM dbo.Machines");

            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                lblTotalMachines.Text = r["TotalMachines"].ToString();
                lblOnlineMachines.Text = r["OnlineMachines"].ToString();
                lblMaintenanceMachines.Text = r["MaintenanceMachines"].ToString();
                lblOfflineMachines.Text = r["OfflineMachines"].ToString();
            }
        }

        private void LoadMachines()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT MachineId, MachineName, MachineType, ProductionLine, Area, Status, UtilizationRate
                FROM dbo.Machines
                ORDER BY CreatedAt DESC");

            rptMachines.DataSource = dt;
            rptMachines.DataBind();
        }

        protected void rptMachines_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "UpdateStatus")
            {
                string machineId = e.CommandArgument.ToString();
                DropDownList ddlStatus = (DropDownList)e.Item.FindControl("ddlRowStatus");
                if (ddlStatus != null)
                {
                    DbHelper.ExecuteNonQuery(
                        "UPDATE dbo.Machines SET Status = @Status WHERE MachineId = @MachineId",
                        new SqlParameter("@Status", ddlStatus.SelectedValue),
                        new SqlParameter("@MachineId", machineId));

                    pnlAlert.Visible = true;
                    lblAlert.Text = "Machine status updated.";
                    LoadMetrics();
                    LoadMachines();
                }
            }
        }

        protected void rptMachines_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                DataRowView row = (DataRowView)e.Item.DataItem;
                DropDownList ddlStatus = (DropDownList)e.Item.FindControl("ddlRowStatus");
                if (ddlStatus != null)
                {
                    string status = row["Status"].ToString();
                    if (ddlStatus.Items.FindByValue(status) != null)
                    {
                        ddlStatus.SelectedValue = status;
                    }
                }
            }
        }
    }
}
