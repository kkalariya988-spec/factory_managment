using System;
using System.Web.Security;

namespace factorymanagment.Auth
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Clear the authentication cookie and return to the login page
            FormsAuthentication.SignOut();
            Response.Redirect("~/Auth/Login.aspx");
        }
    }
}
