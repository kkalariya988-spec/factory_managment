using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using factorymanagment.Data;

namespace factorymanagment.Production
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
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT OrderNumber, ProductName, TargetQuantity, CompletedQuantity, Status, DueDate
                FROM dbo.ProductionOrders
                ORDER BY CreatedAt DESC");

            rptOrders.DataSource = dt;
            rptOrders.DataBind();
        }

        protected void btnAddOrder_Click(object sender, EventArgs e)
        {
            string orderNumber = txtOrderNumber.Text.Trim();
            string productName = txtProductName.Text.Trim();
            int targetQty;
            DateTime dueDate;

            if (string.IsNullOrEmpty(orderNumber) || string.IsNullOrEmpty(productName)
                || !int.TryParse(txtTargetQty.Text, out targetQty) || targetQty <= 0
                || !DateTime.TryParse(txtDueDate.Text, out dueDate))
            {
                ShowAlert("Please provide valid Order Number, Product Name, Target Quantity, and Due Date.", false);
                return;
            }

            object existing = DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.ProductionOrders WHERE OrderNumber = @OrderNumber",
                new SqlParameter("@OrderNumber", orderNumber));

            if (Convert.ToInt32(existing) > 0)
            {
                ShowAlert("A Production Order with this Order Number already exists.", false);
                return;
            }

            DbHelper.ExecuteNonQuery(@"
                INSERT INTO dbo.ProductionOrders (OrderNumber, ProductName, TargetQuantity, CompletedQuantity, Status, DueDate)
                VALUES (@OrderNumber, @ProductName, @TargetQuantity, 0, 'Pending', @DueDate)",
                new SqlParameter("@OrderNumber", orderNumber),
                new SqlParameter("@ProductName", productName),
                new SqlParameter("@TargetQuantity", targetQty),
                new SqlParameter("@DueDate", dueDate));

            txtOrderNumber.Text = "";
            txtProductName.Text = "";
            txtTargetQty.Text = "";
            txtDueDate.Text = "";

            ShowAlert("Production order created.", true);
            LoadOrders();
        }

        protected void rptOrders_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "UpdateOrder")
            {
                string orderNumber = e.CommandArgument.ToString();
                DropDownList ddlStatus = (DropDownList)e.Item.FindControl("ddlRowStatus");
                TextBox txtCompleted = (TextBox)e.Item.FindControl("txtRowCompleted");

                int completed;
                if (ddlStatus != null && txtCompleted != null && int.TryParse(txtCompleted.Text, out completed) && completed >= 0)
                {
                    DbHelper.ExecuteNonQuery(
                        "UPDATE dbo.ProductionOrders SET Status = @Status, CompletedQuantity = @Completed WHERE OrderNumber = @OrderNumber",
                        new SqlParameter("@Status", ddlStatus.SelectedValue),
                        new SqlParameter("@Completed", completed),
                        new SqlParameter("@OrderNumber", orderNumber));

                    ShowAlert("Production order updated.", true);
                    LoadOrders();
                }
            }
        }

        protected void rptOrders_ItemDataBound(object sender, RepeaterItemEventArgs e)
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
