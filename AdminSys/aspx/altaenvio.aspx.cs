using DocumentFormat.OpenXml.Office.Word;
using DocumentFormat.OpenXml.Spreadsheet;
using intra_library;
using Org.BouncyCastle.Math;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class aspx_altaenvio : System.Web.UI.Page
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
                if (cmd.Value == "nuevo") nuevo();
            }
            catch (Exception er)
            {
                Response.Write("<center>" + er.ToString() + "</center>");
            }
        }
        else
        {
            //Response.Write(Request.QueryString["idrecepcion"]);
            if ((Request.QueryString["idrecepcion"] != null) || (Request.QueryString["idrecepcion"] != ""))
            {
                idrecepcion.Value = Request.QueryString["idrecepcion"];
                todo.Visible = true;
                siguiente.Visible = false;
            }
        }

        llena_datos1();
    }

    protected void llena_datos1()
    {
        obj = new funciones();
        try
        {
            if (show_info1("select * from Tadminsysrecepcion where id=" + idrecepcion.Value + " order by id"))
            {
                labid.Text = dt1.Rows[0][0].ToString();
                labfactura.Text = dt1.Rows[0][2].ToString();
                labsolicitud.Text = dt1.Rows[0][5].ToString();
                labocompra.Text = dt1.Rows[0][6].ToString();
                labubicacion.Text = dt1.Rows[0][7].ToString();
                labasignado.Text = dt1.Rows[0][11].ToString();                
                dt1.Dispose();
            }
            else
            {
                if (obj.error != "Sin Datos")
                {
                    Response.Write(obj.error);
                }
            }

            if (show_info1("select id,nombres,apellidos from Tadminsyspersoport order by id"))
            {
                int i;
                bool entro = true;
                string cad = "\n<div class='container'>\n<div class='dropdown'>\n<div class='select'>\n<span id='soportetitle'>";

                for (i = 0; i < dt1.Rows.Count; i++)
                {
                    if (entro)
                    {
                        cad += dt1.Rows[i][1] + " " + dt1.Rows[i][2] + "</span>\n</div>\n<ul id='elsoporte' class='dropdown-menu'>\n";
                        entro = false;
                    }

                    if (i == 0) soporte.Value = dt1.Rows[i][0].ToString();

                    cad += "<li id='" + dt1.Rows[i][0].ToString() + "'>" + dt1.Rows[i][1] + " " + dt1.Rows[i][2] + "</li>\n";
                }

                cad += "</ul>\n</div>\n</div>\n";
                combosoporte.Controls.Add(new LiteralControl(cad));
                dt1.Dispose();
            }
            else
            {
                if (obj.error != "Sin Datos")
                {
                    Response.Write(obj.error);
                }
            }

            if (show_info1("select * from Tlistaproduct where idrecepcion=" + idrecepcion.Value + " order by id"))
            {
                gv.DataSource = dt1;
                dt1.Dispose();
                gv.DataBind();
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

    private bool show_info1(String sql)
    {
        try
        {
            if (obj.conexion("cons", sql))
            {
                if (obj.dt.Rows.Count < 1)
                {
                    Response.Write("<center>Sin Datos</center>");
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
                Response.Write("<center>" + obj.error + "</center>");
                return false;
            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
            return false;
        }
    }


    protected void data_enlace(object sender, GridViewRowEventArgs e)
    {
        try
        {
            if (e.Row.DataItemIndex > -1)
            {
                string ids, QR, serial, SVG; 
                SVG = "<svg width='18px' height='18px' viewBox='0 0 18 18'><path d='M1,9 L1,3.5 C1,2 2,1 3.5,1 L14.5,1 C16,1 17,2 17,3.5 L17,14.5 C17,16 16,17 14.5,17 L3.5,17 C2,17 1,16 1,14.5 L1,9 Z'></path><polyline points='1 9 7 14 15 4'></polyline></svg>";

                if (e.Row.DataItemIndex == 0)
                {
                    gv.HeaderRow.Cells[0].Text = "Id";
                    gv.HeaderRow.Cells[0].HorizontalAlign = HorizontalAlign.Left;
                    //gv.HeaderRow.Cells[1].Text = "IdUser";
                    gv.HeaderRow.Cells[1].Text = "";
                    gv.HeaderRow.Cells[1].HorizontalAlign = HorizontalAlign.Left;
                    //gv.HeaderRow.Cells[2].Text = "IdRecepcion";
                    gv.HeaderRow.Cells[2].Text = "";
                    gv.HeaderRow.Cells[2].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[3].Text = "Categoria";
                    gv.HeaderRow.Cells[3].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[4].Text = "Producto";
                    gv.HeaderRow.Cells[4].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[5].Text = "Cant.";
                    gv.HeaderRow.Cells[5].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[6].Text = "Marca";
                    gv.HeaderRow.Cells[6].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[7].Text = "Serial";
                    gv.HeaderRow.Cells[7].HorizontalAlign = HorizontalAlign.Left;
                    //gv.HeaderRow.Cells[8].Text = "QR";
                    gv.HeaderRow.Cells[8].Text = "";
                    gv.HeaderRow.Cells[8].HorizontalAlign = HorizontalAlign.Left;
                    //gv.HeaderRow.Cells[9].Text = "Entregado";
                    gv.HeaderRow.Cells[9].Text = "<center><div class='checkbox-wrapper-ansina'><input type='checkbox' id='cbx-0'><label for='cbx-0' class='check'>" + SVG + "</label></div></center>";
                    gv.HeaderRow.Cells[9].HorizontalAlign = HorizontalAlign.Left;
                }
                
                Panel div = new Panel();
                ids = e.Row.Cells[0].Text.ToString();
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

                div = new Panel();
                div.ID = "nek2_" + ids;
                div.Controls.Add(new LiteralControl(e.Row.Cells[2].Text.Trim()));
                e.Row.Cells[2].Text = "";
                e.Row.Cells[2].Controls.Add(div);
                div = null;

                div = new Panel();
                div.ID = "nek3_" + ids;
                div.Controls.Add(new LiteralControl(e.Row.Cells[3].Text.Trim()));
                e.Row.Cells[3].Text = "";
                e.Row.Cells[3].Controls.Add(div);
                div = null;

                div = new Panel();
                div.ID = "nek4_" + ids;
                div.Controls.Add(new LiteralControl(e.Row.Cells[4].Text.Trim()));
                e.Row.Cells[4].Text = "";
                e.Row.Cells[4].Controls.Add(div);
                div = null;

                div = new Panel();
                div.ID = "nek5_" + ids;
                div.Controls.Add(new LiteralControl(e.Row.Cells[5].Text.Trim()));
                e.Row.Cells[5].Text = "";
                e.Row.Cells[5].Controls.Add(div);
                div = null;

                div = new Panel();
                div.ID = "nek6_" + ids;
                div.Controls.Add(new LiteralControl(e.Row.Cells[6].Text.Trim()));
                e.Row.Cells[6].Text = "";
                e.Row.Cells[6].Controls.Add(div);
                div = null;

                div = new Panel();
                div.ID = "nek7_" + ids;
                serial = e.Row.Cells[7].Text.Trim();
                div.Controls.Add(new LiteralControl(e.Row.Cells[7].Text.Trim()));
                e.Row.Cells[7].Text = "";
                e.Row.Cells[7].Controls.Add(div);
                div = null;

                /*div = new Panel();
                div.ID = "nek8_" + ids;
                div.Controls.Add(new LiteralControl(e.Row.Cells[8].Text.Trim()));
                e.Row.Cells[8].Text = "";
                e.Row.Cells[8].Controls.Add(div);
                div = null;*/

                QR = e.Row.Cells[8].Text.Trim();

                if ((QR == "Si") && (serial.Trim() != ""))
                {
                    div = new Panel();
                    div.ID = "nek8_" + ids;
                    //div.Controls.Add(new LiteralControl("<img width='300' src='http://prospectos.carone.com.mx:8880/adminsys/qrarticulo/" + QR + "' />"));
                    //div.Controls.Add(new LiteralControl("<img width='60' style='margin:10px;' src='../qrarticulo/qr" + serial + ".png' />"));
                    div.Controls.Add(new LiteralControl("<a class='button' href='#popup'><img width='60' class='elqr' style='margin:10px;' src='../qrarticulo/qr" + serial + ".png' /></a><br/>Entregado:&nbsp;" + e.Row.Cells[9].Text.Trim()));
                    e.Row.Cells[8].Text = "";
                    e.Row.Cells[8].Controls.Add(div);
                    div = null;
                }
                else
                {
                    div = new Panel();
                    div.ID = "nek8_" + ids;
                    div.Controls.Add(new LiteralControl(e.Row.Cells[8].Text.Trim() + "<br/> Entregado:&nbsp; " + e.Row.Cells[9].Text.Trim()));
                    e.Row.Cells[8].Text = "";
                    e.Row.Cells[8].Controls.Add(div);
                    div = null;
                }
                                
                div = new Panel();
                div.ID = "nek9_" + ids;
                div.Controls.Add(new LiteralControl("<center><div class='checkbox-wrapper-ansina'><input type='checkbox' id='cbx-" + ids + "'><label for='cbx-" + ids + "' class='check'>" + SVG + "</label></div></center>"));
                e.Row.Cells[9].Text = "";
                e.Row.Cells[9].Controls.Add(div);
                div = null;
            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
        }
    }

    protected void nuevo()
    {
        obj = new funciones();
        try
        {
            DateTime hoy = DateTime.Now;
            int minute, hour, day, month, year;
            minute = DateTime.Now.Minute;
            hour = DateTime.Now.Hour;
            day = DateTime.Now.Day;
            month = DateTime.Now.Month;
            year = DateTime.Now.Year;

            if (obj.conexion("mod", "insert into Tenvios values(" + soporte.Value + "," + idrecepcion.Value + ",'" + labocompra.Text + "','" + nombre1.Text.Trim() + "','" + email1.Text.Trim() + "','" + puesto1.Text.Trim() + "','" + nombre2.Text.Trim() + "','" + email2.Text.Trim() + "','" + puesto2.Text.Trim() + "','" + articulos.Value + "','','','','" + (hoy.ToString("dd") + "/" + hoy.ToString("MM") + "/" + hoy.ToString("yyyy")) + "','" + (hoy.ToString("HH") + ":" + hoy.ToString("mm")) + "')"))
            {
                if (obj.conexion("mod", "update Tadminsysrecepcion set asignado='Si' where id=" + idrecepcion.Value))
                {
                    todo.Visible = false;
                    siguiente.Visible = true;
                }
                else
                {
                    Response.Write("Error update asignado a Tadminsysrecepcion: " + obj.error);
                }
            }
            else
            {
                Response.Write("Error insertar Tenvios: " + obj.error);
                obj.error = null;
            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
        }
    }



    /*
     * 
 drop table Tenvios
     
create table Tenvios(
id int identity,
idsoporte int,
idrecepcion int,
numerodeorden varchar(20),
nombre1 varchar(100),
email1 varchar(50),
puesto1 varchar(100),
nombre2 varchar(100),
email2 varchar(50),
puesto2 varchar(100),
lista1 varchar(200),
lista2 varchar(200),
firma1 varchar(50),
firma2 varchar(50),
fecha varchar(10),
hora varchar(5)
)
     */

    /*
     
    select * from Tenvios

select * from Tadminsysrecepcion where id=2

update Tadminsysrecepcion set asignado='No' where id=2
     
     */

}