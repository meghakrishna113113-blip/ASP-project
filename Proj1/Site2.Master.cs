using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Proj1
{
    public partial class Site2 : System.Web.UI.MasterPage
    {
        connection obj = new connection();
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnSubmit_ServerClick(object sender, EventArgs e)
        {
            string str = "select count(Reg_id) from Login where User_name='" + TextBox1.Text + "' and Login_password='" + TextBox2.Text + "'";
            string cid = obj.Fn_scalar(str);
            if (cid == "1")
            {
                string selectid = "select Reg_id from Login where User_name='" + TextBox1.Text + "' and Login_password='" + TextBox2.Text + "'";
                string scid = obj.Fn_scalar(selectid);
                Session["id"] = scid;


                string log = "select Log_type from Login where User_name='" + TextBox1.Text + "' and Login_password='" + TextBox2.Text + "'";
                string logtype = obj.Fn_scalar(log);

                if (logtype == "Admin")
                {
                    Response.Redirect("Adminhome.aspx");
                }
                else if (logtype == "User")
                {
                    string df = "select User_status from Usertab where User_id=" + Session["id"] + "";
                    string sa = obj.Fn_scalar(df);

                    if (sa == "Available")
                    {
                        Response.Redirect("userhome.aspx");
                    }
                    else
                    {
                        lblMessage.Visible = true;
                        lblMessage.Text = "You have been blocked";
                    }
                }
               
            }
        }
    }
}