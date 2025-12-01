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
    public partial class Userreg : System.Web.UI.Page
    {
        connection obj = new connection();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string sel = "select state_id,statename from state";

                DataSet ss = obj.Fn_Adapter(sel);
                DropDownList1.DataSource = ss;

                DropDownList1.DataTextField = "statename";
                DropDownList1.DataValueField = "state_id";

                DropDownList1.DataBind();
                DropDownList1.Items.Insert(0, "Select");
            }



        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            string dis = "select dist_id,dist_name from Dist where state_id=" + DropDownList1.SelectedValue + "";
            DataSet ds = obj.Fn_Adapter(dis);
            DropDownList2.DataSource = ds;
            DropDownList2.DataTextField = "dist_name";
            DropDownList2.DataValueField = "dist_id";
            DropDownList2.DataBind();

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            String id = "select max(Reg_id) from Login";
            string maxregid = obj.Fn_scalar(id);
            int regid = 0;
            if (maxregid == "")
            {
                regid = 1;
            }
            else
            {
                int newregid = Convert.ToInt32(maxregid);
                regid = newregid + 1;
            }

            string ins = "insert into Usertab values(" + regid + ",'" + TextBox1.Text + "'," + TextBox2.Text + ",'" + TextBox3.Text + "','" + TextBox4.Text + "','" + TextBox5.Text + "','" + TextBox6.Text + "','" + TextBox7.Text + "'," + DropDownList1.SelectedValue + "," + DropDownList2.SelectedValue + ",'Available')";
            int i = obj.Fn_nonquery(ins);
            if (i == 1)
            {
                string insert = "insert into Login values(" + regid + ",'" + TextBox8.Text + "','" + TextBox9.Text + "','User')";
                int j = obj.Fn_nonquery(insert);
                if (i == 1 && j == 1)
                {
                    Label14.Visible = true;
                    Label14.Text = "Successfully Registered";
                }
            }
            else
            {
                Label14.Text = "Error";
            }


        }
    }
}