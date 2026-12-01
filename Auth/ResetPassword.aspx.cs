using System;
using System.Data.SqlClient;
using factorymanagment.Data;

namespace factorymanagment.Auth
{
    public partial class ResetPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            bool verified = Session["OtpVerified"] != null && (bool)Session["OtpVerified"];
            if (!verified || Session["ResetEmail"] == null)
            {
                Response.Redirect("~/Auth/ForgotPassword.aspx");
            }
        }

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            string newPassword = txtNewPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;

            if (string.IsNullOrEmpty(newPassword) || string.IsNullOrEmpty(confirmPassword))
            {
                ShowAlert("Please enter and confirm your new password.");
                return;
            }

            if (newPassword != confirmPassword)
            {
                ShowAlert("Passwords do not match.");
                return;
            }

            string email = Session["ResetEmail"].ToString();
            string passwordHash = PasswordHelper.HashPassword(newPassword);

            DbHelper.ExecuteNonQuery(
                "UPDATE dbo.Users SET PasswordHash = @PasswordHash WHERE Email = @Email",
                new SqlParameter("@PasswordHash", passwordHash),
                new SqlParameter("@Email", email));

            Session.Remove("ResetEmail");
            Session.Remove("ResetOtp");
            Session.Remove("ResetOtpExpiry");
            Session.Remove("OtpVerified");

            Response.Redirect("~/Auth/Login.aspx");
        }

        private void ShowAlert(string message)
        {
            string safe = message.Replace("'", "\\'");
            ClientScript.RegisterStartupScript(GetType(), "resetAlert", $"alert('{safe}');", true);
        }
    }
}
