using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Optimization;
using System.Web.Routing;
using System.Web.Security;
using System.Web.SessionState;

namespace factorymanagment
{
    public class Global : HttpApplication
    {
        void Application_Start(object sender, EventArgs e)
        {
            // Code that runs on application startup
            RouteConfig.RegisterRoutes(RouteTable.Routes);
            BundleConfig.RegisterBundles(BundleTable.Bundles);
        }

        // Auth system: unauthenticated users are always sent to the login page,
        // so running the site always starts with the auth flow instead of the dashboard.
        void Application_AuthorizeRequest(object sender, EventArgs e)
        {
            if (Request.IsAuthenticated)
                return;

            string path = Request.Path.ToLowerInvariant();
            if (IsPublicPath(path))
                return;

            System.Web.Security.FormsAuthentication.RedirectToLoginPage();
        }

        private static bool IsPublicPath(string path)
        {
            // Auth pages (login, register, OTP, reset, logout...)
            if (path.StartsWith("/auth/"))
                return true;

            // Static assets must never be redirected to the login page
            if (path.StartsWith("/content/") ||
                path.StartsWith("/scripts/") ||
                path.StartsWith("/svgs/") ||
                path.StartsWith("/bundles/") ||
                path.StartsWith("/favicon") ||
                path.StartsWith("/webresource") ||
                path.StartsWith("/scriptresource"))
                return true;

            return path.EndsWith(".css") ||
                   path.EndsWith(".js") ||
                   path.EndsWith(".map") ||
                   path.EndsWith(".svg") ||
                   path.EndsWith(".png") ||
                   path.EndsWith(".jpg") ||
                   path.EndsWith(".jpeg") ||
                   path.EndsWith(".gif") ||
                   path.EndsWith(".ico") ||
                   path.EndsWith(".woff") ||
                   path.EndsWith(".woff2") ||
                   path.EndsWith(".ttf") ||
                   path.EndsWith(".eot");
        }
    }
}