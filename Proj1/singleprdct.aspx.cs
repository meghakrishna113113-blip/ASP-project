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
    public partial class singleprdct : System.Web.UI.Page
    {
        connection obj = new connection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                string s = "select Product_Name,Product_Price,Product_Description,Product_Stock,Product_Image from Product where Product_id=" + Session["pid"] + "";
                SqlDataReader dr = obj.Fn_reader(s);
                while (dr.Read())
                {
                    Label5.Text = dr["Product_Name"].ToString();
                    Label6.Text = dr["Product_Price"].ToString();
                    Label7.Text = dr["Product_Description"].ToString();
                    Label8.Text = dr["Product_Stock"].ToString();
                    Image1.ImageUrl = dr["Product_Image"].ToString();
                }
            }
           
        }
            public void stockcheck()
            {
                string sto = "select Product_Stock from Product where Product_id=" + Session["pid"] + "";
                string i = obj.Fn_scalar(sto);
                int k = Convert.ToInt32(i);
                int userstk = Convert.ToInt32(TextBox1.Text);
                if (k < userstk)
                {
                    Label9.Visible = true;
                    Label9.Text = "Product is out of stock";
                }
                else
                {
                    Label9.Visible = false;
                }
            }

        protected void Button1_Click(object sender, EventArgs e)
        {
            int quantity;
            string t = TextBox1.Text;
            if (t == "")
            {
                quantity = 0;
                TextBox1.Text = Convert.ToString(quantity);
            }

            else
            {

                int newqty = Convert.ToInt32(TextBox1.Text);
                quantity = newqty - 1;
                TextBox1.Text = Convert.ToString(quantity);

            }

            stockcheck();

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            int quantity;
            string t = TextBox1.Text;
            if (t == "")
            {
                quantity = 0;
                TextBox1.Text = Convert.ToString(quantity);
            }
            else
            {
                int newqty = Convert.ToInt32(TextBox1.Text);
                quantity = newqty + 1;
                TextBox1.Text = Convert.ToString(quantity);

            }

            stockcheck();

        }

        protected void Button3_Click(object sender, EventArgs e)
        {

            string b = "select Product_Stock from Product where Product_id=" + Session["pid"] + "";
            string bb = obj.Fn_scalar(b);
            int q = Convert.ToInt32(bb);
            if(q<=0)
            {
                Label9.Visible = true;
                Label9.Text = "Product is out of stock";
            }

            else
            {
                Label9.Visible = false;
                int price = Convert.ToInt32(Label6.Text);
                int quant = Convert.ToInt32(TextBox1.Text);
                int subtotal = price * quant;
                string ins = "insert into Cart values (" + Session["pid"] + "," + Session["id"] + "," + quant + "," + subtotal + ",'1')";
                int l = obj.Fn_nonquery(ins);
                if (l == 1)
                {
                    Label10.Visible = true;
                    Label10.Text = "Added to cart";
                }
                else
                {
                    Label10.Visible = false;
                }
            }

        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {
            stockcheck();
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            Response.Redirect("userhome.aspx");

        }
    }
    }
