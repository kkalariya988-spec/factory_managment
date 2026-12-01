using System;
using System.Web.Security;

namespace factorymanagment.Auth
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Clear the authentication cookie, session state, and return to the login page
            FormsAuthentication.SignOut();
            Session.Clear();
            Session.Abandon();
            if (Request.Cookies["ASP.NET_SessionId"] != null)
            {
                Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.Now.AddDays(-1);
            }
            Response.Redirect("~/Auth/Login.aspx");
        }
    }
}
