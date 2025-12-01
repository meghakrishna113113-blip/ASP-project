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
    public partial class viewreview : System.Web.UI.Page
    {
        connection obj = new connection();
        protected void Page_Load(object sender, EventArgs e)
        {
            string f = "SELECT dbo.Usertab.User_id,dbo.Usertab.Name, dbo.Review.Review_id, dbo.Review.Review_msg FROM dbo.Usertab INNER JOIN dbo.Review ON dbo.Usertab.User_id = dbo.Review.User_id where dbo.Review.Review_status=1";
            DataSet ds = obj.Fn_Adapter(f);
            gridview1.DataSource = ds;
            gridview1.DataBind();

        }

        protected void LinkButton1_Command1(object sender, CommandEventArgs e)
        {
            int getid = Convert.ToInt32(e.CommandArgument);
            Session["feedid"] = getid;
            Response.Redirect("Reply.aspx");
        }
    }
}