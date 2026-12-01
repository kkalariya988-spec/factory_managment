using System;
using System.Data.SqlClient;
using factorymanagment.Data;

namespace factorymanagment.Auth
{
    public partial class CreateAccount : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string fullName = txtFullName.Text.Trim();
            string employeeId = txtEmployeeID.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string password = txtPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;

            if (string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(employeeId) ||
                string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                ShowAlert("Please fill in all required fields.");
                return;
            }

            if (password != confirmPassword)
            {
                ShowAlert("Passwords do not match.");
                return;
            }

            if (!chkTerms.Checked)
            {
                ShowAlert("Please accept the terms and conditions.");
                return;
            }

            object existing = DbHelper.ExecuteScalar(
                "SELECT COUNT(1) FROM dbo.Users WHERE Email = @Email OR EmployeeId = @EmployeeId",
                new SqlParameter("@Email", email),
                new SqlParameter("@EmployeeId", employeeId));

            if (Convert.ToInt32(existing) > 0)
            {
                ShowAlert("An account with this Email or Employee ID already exists.");
                return;
            }

            string passwordHash = PasswordHelper.HashPassword(password);

            DbHelper.ExecuteNonQuery(
                @"INSERT INTO dbo.Users (EmployeeId, FullName, Email, PhoneNumber, PasswordHash, Role, IsActive)
                  VALUES (@EmployeeId, @FullName, @Email, @PhoneNumber, @PasswordHash, 'Operator', 1)",
                new SqlParameter("@EmployeeId", employeeId),
                new SqlParameter("@FullName", fullName),
                new SqlParameter("@Email", email),
                new SqlParameter("@PhoneNumber", string.IsNullOrEmpty(phone) ? (object)DBNull.Value : phone),
                new SqlParameter("@PasswordHash", passwordHash));

            Response.Redirect("~/Auth/Login.aspx");
        }

        private void ShowAlert(string message)
        {
            string safe = message.Replace("'", "\\'");
            ClientScript.RegisterStartupScript(GetType(), "registerAlert", $"alert('{safe}');", true);
        }
    }
}
