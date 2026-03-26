using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;
using System.Data;
using System.Data.SqlClient;
using intra_library;
using System.IO;
using System.ServiceModel.Security;

public partial class aspx_categorias : System.Web.UI.Page
{
    DataTable dt1;
    funciones obj;
    string error;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack)
        {
            try
            {
                if (cmd.Value == "nuevo") nuevo();
                if (cmd.Value == "editar") editar();
                if (cmd.Value == "borrar") borrar();
                if (!laberror.Visible)
                {
                    cmd.Value = "";
                    llena_datos();
                }
            }
            catch (Exception er)
            {
                Response.Write(er.ToString());
            }
        }
        else
        {
            llena_datos();
        }
    }

    protected void Page_Init(object sender, System.EventArgs e)
    {
        Page.Header.Controls.Add(new LiteralControl("<link rel='stylesheet' href='../css/estilocategorias.css?t=" + DateTime.Now.Ticks + "' media='screen' />"));
        //Page.Header.Controls.Add(new LiteralControl("<link rel='stylesheet' href='../css/estilocategorias.css?t=<%= DateTime.Now.Ticks %>' media='screen' />"));
        //Page.Header.Controls.Add(new LiteralControl("<link rel='stylesheet' href='../css/estilocategorias.css' media='screen' />"));
    }



    protected void llena_datos()
    {
        obj = new funciones();
        try
        {
            if (show_facebook())
            {
                int i;
                string cad = "";

                cad = "\n<div class='nano'>\n";

                for (i = 0; i < dt1.Rows.Count; i++)
                {
                    cad += "<div id='ct" + i + "' class='category'>\n";
                    cad += "<div class='statistic-wrap'>\n";
                    cad += "<div style='width:50px;' class='statistic'>" + dt1.Rows[i][0].ToString() + "</div>\n";
                    cad += "<div style='width:500px;' class='statistic'>" + dt1.Rows[i][1].ToString() + "</div>\n";
                    cad += "</div>\n";
                    cad += "<div class='links-wrap'>\n";
                    cad += "<div id='t" + i + "' class='toggle'><img id='imgt" + i + "' width='28' height='40' src='../img/fle9.png' /></div>\n";
                    cad += "<div class='links'>\n";
                    cad += "<a href='#'><img id='new" + dt1.Rows[i][0].ToString() + "' width='30' height='30' src='../img/add.png' /></a>\n";
                    cad += "<a href='#'><img id='edition" + dt1.Rows[i][0].ToString() + "' alt='" + i + "' width='30' height='30' src='../img/folder_yellow.png' /></a>\n";
                    cad += "<a href='#'><img id='delete" + dt1.Rows[i][0].ToString() + "' width='30' height='30' src='../img/botonx.png' /></a>\n";
                    cad += "</div>\n";
                    cad += "</div>\n";
                    cad += "</div>\n";
                }

                cad += "</div>\n";

                obj.dt.Dispose();

                tablon.Controls.Add(new LiteralControl(cad));
                obj = null;
            }
            else
            {
                if (error == "Sin Datos")
                {
                    //pan3.Visible = false;
                    //snuevo.Visible = false;
                    //lacaja.Visible = false;
                    cmd.Value = "nada";
                    Response.Write("<br /><br /><br /><center><input id='boton' type='button' style='background: #087501; outline: none !important; border-radius: 10px; font-size: 20px; padding: 10px; border: 0; color: #FFFFFF;cursor:pointer; ' value='Nuevo' onclick='nuevo();' /></center>");
                    obj = null;
                }
                else
                {
                    Response.Write(error);
                    //laberror.Text = error;
                    obj.dt.Dispose();
                    obj = null;
                }
            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
            obj = null;
        }
    }

    protected void nuevo()
    {
        obj = new funciones();
        try
        {
            laberror.Text = "";
            laberror.Visible = false;
            if (!insert_facebook(tcategoria.Text.Trim()))
            {
                Response.Write(error);
                //laberror.Text = error;
            }

            //pan3.Visible = true;
            obj = null;

        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
            //laberror.Text = er.ToString();
            obj = null;
        }
    }

    protected void editar()
    {
        obj = new funciones();
        try
        {
            laberror.Visible = false;
            if (!editar_facebook(tcategoria.Text.Trim()))
            {
                Response.Write(error);
            }

            pan3.Visible = true;
            obj = null;
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
            obj = null;
        }
    }

    protected void borrar()
    {
        obj = new funciones();
        try
        {
            laberror.Visible = false;
            if (!borrar_facebook(int.Parse(ids.Value)))
            {
                Response.Write(error);
            }

            //pan3.Visible = true;
            obj = null;

        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
            obj = null;
        }
    }



    private bool show_facebook()
    {
        try
        {
            if (obj.conexion("cons", "select * from Tadminsyscatego with (nolock) order by categoria"))
            {
                if (obj.dt.Rows.Count < 1)
                {
                    error = "Sin Datos";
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

    private bool insert_facebook(String categoria)
    {
        if (obj.conexion("mod", "insert into Tadminsyscatego values('" + categoria + "')"))
        {
            return true;
        }
        else
        {
            error = "Error insertar Tadminsyscatego: " + obj.error;
            obj.error = null;
            return false;
        }
    }

    private bool editar_facebook(String categoria)
    {
        funciones obj = new funciones();
        if (obj.conexion("mod", "update Tadminsyscatego set categoria='" + categoria + "' where id=" + ids.Value))
        {
            return true;
        }
        else
        {
            error = "Error editar Tadminsyscatego: " + obj.error;
            obj.error = null;
            return false;
        }
    }

    private bool borrar_facebook(int ids)
    {
        funciones obj = new funciones();
        if (obj.conexion("mod", "delete from Tadminsyscatego where id=" + ids))
        {
            return true;
        }
        else
        {
            error = "Error borrar Tadminsyscatego: " + obj.error;
            obj.error = null;
            return false;
        }
    }















}




