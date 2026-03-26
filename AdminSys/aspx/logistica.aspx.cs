using intra_library;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class aspx_logistica : System.Web.UI.Page
{
    DataTable dt1;
    funciones obj;
    string error = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack)
        {
            try
            {
                if (cmd.Value == "env_pass")
                {
                    if (get_pass())
                    {
                        pan5.Visible = true;
                        tablon.Visible = false;
                        cmd.Value = "";
                    }
                    //llena_datos2();
                    else
                    {
                        Response.Write("<center>" + error + "</center>");
                    }                    
                }                
            }
            catch (Exception er)
            {
                Response.Write("<center>" + er.ToString() + "</center>");
            }
        }
        else
        {
            pan5.Visible = false;
            tablon.Visible = true;
        }

        llena_datos1();
    }


    protected void llena_datos1()
    {
        obj = new funciones();
        try
        {
            if (show_info1())
            {
                gv.DataSource = dt1;                
                gv.DataBind();
                dt1.Dispose();
            }
            else
            {
                if (obj.error != "Sin Datos")
                {
                    Response.Write(obj.error);
                }
            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
            obj = null;
        }
    }

    private bool show_info1()
    {
        try
        {
            if (obj.conexion("cons", "select id,ordendecompra from Tadminsysrecepcion where asignado='No' order by id"))
            {
                if (obj.dt.Rows.Count < 1)
                {
                    //Response.Write("<center>Sin Datos</center>");
                    obj.dt.Dispose();
                    return false;
                }
                else
                {
                    dt1 = obj.dt.Copy();
                    obj.dt.Dispose();
                    return true;
                }
            }
            else
            {
                if (obj.error != "Sin Datos")
                {
                    Response.Write("<center>" + obj.error + "</center>");
                }

                return false;
            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
            return false;
        }
    }



    private bool get_pass()
    {
        try
        {
            obj = new funciones();

            if (obj.conexion("cons", "select * from psw_logistica_adminsys where password='" + t1.Text.Trim() + "'"))
            {
                if (obj.dt.Rows.Count < 1)
                {
                    error = "Sin Datos";
                    obj.dt.Dispose();
                    return false;
                }
                else
                {
                    obj = null;
                    return true;
                }
            }
            else
            {
                error = obj.error;
                obj.dt.Dispose();
                return false;
            }
        }
        catch (Exception er)
        {
            error = er.ToString();
            return false;
        }
    }

    protected void data_enlace(object sender, GridViewRowEventArgs e)
    {
        try
        {
            if (e.Row.DataItemIndex > -1)
            {
                if (e.Row.DataItemIndex == 0)
                {
                    gv.HeaderRow.Cells[0].Text = "Id Recepcion";
                    gv.HeaderRow.Cells[0].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[1].Text = "Orden de Compra";
                    gv.HeaderRow.Cells[1].HorizontalAlign = HorizontalAlign.Left;
                }

                Panel div = new Panel();
                String ids = e.Row.Cells[0].Text.ToString();
                div.ID = "nek0_" + ids;
                div.Controls.Add(new LiteralControl(ids));
                e.Row.Cells[0].Text = "";
                e.Row.Cells[0].Controls.Add(div);
                div = null;

                div = new Panel();
                div.ID = "nek1_" + ids;
                div.Controls.Add(new LiteralControl(e.Row.Cells[1].Text.Trim()));
                e.Row.Cells[1].Text = "";
                e.Row.Cells[1].Controls.Add(div);
                div = null;

            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
        }
    }






}