using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using factorymanagment.Data;

namespace factorymanagment.UserManagement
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

            string role = Session["UserRole"]?.ToString() ?? "";
            if (!role.Equals("Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Default.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadMetrics();
                LoadUsers();
            }
        }

        private void LoadMetrics()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT
                    COUNT(*) AS TotalUsers,
                    SUM(CASE WHEN IsActive = 1 THEN 1 ELSE 0 END) AS ActiveUsers,
                    SUM(CASE WHEN IsActive = 0 THEN 1 ELSE 0 END) AS InactiveUsers,
                    SUM(CASE WHEN Role = 'Admin' THEN 1 ELSE 0 END) AS AdminUsers
                FROM dbo.Users");

            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                lblTotalUsers.Text = r["TotalUsers"].ToString();
                lblActiveUsers.Text = r["ActiveUsers"].ToString();
                lblInactiveUsers.Text = r["InactiveUsers"].ToString();
                lblAdminUsers.Text = r["AdminUsers"].ToString();
            }
        }

        private void LoadUsers(string search = "")
        {
            string sql = @"
                SELECT UserId, EmployeeId, FullName, Email, PhoneNumber, Role, IsActive, CreatedAt, LastLoginAt
                FROM dbo.Users";

            SqlParameter[] parameters = Array.Empty<SqlParameter>();
            if (!string.IsNullOrWhiteSpace(search))
            {
                sql += " WHERE FullName LIKE @Search OR Email LIKE @Search OR EmployeeId LIKE @Search OR Role LIKE @Search";
                parameters = new[] { new SqlParameter("@Search", "%" + search.Trim() + "%") };
            }

            sql += " ORDER BY CreatedAt DESC";

            DataTable dt = DbHelper.ExecuteQuery(sql, parameters);
            rptUsers.DataSource = dt;
            rptUsers.DataBind();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadUsers(txtSearch.Text);
        }

        protected void btnAddUser_Click(object sender, EventArgs e)
        {
            string empId = txtNewEmployeeId.Text.Trim();
            string fullName = txtNewFullName.Text.Trim();
            string email = txtNewEmail.Text.Trim();
            string phone = txtNewPhone.Text.Trim();
            string role = ddlNewRole.SelectedValue;
            string password = txtNewPassword.Text;

            if (string.IsNullOrEmpty(empId) || string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                ShowAlert("Employee ID, Full Name, Email, and Password are required.", false);
                return;
            }

            object existing = DbHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.Users WHERE Email = @Email OR EmployeeId = @EmployeeId",
                new SqlParameter("@Email", email),
                new SqlParameter("@EmployeeId", empId));

            if (Convert.ToInt32(existing) > 0)
            {
                ShowAlert("A user with this Email or Employee ID already exists.", false);
                return;
            }

            string passwordHash = PasswordHelper.HashPassword(password);

            DbHelper.ExecuteNonQuery(@"
                INSERT INTO dbo.Users (EmployeeId, FullName, Email, PhoneNumber, PasswordHash, Role, IsActive)
                VALUES (@EmployeeId, @FullName, @Email, @PhoneNumber, @PasswordHash, @Role, 1)",
                new SqlParameter("@EmployeeId", empId),
                new SqlParameter("@FullName", fullName),
                new SqlParameter("@Email", email),
                new SqlParameter("@PhoneNumber", string.IsNullOrEmpty(phone) ? (object)DBNull.Value : phone),
                new SqlParameter("@PasswordHash", passwordHash),
                new SqlParameter("@Role", role));

            txtNewEmployeeId.Text = "";
            txtNewFullName.Text = "";
            txtNewEmail.Text = "";
            txtNewPhone.Text = "";
            txtNewPassword.Text = "";

            ShowAlert("User added successfully.", true);
            LoadMetrics();
            LoadUsers(txtSearch.Text);
        }

        protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int userId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ToggleStatus")
            {
                DbHelper.ExecuteNonQuery(
                    "UPDATE dbo.Users SET IsActive = CASE WHEN IsActive = 1 THEN 0 ELSE 1 END WHERE UserId = @UserId",
                    new SqlParameter("@UserId", userId));
                ShowAlert("User status updated.", true);
            }
            else if (e.CommandName == "UpdateRole")
            {
                DropDownList ddlRole = (DropDownList)e.Item.FindControl("ddlRowRole");
                if (ddlRole != null)
                {
                    DbHelper.ExecuteNonQuery(
                        "UPDATE dbo.Users SET Role = @Role WHERE UserId = @UserId",
                        new SqlParameter("@Role", ddlRole.SelectedValue),
                        new SqlParameter("@UserId", userId));
                    ShowAlert("User role updated.", true);
                }
            }

            LoadMetrics();
            LoadUsers(txtSearch.Text);
        }

        protected void rptUsers_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                DataRowView row = (DataRowView)e.Item.DataItem;
                DropDownList ddlRole = (DropDownList)e.Item.FindControl("ddlRowRole");
                if (ddlRole != null)
                {
                    string role = row["Role"].ToString();
                    if (ddlRole.Items.FindByValue(role) != null)
                    {
                        ddlRole.SelectedValue = role;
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
