using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using factorymanagment.Data;

namespace factorymanagment.Machines
{
    public partial class DispatchTracking : System.Web.UI.Page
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
                LoadSkus();
                LoadDispatches();
            }
        }

        private void LoadSkus()
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT SkuCode, ProductName FROM dbo.FinishedGoods ORDER BY ProductName");
            ddlSkuCode.DataSource = dt;
            ddlSkuCode.DataTextField = "ProductName";
            ddlSkuCode.DataValueField = "SkuCode";
            ddlSkuCode.DataBind();
        }

        private void LoadDispatches()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT d.DispatchId, d.SkuCode, fg.ProductName, d.CustomerName, d.Destination,
                       d.DispatchedQuantity, d.DispatchDate, d.Status, d.TrackingNumber
                FROM dbo.DispatchRecords d
                INNER JOIN dbo.FinishedGoods fg ON d.SkuCode = fg.SkuCode
                ORDER BY d.DispatchDate DESC");

            rptDispatches.DataSource = dt;
            rptDispatches.DataBind();
        }

        protected void btnAddDispatch_Click(object sender, EventArgs e)
        {
            string dispatchId = txtDispatchId.Text.Trim();
            string skuCode = ddlSkuCode.SelectedValue;
            string customer = txtCustomerName.Text.Trim();
            string destination = txtDestination.Text.Trim();
            string tracking = txtTrackingNumber.Text.Trim();
            int qty;

            if (string.IsNullOrEmpty(dispatchId) || string.IsNullOrEmpty(skuCode) || string.IsNullOrEmpty(customer)
                || string.IsNullOrEmpty(destination) || !int.TryParse(txtQuantity.Text, out qty) || qty <= 0)
            {
                ShowAlert("Please provide valid dispatch details.", false);
                return;
            }

            object existing = DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.DispatchRecords WHERE DispatchId = @DispatchId",
                new SqlParameter("@DispatchId", dispatchId));

            if (Convert.ToInt32(existing) > 0)
            {
                ShowAlert("A dispatch record with this ID already exists.", false);
                return;
            }

            DbHelper.ExecuteNonQuery(@"
                INSERT INTO dbo.DispatchRecords (DispatchId, SkuCode, CustomerName, Destination, DispatchedQuantity, Status, TrackingNumber)
                VALUES (@DispatchId, @SkuCode, @CustomerName, @Destination, @DispatchedQuantity, 'In Transit', @TrackingNumber)",
                new SqlParameter("@DispatchId", dispatchId),
                new SqlParameter("@SkuCode", skuCode),
                new SqlParameter("@CustomerName", customer),
                new SqlParameter("@Destination", destination),
                new SqlParameter("@DispatchedQuantity", qty),
                new SqlParameter("@TrackingNumber", string.IsNullOrEmpty(tracking) ? (object)DBNull.Value : tracking));

            txtDispatchId.Text = "";
            txtCustomerName.Text = "";
            txtDestination.Text = "";
            txtQuantity.Text = "";
            txtTrackingNumber.Text = "";

            ShowAlert("Dispatch record created.", true);
            LoadDispatches();
        }

        protected void rptDispatches_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "UpdateStatus")
            {
                string dispatchId = e.CommandArgument.ToString();
                DropDownList ddlStatus = (DropDownList)e.Item.FindControl("ddlRowStatus");
                if (ddlStatus != null)
                {
                    DbHelper.ExecuteNonQuery(
                        "UPDATE dbo.DispatchRecords SET Status = @Status WHERE DispatchId = @DispatchId",
                        new SqlParameter("@Status", ddlStatus.SelectedValue),
                        new SqlParameter("@DispatchId", dispatchId));

                    ShowAlert("Dispatch status updated.", true);
                    LoadDispatches();
                }
            }
        }

        protected void rptDispatches_ItemDataBound(object sender, RepeaterItemEventArgs e)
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
