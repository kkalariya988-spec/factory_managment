using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using factorymanagment.Data;

namespace factorymanagment.Materials
{
    public partial class SupplierManagement : System.Web.UI.Page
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
                LoadSuppliers();
            }
        }

        private void LoadSuppliers()
        {
            DataTable dt = DbHelper.ExecuteQuery(@"
                SELECT SupplierId, SupplierName, ContactPerson, Email, Phone, Address, Rating
                FROM dbo.Suppliers
                ORDER BY CreatedAt DESC");

            rptSuppliers.DataSource = dt;
            rptSuppliers.DataBind();
        }

        protected void btnAddSupplier_Click(object sender, EventArgs e)
        {
            string name = txtSupplierName.Text.Trim();
            string contact = txtContactPerson.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string address = txtAddress.Text.Trim();

            if (string.IsNullOrEmpty(name))
            {
                ShowAlert("Supplier Name is required.", false);
                return;
            }

            DbHelper.ExecuteNonQuery(@"
                INSERT INTO dbo.Suppliers (SupplierName, ContactPerson, Email, Phone, Address)
                VALUES (@Name, @Contact, @Email, @Phone, @Address)",
                new SqlParameter("@Name", name),
                new SqlParameter("@Contact", string.IsNullOrEmpty(contact) ? (object)DBNull.Value : contact),
                new SqlParameter("@Email", string.IsNullOrEmpty(email) ? (object)DBNull.Value : email),
                new SqlParameter("@Phone", string.IsNullOrEmpty(phone) ? (object)DBNull.Value : phone),
                new SqlParameter("@Address", string.IsNullOrEmpty(address) ? (object)DBNull.Value : address));

            txtSupplierName.Text = "";
            txtContactPerson.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtAddress.Text = "";

            ShowAlert("Supplier added.", true);
            LoadSuppliers();
        }

        protected void rptSuppliers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteSupplier")
            {
                int supplierId = Convert.ToInt32(e.CommandArgument);
                DbHelper.ExecuteNonQuery(
                    "DELETE FROM dbo.Suppliers WHERE SupplierId = @SupplierId",
                    new SqlParameter("@SupplierId", supplierId));

                ShowAlert("Supplier removed.", true);
                LoadSuppliers();
            }
        }

        private void ShowAlert(string message, bool isSuccess)
        {
            pnlAlert.Visible = true;
            pnlAlert.CssClass = isSuccess ? "alert alert-success mb-3" : "alert alert-danger mb-3";
            lblAlert.Text = message;
        }
    }
}
