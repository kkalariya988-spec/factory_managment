using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace factorymanagment
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        public bool IsActive(string section)
        {
            if (string.IsNullOrEmpty(section)) return false;
            string path = Request.Url.AbsolutePath.ToLowerInvariant();
            switch (section.ToLowerInvariant())
            {
                case "dashboard":
                    return path == "/" || path == "/default" || path == "/default.aspx";
                case "machines":
                    return path.Contains("/machines");
                case "materials":
                    return path.Contains("/materials");
                case "production":
                    return path.Contains("/production");
                case "usermanagement":
                    return path.Contains("/usermanagement");
                case "cncplanning":
                    return path.Contains("/cncplanning");
                case "reportsanalytics":
                    return path.Contains("/reportsanalytics");
                case "alerts":
                    return path.Contains("/alerts");
                case "profile":
                    return path.Contains("/profile");
                default:
                    return path.Contains(section.ToLowerInvariant());
            }
        }
    }
}