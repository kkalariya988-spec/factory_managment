using System;
using System.Data;
using System.Data.SqlClient;
using factorymanagment.Data;

namespace factorymanagment.Profile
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
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            DataTable dt = DbHelper.ExecuteQuery(
                "SELECT EmployeeId, FullName, Email, PhoneNumber, Role FROM dbo.Users WHERE UserId = @UserId",
                new SqlParameter("@UserId", userId));

            if (dt.Rows.Count == 0)
            {
                Response.Redirect("~/Auth/Login.aspx");
                return;
            }

            DataRow row = dt.Rows[0];
            lblDisplayName.Text = row["FullName"].ToString();
            lblDisplayRole.Text = row["Role"].ToString();
            lblEmployeeId.Text = row["EmployeeId"].ToString();

            txtFullName.Text = row["FullName"].ToString();
            txtEmail.Text = row["Email"].ToString();
            txtPhone.Text = row["PhoneNumber"] == DBNull.Value ? "" : row["PhoneNumber"].ToString();
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            string fullName = txtFullName.Text.Trim();
            string phone = txtPhone.Text.Trim();

            if (string.IsNullOrEmpty(fullName))
            {
                ShowAlert("Full Name is required.", false);
                return;
            }

            DbHelper.ExecuteNonQuery(
                "UPDATE dbo.Users SET FullName = @FullName, PhoneNumber = @PhoneNumber WHERE UserId = @UserId",
                new SqlParameter("@FullName", fullName),
                new SqlParameter("@PhoneNumber", string.IsNullOrEmpty(phone) ? (object)DBNull.Value : phone),
                new SqlParameter("@UserId", userId));

            Session["FullName"] = fullName;
            lblDisplayName.Text = fullName;
            ShowAlert("Profile updated successfully.", true);
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            string currentPassword = txtCurrentPassword.Text;
            string newPassword = txtNewPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;

            if (string.IsNullOrEmpty(currentPassword) || string.IsNullOrEmpty(newPassword))
            {
                ShowAlert("Please enter both your current and new password.", false);
                return;
            }

            if (newPassword != confirmPassword)
            {
                ShowAlert("New password and confirmation do not match.", false);
                return;
            }

            object hashObj = DbHelper.ExecuteScalar(
                "SELECT PasswordHash FROM dbo.Users WHERE UserId = @UserId",
                new SqlParameter("@UserId", userId));

            if (hashObj == null || !PasswordHelper.VerifyPassword(currentPassword, hashObj.ToString()))
            {
                ShowAlert("Current password is incorrect.", false);
                return;
            }

            string newHash = PasswordHelper.HashPassword(newPassword);
            DbHelper.ExecuteNonQuery(
                "UPDATE dbo.Users SET PasswordHash = @PasswordHash WHERE UserId = @UserId",
                new SqlParameter("@PasswordHash", newHash),
                new SqlParameter("@UserId", userId));

            txtCurrentPassword.Text = "";
            txtNewPassword.Text = "";
            txtConfirmPassword.Text = "";
            ShowAlert("Password changed successfully.", true);
        }

        private void ShowAlert(string message, bool isSuccess)
        {
            pnlAlert.Visible = true;
            pnlAlert.CssClass = isSuccess ? "alert alert-success mb-3" : "alert alert-danger mb-3";
            lblAlert.Text = message;
        }
    }
}
