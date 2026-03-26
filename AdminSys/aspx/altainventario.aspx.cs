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
using System.Activities.Expressions;

public partial class aspx_altainventario : System.Web.UI.Page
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
                if (!laberror.Visible) cmd.Value = "";

                llena_datos();
            }
            catch (Exception er)
            {
                Response.Write(er.ToString());
            }
        }

        llena_combos();

    }

    protected void Page_Init(object sender, System.EventArgs e)
    {
        Page.Header.Controls.Add(new LiteralControl("<link rel='stylesheet' href='../css/estiloinventario.css?t=" + DateTime.Now.Ticks + "' media='screen' />"));
        //Page.Header.Controls.Add(new LiteralControl("<link rel='stylesheet' href='../css/estiloinventario.css?t=<%= DateTime.Now.Ticks %>' media='screen' />"));
        //Page.Header.Controls.Add(new LiteralControl("<link rel='stylesheet' href='../css/estiloinventario.css' media='screen' />"));
    }

    protected void llena_combos()
    {
        obj = new funciones();
        try
        {
            int i;
            string cad = "", cad2 = "";           

            //llenado los comboboxes

            if (show_info())
            {
                cad2 = "<div class='dropdown'><div class='select1'><span>Seleccione Categoria:</span></div><input type='hidden' name='gender'><ul class='dropdown-menu'>";
                cad2 += "<li id='Todas'>Todas</li>";

                cad = "\n<div class='custom-select'>\n";
                cad += "<button type='button' class='select-button' role='combobox' aria-labelledby='select button' aria-haspopup='listbox' aria-expanded='false' aria-controls='select-dropdown'>\n";
                cad += "<span class='selected-value'>Selecciona Categoria</span><span class='arrow'></span>\n";
                cad += "</button>\n";
                cad += "<ul class='select-dropdown' role='listbox' id='select-dropdown'>\n";

                for (i = 0; i < dt1.Rows.Count; i++)
                {
                    cad += "<li role='option'>\n";
                    cad += "<input type='radio' id='" + dt1.Rows[i][0].ToString() + "' name='selcategoria' />\n";
                    cad += "<label for='" + dt1.Rows[i][0].ToString() + "'>" + dt1.Rows[i][0].ToString() + "</label>\n";
                    cad += "</li>\n";

                    cad2 += "<li id='" + dt1.Rows[i][0].ToString() + "'>" + dt1.Rows[i][0].ToString() + "</li>";
                }

                cad += "</ul>\n";
                cad += "</div>\n";
                obj.dt.Dispose();
                elcombo.Controls.Add(new LiteralControl(cad));

                cad2 += "</ul></div>";
                elcombo2.Controls.Add(new LiteralControl(cad2));
            }

            obj = null;
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
            obj = null;
        }
    }


    protected void llena_datos()
    {
        obj = new funciones();
        try
        {
            int i;
            string cad = "";

            if (show_facebook())
            {
                //llenado de la tabla
                cad = "\n<div class='nano'>\n";

                for (i = 0; i < dt1.Rows.Count; i++)
                {
                    cad += "<div id='ct" + i + "' class='category'>\n";
                    cad += "<div class='statistic-wrap'>\n";
                    cad += "<div style='width:50px;' class='statistic'>" + dt1.Rows[i][0].ToString() + "</div>\n";
                    cad += "<div style='width:250px;' class='statistic'>" + dt1.Rows[i][1].ToString() + "</div>\n";
                    cad += "<div style='width:600px;' class='statistic'>" + dt1.Rows[i][2   ].ToString() + "</div>\n";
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
            }
            else
            {
                if (error == "Sin Datos")
                {
                    cmd.Value = "nada";
                    Response.Write("<br /><br /><br /><center><input id='boton' type='button' style='background: #087501; outline: none !important; border-radius: 10px; font-size: 20px; padding: 10px; border: 0; color: #FFFFFF;cursor:pointer; ' value='Nuevo' onclick='nuevo();' /></center>");
                    obj = null;
                }
                else
                {
                    Response.Write(error);
                    obj.dt.Dispose();
                    obj = null;
                }
            }

            obj = null;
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
            if (!insert_facebook(opseleccionado.Value, hartprod.Value))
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
            if (!editar_facebook(opseleccionado.Value, hartprod.Value))
            {
                Response.Write(error);
            }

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
            string filtro;

            if ((filtro4.Value == "") || (filtro4.Value == "Todas")) filtro = "";
            else filtro = "where categoria='" + filtro4.Value + "'";


            if (obj.conexion("cons", "select * from Tadminsysinventario with (nolock) " + filtro + " order by categoria,id"))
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

    private bool insert_facebook(String categoria,String artprod)
    {
        if (obj.conexion("mod", "insert into Tadminsysinventario values('" + categoria + "','" + artprod + "')"))
        {
            return true;
        }
        else
        {
            error = "Error insertar Tadminsysinventario: " + obj.error;
            obj.error = null;
            return false;
        }
    }

    private bool editar_facebook(String opcion_sel, String artprod)
    {
        funciones obj = new funciones();
        if (obj.conexion("mod", "update Tadminsysinventario set categoria='" + opcion_sel + "', articulo_producto='" + artprod + "' where id=" + ids.Value))
        {
            return true;
        }
        else
        {
            error = "Error editar Tadminsysinventario: " + obj.error;
            obj.error = null;
            return false;
        }
    }

    private bool borrar_facebook(int ids)
    {
        funciones obj = new funciones();
        if (obj.conexion("mod", "delete from Tadminsysinventario where id=" + ids))
        {
            return true;
        }
        else
        {
            error = "Error borrar Tadminsysinventario: " + obj.error;
            obj.error = null;
            return false;
        }
    }

    private bool show_info()
    {
        try
        {
            obj = new funciones();

            if (obj.conexion("cons", "select categoria from Tadminsyscatego with (nolock) order by categoria"))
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















}




