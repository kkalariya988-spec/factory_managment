using System;
using System.Web.Security;

namespace factorymanagment.Auth
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // Dummy authentication logic: issues the forms-authentication cookie
            // and returns the user to the page they originally requested
            // (e.g. the dashboard they were bounced away from).
            FormsAuthentication.RedirectFromLoginPage(txtEmail.Text.Trim(), chkRemember.Checked);
        }
    }
}
