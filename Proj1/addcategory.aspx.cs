using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Proj1
{
    public partial class productadd : System.Web.UI.Page
    {
        connection obj = new connection();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string p = "~/image/" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(p));

            string s = "insert into Category values('" + TextBox1.Text + "','" + p + "','" + DropDownList1.SelectedValue + "','" + TextBox2.Text + "')";
            int i = obj.Fn_nonquery(s);
            if(i==1)
            {
                Label5.Visible = true;
                Label5.Text = "Success";
            }
           
        }
    }
}