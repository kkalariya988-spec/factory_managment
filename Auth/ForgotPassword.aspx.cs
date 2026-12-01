using System;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Security.Cryptography;
using factorymanagment.Data;

namespace factorymanagment.Auth
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSendOtp_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            if (string.IsNullOrEmpty(email))
            {
                ShowAlert("Please enter your email address.");
                return;
            }

            object exists = DbHelper.ExecuteScalar(
                "SELECT COUNT(1) FROM dbo.Users WHERE Email = @Email AND IsActive = 1",
                new SqlParameter("@Email", email));

            if (Convert.ToInt32(exists) == 0)
            {
                ShowAlert("No active account found with that email address.");
                return;
            }

            string otp = GenerateOtp();
            Session["ResetEmail"] = email;
            Session["ResetOtp"] = otp;
            Session["ResetOtpExpiry"] = DateTime.UtcNow.AddMinutes(10);
            Session["OtpVerified"] = false;

            try
            {
                using (var message = new MailMessage())
                {
                    message.To.Add(email);
                    message.Subject = "Factory Management - Password Reset OTP";
                    message.Body = $"Your password reset OTP is: {otp}\n\nThis code expires in 10 minutes.";
                    message.IsBodyHtml = false;

                    using (var smtp = new SmtpClient())
                    {
                        smtp.Send(message);
                    }
                }

                Response.Redirect("~/Auth/OtpVerification.aspx");
            }
            catch (Exception ex)
            {
                ShowAlert("Failed to send OTP email. Check SMTP settings in Web.config. Error: " + ex.Message);
            }
        }

        private static string GenerateOtp()
        {
            byte[] bytes = new byte[4];
            using (var rng = new RNGCryptoServiceProvider())
            {
                rng.GetBytes(bytes);
            }
            int value = Math.Abs(BitConverter.ToInt32(bytes, 0)) % 900000 + 100000;
            return value.ToString();
        }

        private void ShowAlert(string message)
        {
            string safe = message.Replace("'", "\\'").Replace("\r", "").Replace("\n", " ");
            ClientScript.RegisterStartupScript(GetType(), "forgotAlert", $"alert('{safe}');", true);
        }
    }
}
