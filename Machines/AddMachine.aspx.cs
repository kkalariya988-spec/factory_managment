using System;
using System.Data.SqlClient;
using factorymanagment.Data;

namespace factorymanagment.Machines
{
    public partial class AddMachine : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Auth/Login.aspx");
            }
        }

        protected void btnSaveMachine_Click(object sender, EventArgs e)
        {
            string machineId = txtMachineId.Text.Trim();
            string machineName = txtMachineName.Text.Trim();
            string machineType = ddlMachineType.SelectedValue;
            string productionLine = txtProductionLine.Text.Trim();
            string area = txtArea.Text.Trim();
            string brand = txtBrand.Text.Trim();
            string model = txtModel.Text.Trim();
            string status = ddlStatus.SelectedValue;

            if (string.IsNullOrEmpty(machineId) || string.IsNullOrEmpty(machineName) || string.IsNullOrEmpty(productionLine))
            {
                ShowAlert("Machine ID, Machine Name, and Production Line are required.", false);
                return;
            }

            object existing = DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.Machines WHERE MachineId = @MachineId",
                new SqlParameter("@MachineId", machineId));

            if (Convert.ToInt32(existing) > 0)
            {
                ShowAlert("A machine with this Machine ID already exists.", false);
                return;
            }

            DbHelper.ExecuteNonQuery(@"
                INSERT INTO dbo.Machines (MachineId, MachineName, Model, MachineType, Brand, ProductionLine, Area, Status)
                VALUES (@MachineId, @MachineName, @Model, @MachineType, @Brand, @ProductionLine, @Area, @Status)",
                new SqlParameter("@MachineId", machineId),
                new SqlParameter("@MachineName", machineName),
                new SqlParameter("@Model", string.IsNullOrEmpty(model) ? (object)DBNull.Value : model),
                new SqlParameter("@MachineType", machineType),
                new SqlParameter("@Brand", string.IsNullOrEmpty(brand) ? (object)DBNull.Value : brand),
                new SqlParameter("@ProductionLine", productionLine),
                new SqlParameter("@Area", string.IsNullOrEmpty(area) ? (object)DBNull.Value : area),
                new SqlParameter("@Status", status));

            Response.Redirect("~/Machines/Default.aspx");
        }

        private void ShowAlert(string message, bool isSuccess)
        {
            pnlAlert.Visible = true;
            pnlAlert.CssClass = isSuccess ? "alert alert-success mb-3" : "alert alert-danger mb-3";
            lblAlert.Text = message;
        }
    }
}
