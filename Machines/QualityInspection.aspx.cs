using System;
using System.Data;
using System.Data.SqlClient;
using factorymanagment.Data;

namespace factorymanagment.Machines
{
    public partial class QualityInspection : System.Web.UI.Page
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
                LoadInspections();
            }
        }

        private void LoadOrders()
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT OrderNumber, ProductName FROM dbo.ProductionOrders ORDER BY CreatedAt DESC");
            ddlOrderNumber.DataSource = dt;
            ddlOrderNumber.DataTextField = "OrderNumber";
            ddlOrderNumber.DataValueField = "OrderNumber";
            ddlOrderNumber.DataBind();
        }

        private void LoadInspections()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT q.InspectionId, q.ProductionOrderNumber, q.InspectionDate, q.SampleSize,
                       q.PassedCount, q.DefectCount, q.Result, q.Remarks, u.FullName AS InspectorName
                FROM dbo.QualityInspections q
                LEFT JOIN dbo.Users u ON q.InspectorId = u.UserId
                ORDER BY q.InspectionDate DESC");

            rptInspections.DataSource = dt;
            rptInspections.DataBind();
        }

        protected void btnAddInspection_Click(object sender, EventArgs e)
        {
            string inspectionId = txtInspectionId.Text.Trim();
            string orderNumber = ddlOrderNumber.SelectedValue;
            int sampleSize, passedCount, defectCount;

            if (string.IsNullOrEmpty(inspectionId) || string.IsNullOrEmpty(orderNumber)
                || !int.TryParse(txtSampleSize.Text, out sampleSize) || sampleSize <= 0
                || !int.TryParse(txtPassedCount.Text, out passedCount) || passedCount < 0
                || !int.TryParse(txtDefectCount.Text, out defectCount) || defectCount < 0)
            {
                ShowAlert("Please provide valid inspection details.", false);
                return;
            }

            object existing = DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.QualityInspections WHERE InspectionId = @InspectionId",
                new SqlParameter("@InspectionId", inspectionId));

            if (Convert.ToInt32(existing) > 0)
            {
                ShowAlert("An inspection with this ID already exists.", false);
                return;
            }

            int inspectorId = Convert.ToInt32(Session["UserId"]);
            DbHelper.ExecuteNonQuery(@"
                INSERT INTO dbo.QualityInspections (InspectionId, ProductionOrderNumber, InspectorId, SampleSize, PassedCount, DefectCount, Result, Remarks)
                VALUES (@InspectionId, @OrderNumber, @InspectorId, @SampleSize, @PassedCount, @DefectCount, @Result, @Remarks)",
                new SqlParameter("@InspectionId", inspectionId),
                new SqlParameter("@OrderNumber", orderNumber),
                new SqlParameter("@InspectorId", inspectorId),
                new SqlParameter("@SampleSize", sampleSize),
                new SqlParameter("@PassedCount", passedCount),
                new SqlParameter("@DefectCount", defectCount),
                new SqlParameter("@Result", ddlResult.SelectedValue),
                new SqlParameter("@Remarks", string.IsNullOrEmpty(txtRemarks.Text.Trim()) ? (object)DBNull.Value : txtRemarks.Text.Trim()));

            txtInspectionId.Text = "";
            txtSampleSize.Text = "";
            txtPassedCount.Text = "";
            txtDefectCount.Text = "";
            txtRemarks.Text = "";

            ShowAlert("Quality inspection recorded.", true);
            LoadInspections();
        }

        private void ShowAlert(string message, bool isSuccess)
        {
            pnlAlert.Visible = true;
            pnlAlert.CssClass = isSuccess ? "alert alert-success mb-3" : "alert alert-danger mb-3";
            lblAlert.Text = message;
        }
    }
}
