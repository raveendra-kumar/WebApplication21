using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;


namespace WebApplication21
{
    public partial class student : System.Web.UI.Page
    {
        SqlConnection _conn=new SqlConnection("data source =UNKNOWN\\SQLEXPRESS; initial catalog=db167; integrated security=true");
        protected void Page_Load(object sender, EventArgs e)
        {
        }
        public void show()
        { 

            _conn.Open();
            SqlCommand cmd = new SqlCommand("select * from students", _conn);
            SqlDataAdapter adapter = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            adapter.Fill(dt);   
            _conn.Close();
            gvw.DataSource = dt;
            gvw.DataBind();

        }

        protected void btn_Click(object sender, EventArgs e)
        {
            _conn.Open();
            SqlCommand cmd = new SqlCommand("insert into students(name,gender,city)values('"+stdname.Text+"','"+ rbmale.Text : rbfemale.Text+"','"+ ddcity.Text+"')",_conn);
            cmd.ExecuteNonQuery();
            _conn.Close();
            show();

        }

        protected void gvw_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            _conn.Open();
            SqlCommand cmd = new SqlCommand("delete from students where id ='"+e.CommandArgument+"'", _conn);
            cmd.ExecuteNonQuery();
            _conn.Close();
            show();

        }
    }
}