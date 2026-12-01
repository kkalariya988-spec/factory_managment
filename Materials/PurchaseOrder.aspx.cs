using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using factorymanagment.Data;

namespace factorymanagment.Materials
{
    public partial class PurchaseOrder : System.Web.UI.Page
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
                LoadSuppliers();
                LoadPurchaseOrders();
            }
        }

        private void LoadSuppliers()
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT SupplierId, SupplierName FROM dbo.Suppliers ORDER BY SupplierName");
            ddlSupplier.DataSource = dt;
            ddlSupplier.DataTextField = "SupplierName";
            ddlSupplier.DataValueField = "SupplierId";
            ddlSupplier.DataBind();
        }

        private void LoadPurchaseOrders()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT po.OrderNumber, s.SupplierName, po.OrderDate, po.ExpectedDeliveryDate, po.Status, po.TotalAmount
                FROM dbo.PurchaseOrders po
                INNER JOIN dbo.Suppliers s ON po.SupplierId = s.SupplierId
                ORDER BY po.OrderDate DESC");

            rptOrders.DataSource = dt;
            rptOrders.DataBind();
        }

        protected void btnAddOrder_Click(object sender, EventArgs e)
        {
            string orderNumber = txtOrderNumber.Text.Trim();
            string supplierIdStr = ddlSupplier.SelectedValue;
            decimal totalAmount;
            DateTime expectedDate;

            if (string.IsNullOrEmpty(orderNumber) || string.IsNullOrEmpty(supplierIdStr)
                || !decimal.TryParse(txtTotalAmount.Text, out totalAmount) || totalAmount < 0)
            {
                ShowAlert("Please provide a valid Order Number, Supplier, and Total Amount.", false);
                return;
            }

            object existing = DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.PurchaseOrders WHERE OrderNumber = @OrderNumber",
                new SqlParameter("@OrderNumber", orderNumber));

            if (Convert.ToInt32(existing) > 0)
            {
                ShowAlert("A Purchase Order with this Order Number already exists.", false);
                return;
            }

            bool hasDate = DateTime.TryParse(txtExpectedDate.Text, out expectedDate);

            DbHelper.ExecuteNonQuery(@"
                INSERT INTO dbo.PurchaseOrders (OrderNumber, SupplierId, ExpectedDeliveryDate, Status, TotalAmount)
                VALUES (@OrderNumber, @SupplierId, @ExpectedDate, 'Pending', @TotalAmount)",
                new SqlParameter("@OrderNumber", orderNumber),
                new SqlParameter("@SupplierId", Convert.ToInt32(supplierIdStr)),
                new SqlParameter("@ExpectedDate", hasDate ? (object)expectedDate : DBNull.Value),
                new SqlParameter("@TotalAmount", totalAmount));

            txtOrderNumber.Text = "";
            txtTotalAmount.Text = "";
            txtExpectedDate.Text = "";

            ShowAlert("Purchase Order created.", true);
            LoadPurchaseOrders();
        }

        protected void rptOrders_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "UpdateStatus")
            {
                string orderNumber = e.CommandArgument.ToString();
                DropDownList ddlStatus = (DropDownList)e.Item.FindControl("ddlRowStatus");
                if (ddlStatus != null)
                {
                    DbHelper.ExecuteNonQuery(
                        "UPDATE dbo.PurchaseOrders SET Status = @Status WHERE OrderNumber = @OrderNumber",
                        new SqlParameter("@Status", ddlStatus.SelectedValue),
                        new SqlParameter("@OrderNumber", orderNumber));

                    ShowAlert("Purchase Order status updated.", true);
                    LoadPurchaseOrders();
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
