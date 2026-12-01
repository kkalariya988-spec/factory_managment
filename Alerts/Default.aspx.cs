using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using factorymanagment.Data;

namespace factorymanagment.Alerts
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
                LoadAlerts();
            }
        }

        private void LoadAlerts()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT AlertId, AlertType, Severity, Message, IsResolved, CreatedAt
                FROM dbo.SystemAlerts
                ORDER BY IsResolved ASC, CreatedAt DESC");

            rptAlerts.DataSource = dt;
            rptAlerts.DataBind();
        }

        protected void rptAlerts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ResolveAlert")
            {
                int alertId = Convert.ToInt32(e.CommandArgument);
                DbHelper.ExecuteNonQuery(
                    "UPDATE dbo.SystemAlerts SET IsResolved = 1 WHERE AlertId = @AlertId",
                    new SqlParameter("@AlertId", alertId));

                pnlAlert.Visible = true;
                lblAlert.Text = "Alert marked as resolved.";
                LoadAlerts();
            }
        }
    }
}
