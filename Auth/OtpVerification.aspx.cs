using System;

namespace factorymanagment.Auth
{
    public partial class OtpVerification : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["ResetEmail"] == null || Session["ResetOtp"] == null)
            {
                Response.Redirect("~/Auth/ForgotPassword.aspx");
            }
        }

        protected void btnVerifyOtp_Click(object sender, EventArgs e)
        {
            string enteredOtp = (txtOtp1.Text + txtOtp2.Text + txtOtp3.Text +
                                 txtOtp4.Text + txtOtp5.Text + txtOtp6.Text).Trim();

            if (enteredOtp.Length != 6)
            {
                ShowAlert("Please enter the 6-digit OTP.");
                return;
            }

            string expectedOtp = Session["ResetOtp"] as string;
            DateTime? expiry = Session["ResetOtpExpiry"] as DateTime?;

            if (expiry == null || DateTime.UtcNow > expiry.Value)
            {
                ShowAlert("OTP has expired. Please request a new one.");
                return;
            }

            if (!string.Equals(enteredOtp, expectedOtp, StringComparison.Ordinal))
            {
                ShowAlert("Invalid OTP. Please try again.");
                return;
            }

            Session["OtpVerified"] = true;
            Response.Redirect("~/Auth/ResetPassword.aspx");
        }

        private void ShowAlert(string message)
        {
            string safe = message.Replace("'", "\\'");
            ClientScript.RegisterStartupScript(GetType(), "otpAlert", $"alert('{safe}');", true);
        }
    }
}
