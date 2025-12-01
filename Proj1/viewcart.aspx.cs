using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace Proj1
{
    public partial class viewcart : System.Web.UI.Page
    {
        connection obj = new connection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                grid_view();
                grand_total();

            }


        }
        public void grid_view()
        {
            string p = "SELECT dbo.Product.Product_Name, dbo.Product.Product_Image, dbo.Product.Product_Price, dbo.Cart.Cart_Id, dbo.Cart.Quantity, dbo.Cart.Subtotal FROM dbo.Cart INNER JOIN dbo.Product ON dbo.Cart.Product_id = dbo.Product.Product_id where dbo.Cart.User_id=" + Session["id"] + "and dbo.Cart.cart_status=1";
            DataSet ds = obj.Fn_Adapter(p);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        public void grand_total()
        {
            string p = "select sum(Subtotal) from Cart where User_id=" + Session["id"] + "and cart_status=1";
            string f= obj.Fn_scalar(p);

            if (f == "")
            {
                Label1.Visible = false;
                Label2.Visible = false;
                Label3.Visible = true;
                Label3.Text = "no products in cart";
            }
            else
            {
                Label1.Visible = true;
                Label2.Visible = true;
                Label3.Visible = true;
                Label3.Text = f;
            }
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {

            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            string f = "delete from Cart where Cart_Id=" + getid + "";
            int w = obj.Fn_nonquery(f);
            grid_view();
            grand_total();

        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            string f = "SELECT dbo.Product.Product_Price FROM dbo.Cart INNER JOIN dbo.Product ON dbo.Cart.Product_id = dbo.Product.Product_id where dbo.Cart.Cart_Id="+getid+"";
            string a = obj.Fn_scalar(f);
            int k = Convert.ToInt32(a);
            TextBox textqty = (TextBox)GridView1.Rows[i].Cells[5].Controls[0];



            string d = "update Cart set Quantity=" + textqty.Text + " where Cart_Id=" + getid + "";


            int v = obj.Fn_nonquery(d);

            string c = "select Quantity from Cart where Cart_Id=" + getid + "";
            string jj = obj.Fn_scalar(c);
            int getsub = Convert.ToInt32(jj);
            string fg = "update Cart set Subtotal=" + getsub * k + "where Cart_Id=" + getid + "";
            int l = obj.Fn_nonquery(fg);
            GridView1.EditIndex = -1;
            grid_view();
            grand_total();

        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            {
                GridView1.EditIndex = -1;
                grid_view();
            }

          

        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            grid_view();

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string f = "select Product_id from Cart where User_id=" + Session["id"] + "and cart_status=1";
            SqlDataReader dr = obj.Fn_reader(f);
            List<string> pdlist = new List<string>();
            while (dr.Read())
            {
                pdlist.Add((dr["Product_id"].ToString()));
            }
            foreach (string productid in pdlist)
            {
                string d = "select * from Cart where Product_id=" + productid + "and User_id=" + Session["id"] + "";
                SqlDataReader dv = obj.Fn_reader(d);
                string subtotal = "", qty = "";
                while (dv.Read())
                {
                    subtotal = (dv["Subtotal"].ToString());
                    qty = (dv["Quantity"].ToString());
                }
                string w = "insert into Orders values(" +productid+ "," + Session["id"] + ",'" + DateTime.Now.ToString("yyyy-MM-dd") + "'," + qty + "," + subtotal + ",'order')";
                int i = obj.Fn_nonquery(w);


                string k = "update Cart set cart_status=0 where Product_id=" + productid + "";
                int g = obj.Fn_nonquery(k);
                string b = "select Product_Stock from Product where Product_id=" + productid + "";
                string ni = obj.Fn_scalar(b);
                int currentStock = Convert.ToInt32(ni);
                int orderedQty = Convert.ToInt32(qty);

                int updatedStock = currentStock - orderedQty;

                string up = "update Product set Product_Stock=" + updatedStock + " where Product_id=" + productid;
                int kl = obj.Fn_nonquery(up);

            }
            string a = "select sum(Subtotal) from Orders where User_id=" + Session["id"] + "and Order_status='order'";
            string l = obj.Fn_scalar(a);

            string q = "insert into Payment values(" + Session["id"] + ","+l+",'" + DateTime.Now.ToString("yyyy-MM-dd").ToString() + "')";
            int t = obj.Fn_nonquery(q);
            if (t == 1)
            {
                grid_view();
                string k = "select max(Bill_id) from Payment where User_id="+Session["id"]+"";
                string h = obj.Fn_scalar(k);
                Session["billid"] = h;
                Response.Redirect("billview.aspx");
                Label4.Text = "success";
            }


        }
    }
}

            
        
