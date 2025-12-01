using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Proj1
{
    public partial class billview : System.Web.UI.Page
    {
        connection obj = new connection();
        protected void Page_Load(object sender, EventArgs e)
        {
            string f = "SELECT dbo.Usertab.Name, dbo.Usertab.Email, dbo.Usertab.Phone, dbo.Usertab.Address FROM  dbo.Usertab INNER JOIN dbo.Payment ON dbo.Usertab.user_id = dbo.Payment.User_id where dbo.Payment.User_id=" + Session["id"] + "and dbo.Payment.Bill_id=" + Session["billid"] + "";
            SqlDataReader dr = obj.Fn_reader(f);
            if (dr.Read())
            {
                Label6.Text = dr["Name"].ToString();
                Label7.Text = dr["Email"].ToString();
                Label8.Text = dr["Address"].ToString();
                Label9.Text = dr["Phone"].ToString();
                

            }
            string sel = "select sum(Subtotal)from Orders where User_id=" + Session["id"] + " and Order_status='order'";
            string s = obj.Fn_scalar(sel);
            Label11.Text = s;

            string j = "SELECT dbo.Orders.quantity, dbo.Orders.subtotal, dbo.Product.Product_Name, dbo.Product.Product_Price FROM dbo.Orders INNER JOIN dbo.Product ON dbo.Orders.Product_id = dbo.Product.Product_id  where dbo.Orders.User_id=" + Session["id"] + " and dbo.Orders.Order_status='order'";
            DataSet ds = obj.Fn_Adapter(j);
            GridView1.DataSource = ds;
            GridView1.DataBind();

        }
    }
}