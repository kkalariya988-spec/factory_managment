using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Security;
using factorymanagment.Data;

namespace factorymanagment.Auth
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                ShowAlert("Please enter both email and password.");
                return;
            }

            DataTable dt = DbHelper.ExecuteQuery(
                "SELECT UserId, FullName, Email, PasswordHash, Role, IsActive FROM dbo.Users WHERE Email = @Email",
                new SqlParameter("@Email", email));

            if (dt.Rows.Count == 0)
            {
                ShowAlert("Invalid email or password.");
                return;
            }

            DataRow row = dt.Rows[0];
            bool isActive = Convert.ToBoolean(row["IsActive"]);
            if (!isActive)
            {
                ShowAlert("Your account is deactivated. Please contact an administrator.");
                return;
            }

            string storedHash = row["PasswordHash"].ToString();
            if (!PasswordHelper.VerifyPassword(password, storedHash))
            {
                ShowAlert("Invalid email or password.");
                return;
            }

            int userId = Convert.ToInt32(row["UserId"]);
            DbHelper.ExecuteNonQuery(
                "UPDATE dbo.Users SET LastLoginAt = GETDATE() WHERE UserId = @UserId",
                new SqlParameter("@UserId", userId));

            Session["UserId"] = userId;
            Session["FullName"] = row["FullName"].ToString();
            Session["UserRole"] = row["Role"].ToString();

            FormsAuthentication.RedirectFromLoginPage(email, chkRemember.Checked);
        }

        private void ShowAlert(string message)
        {
            string safe = message.Replace("'", "\\'");
            ClientScript.RegisterStartupScript(GetType(), "loginAlert", $"alert('{safe}');", true);
        }
    }
}
