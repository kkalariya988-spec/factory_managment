using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using factorymanagment.Data;

namespace factorymanagment.CNCPlanning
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
                LoadDropdowns();
                LoadPlans();
            }
        }

        private void LoadDropdowns()
        {
            DataTable machines = DbHelper.ExecuteQuery("SELECT MachineId, MachineName FROM dbo.Machines ORDER BY MachineName");
            ddlMachine.DataSource = machines;
            ddlMachine.DataTextField = "MachineName";
            ddlMachine.DataValueField = "MachineId";
            ddlMachine.DataBind();

            DataTable materials = DbHelper.ExecuteQuery("SELECT MaterialId, MaterialName FROM dbo.Materials ORDER BY MaterialName");
            ddlMaterial.DataSource = materials;
            ddlMaterial.DataTextField = "MaterialName";
            ddlMaterial.DataValueField = "MaterialId";
            ddlMaterial.DataBind();
            ddlMaterial.Items.Insert(0, new ListItem("-- None --", ""));
        }

        private void LoadPlans()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT p.PlanId, p.PartJobName, m.MachineName, mat.MaterialName,
                       p.Quantity, p.StartDate, p.DueDate, p.Status, p.ProgressPercentage
                FROM dbo.CNCPlans p
                INNER JOIN dbo.Machines m ON p.MachineId = m.MachineId
                LEFT JOIN dbo.Materials mat ON p.MaterialId = mat.MaterialId
                ORDER BY p.CreatedAt DESC");

            rptPlans.DataSource = dt;
            rptPlans.DataBind();
        }

        protected void btnAddPlan_Click(object sender, EventArgs e)
        {
            string planId = txtPlanId.Text.Trim();
            string jobName = txtPartJobName.Text.Trim();
            string machineId = ddlMachine.SelectedValue;
            string materialIdStr = ddlMaterial.SelectedValue;
            int quantity;
            DateTime startDate, dueDate;

            if (string.IsNullOrEmpty(planId) || string.IsNullOrEmpty(jobName) || string.IsNullOrEmpty(machineId)
                || !int.TryParse(txtQuantity.Text, out quantity) || quantity <= 0
                || !DateTime.TryParse(txtStartDate.Text, out startDate)
                || !DateTime.TryParse(txtDueDate.Text, out dueDate))
            {
                ShowAlert("Please fill in all required fields with valid values.", false);
                return;
            }

            object existing = DbHelper.ExecuteScalar("SELECT COUNT(*) FROM dbo.CNCPlans WHERE PlanId = @PlanId",
                new SqlParameter("@PlanId", planId));
            if (Convert.ToInt32(existing) > 0)
            {
                ShowAlert("A CNC Plan with this Plan ID already exists.", false);
                return;
            }

            DbHelper.ExecuteNonQuery(@"
                INSERT INTO dbo.CNCPlans (PlanId, PartJobName, MachineId, MaterialId, Quantity, StartDate, DueDate, Status, ProgressPercentage)
                VALUES (@PlanId, @PartJobName, @MachineId, @MaterialId, @Quantity, @StartDate, @DueDate, 'Not Started', 0)",
                new SqlParameter("@PlanId", planId),
                new SqlParameter("@PartJobName", jobName),
                new SqlParameter("@MachineId", machineId),
                new SqlParameter("@MaterialId", string.IsNullOrEmpty(materialIdStr) ? (object)DBNull.Value : Convert.ToInt32(materialIdStr)),
                new SqlParameter("@Quantity", quantity),
                new SqlParameter("@StartDate", startDate),
                new SqlParameter("@DueDate", dueDate));

            txtPlanId.Text = "";
            txtPartJobName.Text = "";
            txtQuantity.Text = "";
            txtStartDate.Text = "";
            txtDueDate.Text = "";

            ShowAlert("CNC Plan created successfully.", true);
            LoadPlans();
        }

        protected void rptPlans_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "UpdateStatus")
            {
                string planId = e.CommandArgument.ToString();
                DropDownList ddlStatus = (DropDownList)e.Item.FindControl("ddlRowStatus");
                if (ddlStatus != null)
                {
                    string status = ddlStatus.SelectedValue;
                    int progress = status == "Completed" ? 100 : (status == "In Progress" ? 50 : 0);

                    DbHelper.ExecuteNonQuery(
                        "UPDATE dbo.CNCPlans SET Status = @Status, ProgressPercentage = @Progress WHERE PlanId = @PlanId",
                        new SqlParameter("@Status", status),
                        new SqlParameter("@Progress", progress),
                        new SqlParameter("@PlanId", planId));

                    ShowAlert("Plan status updated.", true);
                    LoadPlans();
                }
            }
        }

        protected void rptPlans_ItemDataBound(object sender, RepeaterItemEventArgs e)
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

        private void ShowAlert(string message, bool isSuccess)
        {
            pnlAlert.Visible = true;
            pnlAlert.CssClass = isSuccess ? "alert alert-success mb-3" : "alert alert-danger mb-3";
            lblAlert.Text = message;
        }
    }
}
