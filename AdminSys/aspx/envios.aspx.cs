using DocumentFormat.OpenXml.Drawing.Diagrams;
using DocumentFormat.OpenXml.Office.Word;
using Gma.QrCodeNet.Encoding.Windows.Render;
using intra_library;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Data.SqlTypes;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class aspx_envios : System.Web.UI.Page
{
    DataTable dt1, aux1, aux2, aux3, aux4;
    funciones obj;
    string error = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        string comando="";

        if (Page.IsPostBack)
        {
            if (cmd.Value == "Borrar") delete_envio();
        }
        else
        {
            //Response.Write(Request.QueryString["id1"] + " - " + Request.QueryString["id2"] + " - " + Request.QueryString["norden1"] + " - " + Request.QueryString["norden2"] );
            if ((Request.QueryString["quien"] != null) && (Request.QueryString["quien"] != ""))
            {
                quien.Value = Request.QueryString["quien"].ToString();
            }
        }

        if (quien.Value == "id") comando = "select * from Tenvios where id>=" + Request.QueryString["id1"] + " and id<=" + Request.QueryString["id2"] + " order by id desc";
        if (quien.Value == "norden") comando = "select * from Tenvios where CAST(numerodeorden AS INT)>=" + Request.QueryString["norden1"] + " and CAST(numerodeorden AS INT)<=" + Request.QueryString["norden2"] + " order by id desc";
        
        if(comando!="") llena_datos(comando);
    }


    protected void llena_datos(String sql)
    {
        obj = new funciones();
        int i, j;
        string recepciones = "", soportes = "", cad = "", registrosoporte, registrorecepcion, registroarticulo, tabla_articulos, tabla_envios,tabla_factura,tabla_soporte, imagen;
        string[] pedazo_soporte, pedazo_recepcion, lista1, articulo;

        try
        {
            grilla.Controls.Clear();

            //obtener idsoportes de Tenvios
            if (show_info("select distinct idsoporte from Tenvios"))
            {
                if (dt1.Rows.Count > 0)
                {
                    for (i = 0; i < dt1.Rows.Count; i++) soportes += dt1.Rows[i][0] + ",";
                    if (soportes != "") soportes = soportes.Substring(0, (soportes.Length - 1));
                }
                dt1.Dispose();
            }
            else
            {
                if (obj.error != "Sin Datos")
                {
                    Response.Write(obj.error);
                }

                return;
            }

            //Tadminsyspersoport
            if (show_info("select * from Tadminsyspersoport where id in (" + soportes + ")"))
            {
                if (dt1.Rows.Count > 0)
                {
                    aux3 = dt1.Copy();
                    dt1.Dispose();
                }
            }
            else
            {
                if (obj.error != "Sin Datos")
                {
                    Response.Write(obj.error);
                }

                return;
            }

            //Tenvios
            if (show_info(sql))
            {
                if (dt1.Rows.Count > 0)
                {
                    aux1 = dt1.Copy();
                    dt1.Dispose();

                    for (i = 0; i < aux1.Rows.Count; i++)
                    {
                        recepciones += aux1.Rows[i][0] + ",";
                    }

                    if (recepciones != "") recepciones = recepciones.Substring(0, (recepciones.Length - 1));
                }
            }
            else
            {
                if (obj.error != "Sin Datos")
                {
                    Response.Write(obj.error);
                }

                return;
            }

            //Tadminsysrecepcion
            if (show_info("select * from Tadminsysrecepcion where id in (" + recepciones + ")"))
            {
                if (dt1.Rows.Count > 0)
                {
                    aux2 = dt1.Copy();
                    dt1.Dispose();
                }
            }
            else
            {
                if (obj.error != "Sin Datos")
                {
                    Response.Write(obj.error);
                }

                return;
            }

            //Tlistaproduct
            if (show_info("select * from Tlistaproduct where idrecepcion in (" + recepciones + ")"))
            {
                if (dt1.Rows.Count > 0)
                {
                    aux4 = dt1.Copy();
                    dt1.Dispose();
                }
            }
            else
            {
                if (obj.error != "Sin Datos")
                {
                    Response.Write(obj.error);
                }

                return;
            }

            //////////////////////////

            for (i = 0; i < aux1.Rows.Count; i++)
            {
                registrosoporte = registro_soporte(int.Parse(aux1.Rows[i][1].ToString()));
                registrorecepcion = registro_recepcion(int.Parse(aux1.Rows[i][2].ToString()));

                if ((registrosoporte != "") && (registrorecepcion != ""))
                {
                    pedazo_soporte = registrosoporte.Split('|');
                    pedazo_recepcion = registrorecepcion.Split('|');

                    cad += "<button class='accordion'>\n";
                    cad += "<table border='0' cellspacing='0' cellpadding='0'><tr><td class='encb0'>IdEnvio:&nbsp;</td><td>" + aux1.Rows[i][0] + "</td><td width='25'></td><td class='encb0'>IdRecepción:&nbsp;</td><td>" + aux1.Rows[i][2] + "</td><td width='25'></td><td class='encb0'>No. De Orden:&nbsp;</td><td>" + aux1.Rows[i][3] + "</td><td width='25'></td><td class='encb0'>Factura:&nbsp;</td><td>" + pedazo_recepcion[2] + "</td><td width='25'></td><td class='encb0'>Solicitud:&nbsp;</td><td>" + pedazo_recepcion[5] + "</td><td width='25'></td><td class='encb0'>Soporte:&nbsp;</td><td>" + pedazo_soporte[1] + "</td><td width='25'><td class='encb0'>Nombre:&nbsp;</td><td>" + aux1.Rows[i][4] + "</td><td width='25'></td><td class='encb0'>Ubicación:&nbsp;</td><td>" + pedazo_recepcion[7] + "</td></tr></table>";
                    cad += "</button>\n";
                    cad += "<div class='panel'>\n";

                    //tabla_articulos = "<table style='margin-left:10px;margin-bottom:15px;' cellspacing='0' cellpadding='10' border='0'>\n<tr>\n";
                    tabla_articulos = "<table cellspacing='0' cellpadding='10' border='0'>\n<tr>\n";
                    tabla_articulos += "<th style='border-top-left-radius: 10px;'>Id</th><th>Producto</th><th>Cantidad</th><th>Marca</th><th>Serial</th><th>QR</th><th style='border-top-right-radius:10px;'>Status</th>\n</tr>\n";
                    

                    if (aux1.Rows[i][10].ToString().Trim() != "")
                    {
                        lista1=aux1.Rows[i][10].ToString().Trim().Split('|');

                        for (j = 0; j < lista1.Length; j++)
                        {
                            imagen = "";
                            registroarticulo = busca_articulo(int.Parse(lista1[j]));

                            if (registroarticulo != "")
                            {
                                articulo=registroarticulo.Split('|');

                                if ((articulo[8] == "Si")&&(articulo[7] != "")) imagen = "<a class='button' href='#popup'><img width='60' alt='' class='elqr' src='../qrarticulo/qr" + articulo[7] + ".png' /></a>";

                                    if (j == (lista1.Length - 1)) tabla_articulos += "<tr class='pintada'>\n<td style='border-bottom-left-radius: 10px;'>" + articulo[0] + "</td><td>" + articulo[4] + "</td><td>" + articulo[5] + "</td><td>" + articulo[6] + "</td><td>" + articulo[7] + "</td><td>" + imagen + "</td><td style='border-bottom-right-radius: 10px;'>" + articulo[9] + "</td></tr>\n";
                                    else tabla_articulos += "<tr class='pintada'>\n<td>" + articulo[0] + "</td><td>" + articulo[4] + "</td><td>" + articulo[5] + "</td><td>" + articulo[6] + "</td><td>" + articulo[7] + "</td><td>" + imagen + "</td><td>" + articulo[9] + "</td></tr>\n";

                            }                            
                        }


                    }

                    tabla_articulos += "</table>\n";

                    tabla_soporte = "<table style='margin-bottom:10px;' cellspacing='0' cellpadding='5' border='0'>\n<tr>\n";
                    tabla_soporte += "<td style='background:rgb(6,46,5,0.6);border-top-left-radius: 20px;border-bottom-left-radius: 20px;'>Soporte:&nbsp;</td>\n";
                    tabla_soporte += "<td class='pintada'><a class='button' href='#popup'><img id='soporteqr" + pedazo_soporte[0] + "' class='elqr' alt='qr_" + pedazo_soporte[6].ToString().Replace(":", "_") + ".png' width='70' height='70' src='../qrsupport/qr_" + pedazo_soporte[6].ToString().Replace(":","_") + ".png' /></a></td>\n";
                    tabla_soporte += "<td class='pintada'>\n";
                    tabla_soporte += "<table border='0'><tr><td align='right'>Nombre:&nbsp;</td><td align='left'>" + pedazo_soporte[1] + " " + pedazo_soporte[2] + "</td></tr><tr><td align='right'>Email:&nbsp;</td><td align='left'>" + pedazo_soporte[3] + "</td></tr><tr><td align='right'>Teléfono:&nbsp;</td><td align='left'>" + pedazo_soporte[4] + "</td></tr><tr><td align='right'>Ubicación:&nbsp;</td><td align='left'>" + pedazo_soporte[5] + "</td></tr></table>\n";
                    tabla_soporte += "</td>\n";
                    tabla_soporte += "<td class='pintada' style='padding:50px;border-top-right-radius:20px;border-bottom-right-radius:20px;'>FIRMA</td>";
                    tabla_soporte += "</tr>\n</table>";

                    tabla_envios = "<table cellspacing='0' cellpadding='5' border='0'>\n";
                    tabla_envios += "<tr>\n<td style='background:rgb(6,46,5,0.6);border-top-left-radius: 20px;border-bottom-left-radius: 20px;' rowspan='8'>Entrega:</td><td class='pintada2' style='color:#666666;' align='right'>Nombre1:&nbsp;</td><td class='pintada2' align='left'>" + aux1.Rows[i][4] + "</td><td class='pintada2' style='padding:50px;border-top-right-radius: 20px;border-bottom-right-radius:20px;' rowspan='8'>FIRMA</td></tr>\n";
                    tabla_envios += "<tr class='pintada2'>\n<td style='color:#666666;' align='right'>Email1:</td><td align='left'>" + aux1.Rows[i][5] + "</td></tr>\n";
                    tabla_envios += "<tr class='pintada2'>\n<td style='color:#666666;' align='right'>Puesto1:</td><td align='left'>" + aux1.Rows[i][6] + "</td></tr>\n";
                    tabla_envios += "<tr class='pintada2'>\n<td style='color:#666666;' align='right'>Nombre2:</td><td align='left'>" + aux1.Rows[i][7] + "</td></tr>\n";
                    tabla_envios += "<tr class='pintada2'>\n<td style='color:#666666;' align='right'>Email12:</td><td align='left'>" + aux1.Rows[i][8] + "</td></tr>\n";
                    tabla_envios += "<tr class='pintada2'>\n<td style='color:#666666;' align='right'>Puesto2:</td><td align='left'>" + aux1.Rows[i][9] + "</td></tr>\n";
                    tabla_envios += "<tr class='pintada2'>\n<td style='color:#666666;' align='right'>Fecha:</td><td align='left'>" + aux1.Rows[i][14] + "</td></tr>\n";
                    tabla_envios += "<tr class='pintada2'>\n<td style='color:#666666;' align='right'>Hora:</td><td align='left'>" + aux1.Rows[i][15] + "</td></tr>\n";
                    tabla_envios += "</table>";

                    tabla_factura = "<table style='margin-bottom:10px;' cellspacing='0' cellpadding='5' border='0'>\n<tr>\n";
                    tabla_factura += "<td style='background:rgb(6,46,5,0.6);border-top-left-radius: 20px;border-bottom-left-radius: 20px;'>Recepcion:&nbsp;</td>\n";
                    tabla_factura += "<td class='pintada'><a class='button' href='#popup'><img id='fotoqr" + pedazo_recepcion[0] + "' class='elqr' alt='qr_" + pedazo_recepcion[8].ToString().Replace(":", "_") + ".png' height='60' src='../qrrecepcion/qr_" + pedazo_recepcion[8].ToString().Replace(":", "_") + ".png' /></a></td>\n";
                    tabla_factura += "<td class='pintada'><a href='#m1-o' id='fotofactura" + pedazo_recepcion[0] + "'><img alt='../fotosfacturas/" + pedazo_recepcion[3] + "' height='45' width='130' src='../img/facturatitle.png' /></a></td>\n";
                    tabla_factura += "<td class='pintada' style='border-top-right-radius: 20px;border-bottom-right-radius: 20px;'>\n";
                    tabla_factura += "<table border='0'><tr><td align='right'>Fecha Factura:&nbsp;</td><td align='left'>" + pedazo_recepcion[4] + "</td></tr><tr><td align='right'>Fecha:&nbsp;</td><td align='left'>" + pedazo_recepcion[9] + "</td></tr><tr><td align='right'>Hora:&nbsp;</td><td align='left'>" + pedazo_recepcion[10] + "</td></tr></table>\n";
                    tabla_factura += "</td>\n";
                    tabla_factura += "</tr>\n</table>";

                    cad += "<table style='margin-top:18px;padding:10px;' cellspacing='0' cellpadding='0' border='0'>\n";
                    cad += "<tr valign='top'>\n";
                    cad += "<td width='60%'><div style='display:flex;align-items:center;'><img id='" + aux1.Rows[i][0] + "|" + aux1.Rows[i][2] + "' class='bborrar' style='margin-right:50px;cursor:pointer;' height='50' alt='' src='../img/boton_green_borrar.png'/> " + tabla_factura + "</div></td>\n";
                    cad += "<td>" + tabla_soporte + "</td>\n";
                    cad += "</tr><tr valign='top'>\n";
                    cad += "<td>" + tabla_articulos + "</td>\n";
                    cad += "<td>" + tabla_envios + "</td>\n";
                    cad += "</tr></table>\n";

                    /*****cad += "<table style='margin-top:18px;padding:10px;' cellspacing='0' cellpadding='0' border='1'>\n";
                    cad += "<tr valign='top'>\n";
                    cad += "<td width='60%'>" + tabla_factura + "</td>\n";
                    cad += "<td rowspan='2'>" + tabla_soporte + tabla_envios + "</td>\n";
                    cad += "</tr><tr>\n";
                    cad += "<td>" + tabla_articulos + "</td>\n";
                    cad += "</tr></table>\n";****/

                    cad += "</div>\n\n";
                }
            }

            grilla.Controls.Add(new LiteralControl(cad));
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
            obj = null;
        }
    }

    protected string registro_soporte(int idsoporte)
    {
        int i;

        for (i = 0; i < aux3.Rows.Count; i++)
        {
            if (int.Parse(aux3.Rows[i][0].ToString()) == idsoporte)
            {
                return aux3.Rows[i][0].ToString() + "|" + aux3.Rows[i][1].ToString() + "|" + aux3.Rows[i][2].ToString() + "|" + aux3.Rows[i][3].ToString() + "|" + aux3.Rows[i][4].ToString() + "|" + aux3.Rows[i][5].ToString() + "|" + aux3.Rows[i][6].ToString() + "|" + aux3.Rows[i][7].ToString() + "|" + aux3.Rows[i][8].ToString() + "|" + aux3.Rows[i][9].ToString() + "|" + aux3.Rows[i][10].ToString();
            }
        }

        return "";
    }

    protected string registro_recepcion(int idrecepcion)
    {
        int i;

        for (i = 0; i < aux2.Rows.Count; i++)
        {
            if (int.Parse(aux2.Rows[i][0].ToString()) == idrecepcion)
            {
                return aux2.Rows[i][0].ToString() + "|" + aux2.Rows[i][1].ToString() + "|" + aux2.Rows[i][2].ToString() + "|" + aux2.Rows[i][3].ToString() + "|" + aux2.Rows[i][4].ToString() + "|" + aux2.Rows[i][5].ToString() + "|" + aux2.Rows[i][6].ToString() + "|" + aux2.Rows[i][7].ToString() + "|" + aux2.Rows[i][8].ToString() + "|" + aux2.Rows[i][9].ToString() + "|" + aux2.Rows[i][10].ToString() + "|" + aux2.Rows[i][11].ToString();
            }
        }

        return "";
    }

    protected string busca_articulo(int idarticulo)
    {
        int i;

        for (i = 0; i < aux4.Rows.Count; i++)
        {
            if (int.Parse(aux4.Rows[i][0].ToString()) == idarticulo)
            {
                return aux4.Rows[i][0].ToString() + "|" + aux4.Rows[i][1].ToString() + "|" + aux4.Rows[i][2].ToString() + "|" + aux4.Rows[i][3].ToString() + "|" + aux4.Rows[i][4].ToString() + "|" + aux4.Rows[i][5].ToString() + "|" + aux4.Rows[i][6].ToString() + "|" + aux4.Rows[i][7].ToString() + "|" + aux4.Rows[i][8].ToString() + "|" + aux4.Rows[i][9].ToString();
            }
        }

        return "";
    }

    private bool show_info(String sql)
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

    protected void delete_envio()
    {
        obj = new funciones();
        try
        {
            if (!borrar_facebook())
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

    private bool borrar_facebook()
    {
        funciones obj = new funciones();
        error = "";

        string[] pedazo = ids.Value.Split('|');


        if (obj.conexion("mod", "delete from Tenvios where id=" + pedazo[0]))
        {
            if (obj.conexion("mod", "update Tadminsysrecepcion set asignado='No' where id=" + pedazo[1]))
            {
                return true;
            }
            else
            {
                Response.Write("Error update asignado a Tadminsysrecepcion: " + obj.error);
                return false;
            }
        }
        else
        {
            error = "Error borrar Tenvios: " + obj.error;
            obj.error = null;
            return false;
        }
    }



    /*
     
     select * from Tadminsysrecepcion

select * from Tenvios

select * from Tlistaproduct

select * from Tadminsyspersoport

    select * from psw_logistica_adminsys

     */



}