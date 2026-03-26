using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using intra_library;
using System.Data;


public partial class aspx_tabla_device : System.Web.UI.Page
{
    funciones obj;

    protected void Page_Load(object sender, EventArgs e)
    {
        obj = new funciones();
        try
        {
            if (obj.conexion("cons", "select * from Tdispositivos with (nolock) order by id"))
            {
                if (obj.dt.Rows.Count < 1)
                {
                    Response.Write("Sin Datos");
                    obj.dt.Dispose();
                    return;
                }
                else
                {
                    gv.DataSource = obj.dt;
                    gv.DataBind();
                    obj.dt.Dispose();
                }
            }
            else
            {
                Response.Write(obj.error);
                obj.dt.Dispose();
                return;
            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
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
                    //gv.HeaderRow.Cells[0].Text = "Archivos";
                    //gv.HeaderRow.Cells[0].HorizontalAlign = HorizontalAlign.Center;
                }

                /*String ids = e.Row.Cells[0].Text.ToString();
                Panel div = new Panel();
                div.ID = "nek0_" + ids;
                div.Controls.Add(new LiteralControl(e.Row.Cells[0].Text.Trim()));
                string ped = e.Row.Cells[0].Text;
                e.Row.Cells[0].Text = "";
                e.Row.Cells[0].Controls.Add(div);
                div = null;

                div = new Panel();
                div.ID = "nek1_" + ids;
                div.Controls.Add(new LiteralControl("<center><img id='" + ped + "' class='losbotones' width='25' height='25' src='../img/botonx.png' /></center>"));
                e.Row.Cells[1].Text = "";
                e.Row.Cells[1].Controls.Add(div);
                div = null;*/

            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
        }
    }


}