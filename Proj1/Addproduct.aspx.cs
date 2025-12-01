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
    public partial class Addproduct : System.Web.UI.Page
    {
        connection obj = new connection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string s = "Select Category_Id,Category_Name from Category";
                DataSet ds = obj.Fn_Adapter(s);
                DropDownList1.DataSource = ds;
                DropDownList1.DataTextField = "Category_Name";
                DropDownList1.DataValueField = "Category_Id";
                DropDownList1.DataBind();
            }


        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string s = "~/productimage/" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(s));
            string ins = "insert into Product values('" + DropDownList1.SelectedItem.Value + "','" + TextBox1.Text + "','"+TextBox2.Text+"','" + s + "','" +TextBox3.Text + "','" + DropDownList2.SelectedValue + "','" + TextBox4.Text + "')";
            int i = obj.Fn_nonquery(ins);
            if (i != 0)
            {
                Label9.Visible = true;
                Label9.Text = "Inserted";
            }
            else
            {
                Label9.Visible = true;
                Label9.Text = "failed";
            }

        }
    }
}