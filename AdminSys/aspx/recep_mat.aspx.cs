using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;
using System.Data;
using System.Data.SqlClient;
using intra_library;
using System.ServiceModel.Security;
using Gma.QrCodeNet.Encoding;
using Gma.QrCodeNet.Encoding.Windows.Render;
using System.Drawing;
using System.IO;
using System.Drawing.Imaging;
using System.Net.Mail;
using System.Net;
using System.Text;
using Microsoft.SqlServer.Server;
using System.Activities.Expressions;
using System.Activities.Statements;
using System.Security.Cryptography;
using System.Threading.Tasks;

public partial class aspx_recep_mat : System.Web.UI.Page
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
                if (cmd.Value == "editar") /*editar();*/
                if (cmd.Value == "borrar") borrar();
                if (!laberror.Visible) cmd.Value = "";

                llena_datos();
            }
            catch (Exception er)
            {
                Response.Write(er.ToString());
            }
        }
        else
        {
            //Response.Write(Request.QueryString["iduser"]);
            iduser.Value = Request.QueryString["iduser"];
        }        
    }

    protected void archivo_css()
    {
        Response.Write("<link rel='stylesheet' href='../css/estilorecepcion.css?t=" + DateTime.Now.Ticks + "' media='screen' />\n");
        Response.Write("<link rel='stylesheet' href='../css/aqua2.min.css?t=" + DateTime.Now.Ticks + "' media='screen' />\n");
        //Response.Write("<link rel='stylesheet' href='../css/estilorecepcion.css' media='screen' />");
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
                cad = "\n<div class='nano'>\n";

                for (i = 0; i < dt1.Rows.Count; i++)
                {
                    cad += "<div id='ct" + i + "' class='category'>\n";
                    cad += "<div class='statistic-wrap'>\n";
                    cad += "<div class='statistic'>\n";


                    cad += "<table border='0' cellspacing='0' cellpadding='3' style='border-collapse:collapse;'>\n";
                    cad += "<tr class='factfondo'>\n";
                    cad += "<td rowspan='2' class='elid'>" + dt1.Rows[i][0] + "</td>\n";
                    //cad += "<td><img height='35' width='120' src='../img/facturatitle.png' /></td>\n";
                    cad += "<td class='c0 elcolor'>Factura:</td>\n";
                    cad += "<td class='c1'>" + dt1.Rows[i][2] + "</td>\n";
                    cad += "<td class='espacio'></td>\n";
                    cad += "<td class='c2 elcolor'># de Solicitud:</td>\n";
                    cad += "<td class='c3'>" + dt1.Rows[i][5] + "</td>\n";
                    cad += "<td class='espacio'></td>\n";
                    cad += "<td class='c4 elcolor'>Enviar a:</td>\n";
                    cad += "<td class='c5'>" + dt1.Rows[i][7] + "</td>\n";
                    cad += "<td class='espacio'></td>\n";
                    cad += "<td class='c6 elcolor'>Iduser:</td>\n";
                    cad += "<td class='c7'>" + dt1.Rows[i][1] + "</td>\n";
                    cad += "<td class='espacio'></td>\n";
                    //cad += "<td class='c8 elcolor'>Enviar a:</td>\n";
                    //cad += "<td class='c9'>" + dt1.Rows[i][0] + "</td>\n";
                    //cad += "<td class='espacio'></td>\n";
                    cad += "<td class='c10 elcolor'>Fecha:</td>\n";
                    cad += "<td class='c11'>" + dt1.Rows[i][9] + "</td>\n";
                    ///////////////////cad += "<td rowspan='2'><a class='button' href='#popup'><img id='fotofact" + dt1.Rows[i][0] + "' class='elqr' alt='" + dt1.Rows[i][3] + "' height='60' src='../fotosfacturas/" + dt1.Rows[i][3] + "' /></a></td>\n";
                    cad += "<td rowspan='2'><a href='#m1-o' id='fotofactura" + dt1.Rows[i][0] + "'><img alt='../fotosfacturas/" + dt1.Rows[i][3] + "' height='35' width='120' src='../img/facturatitle.png' /></a></td>\n";
                    cad += "<td rowspan='2' class='cola'><a class='button' href='#popup'><img id='fotoqr" + dt1.Rows[i][0] + "' class='elqr' alt='qr_" + dt1.Rows[i][8].ToString().Replace(":", "_") + ".png' height='60' src='../qrrecepcion/qr_" + dt1.Rows[i][8].ToString().Replace(":", "_") + ".png' /></a><br/><center><font color='#CCCCCC'>Asignado:</font>&nbsp;&nbsp;" + dt1.Rows[i][11] + "</center></td>\n";
                    cad += "</tr>\n<tr class='artfondo'>\n";
                    //cad += "<td><img height='35' width='120' src='../img/artititle.png' /></td>\n";
                    cad += "<td class='r0 elcolor'>Fecha Factura:</td>\n";
                    cad += "<td class='r1'>" + dt1.Rows[i][4] + "</td>\n";
                    cad += "<td class='espacio'></td>\n";
                    cad += "<td class='r2 elcolor'>Orden de Compra:</td>\n";
                    cad += "<td class='r3'>" + dt1.Rows[i][6] + "</td>\n";
                    cad += "<td class='espacio'></td>\n";
                    cad += "<td class='r4 elcolor'>Tshow:</td>\n";
                    cad += "<td class='r5'>" + dt1.Rows[i][8] + "</td>\n";
                    cad += "<td class='espacio'></td>\n";
                    cad += "<td class='r6 elcolor'>Lista:</td>\n";
                    cad += "<td class='r7'><a href='#m1-o' id='detalle" + dt1.Rows[i][0] + "'><img class='showlista' height='35' width='120' src='../img/artititle.png' /></a></td>\n";
                    cad += "<td class='espacio'></td>\n";
                    //cad += "<td class='r8 elcolor'>Asignado:</td>\n";
                    //cad += "<td class='r9'>" + dt1.Rows[i][11] + "</td>\n";
                    //cad += "<td class='espacio'></td>\n";
                    cad += "<td class='r10 elcolor'>Hora:</td>\n";
                    cad += "<td class='r11'>" + dt1.Rows[i][10] + "</td>\n";                    
                    cad += "</tr>\n</table>\n";



                    cad += "</div>\n</div>\n";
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
            if (!insert_facebook())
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

    protected void editar()
    {
        obj = new funciones();
        try
        {
            laberror.Visible = false;
            if (!editar_facebook())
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
            string filtro="";

            if (elfiltro.Value == "id") filtro = "where cast(id as bigint) >= " + id1.Text.Trim() + " and cast(id as bigint) <= " + id2.Text.Trim();
            else if(elfiltro.Value == "factura") filtro = "where cast(factura as bigint) >= " + factura1.Text.Trim() + " and cast(factura as bigint) <= " + factura2.Text.Trim();
            else if (elfiltro.Value == "solicitud") filtro = "where cast(nsolicitud as bigint) >= " + solicitud1.Text.Trim() + " and cast(nsolicitud as bigint) <= " + solicitud2.Text.Trim();
            else if (elfiltro.Value == "norden") filtro = "where cast(ordendecompra as bigint) >= " + norden1.Text.Trim() + " and cast(ordendecompra as bigint) <= " + norden2.Text.Trim();
            else if (elfiltro.Value == "fechafactura") filtro = "where CONVERT(SmallDateTime, fechafactura, 103) between CONVERT(SmallDateTime, '" + fechafactura1.Text.Trim() + "', 103) and CONVERT(SmallDateTime, '" + fechafactura2.Text.Trim() + "', 103)";


            if (obj.conexion("cons", "select * from Tadminsysrecepcion with (nolock) " + filtro + " order by id desc"))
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

    protected void show_facebook2()
    {
        try
        {
            int i;
            bool entro = true;
            StringBuilder js = new StringBuilder();
            String inventario = "", categorias = "", cat, cad, cad2, primero;

            obj = new funciones();

            lacaja.Visible = true;
            lacaja2.Visible = true;

            //combos inventario
            if (obj.conexion("cons", "select * from Tadminsysinventario with (nolock) order by categoria,id"))
            {
                if (obj.dt.Rows.Count < 1)
                {
                    Response.Write("<center>Sin Datos</center>");
                    obj.dt.Dispose();
                    lacaja.Visible = false;
                    lacaja2.Visible = false;
                }
                else
                {
                    dt1 = obj.dt.Copy();
                    obj.dt.Dispose();

                    inventario = "var inventario = [\n";
                    categorias = "var categorias = [\n";
                    cat = dt1.Rows[0][1].ToString();
                    categorias += "['" + dt1.Rows[0][1] + "'],";
                    primero = dt1.Rows[0][1].ToString();

                    cad = "\n<div id='combo1' class='container'>\n<div class='dropdown'>\n<div class='select'>\n<span id='categotitle'>" + primero + "</span>\n</div>\n<ul id='catego' class='dropdown-menu'>\n<li id='" + primero + "'>" + primero + "</li>\n";
                    cad2 = "\n<div id='combo2' class='container'>\n<div class='dropdown'>\n<div class='select'>\n<span id='productotitle'>";

                    for (i = 0; i < dt1.Rows.Count; i++)
                    {
                        if (cat != dt1.Rows[i][1].ToString())
                        {
                            cat = dt1.Rows[i][1].ToString();
                            categorias += "['" + dt1.Rows[i][1] + "'],";
                            cad += "<li id='" + dt1.Rows[i][1] + "'>" + dt1.Rows[i][1] + "</li>\n";

                        }

                        inventario += "['" + dt1.Rows[i][1] + "', '" + dt1.Rows[i][2] + "'],";

                        if (primero == dt1.Rows[i][1].ToString())
                        {
                            if (entro)
                            {
                                cad2 += dt1.Rows[i][2] + "</span>\n</div>\n<ul id='producto' class='dropdown-menu'>\n";
                                entro = false;
                            }

                            cad2 += "<li id='" + dt1.Rows[i][2] + "'>" + dt1.Rows[i][2] + "</li>\n";

                        }
                    }

                    cad += "</ul>\n</div>\n</div>\n\n<br/><br/>\n\n";
                    cad2 += "</ul>\n</div>\n</div>\n";
                    combosinventario.Controls.Add(new LiteralControl(cad + cad2));
                    inventario = inventario.Substring(0, (inventario.Length - 1));
                    inventario += "\n];\n\n";
                    categorias = categorias.Substring(0, (categorias.Length - 1));
                    categorias += "\n];\n\n";
                    js.Append(categorias + inventario);
                    Response.Write(js);
                    js.Clear();
                    inventario = "";
                }
            }
            else
            {
                Response.Write("<center>" + obj.error + "</center>");
                obj.dt.Dispose();
                lacaja.Visible = false;
                lacaja2.Visible = false;
            }

            //llenado de ubicacion

            entro = true;

            if (obj.conexion("cons", "select ubicacion from Tadminsysubi with (nolock) order by ubicacion"))
            {
                if (obj.dt.Rows.Count < 1)
                {
                    Response.Write("<center>Sin Datos</center>");
                    obj.dt.Dispose();
                }
                else
                {
                    dt1 = obj.dt.Copy();
                    obj.dt.Dispose();
                    cad = "\n<div class='container'>\n<div class='dropdown'>\n<div class='select'>\n<span id='ubititle'>";

                    for (i = 0; i < dt1.Rows.Count; i++)
                    {
                        if (entro)
                        {
                            cad += dt1.Rows[i][0].ToString() + "</span>\n</div>\n<ul id='elubi' class='dropdown-menu'>\n";
                            entro = false;
                        }

                        cad += "<li id='" + dt1.Rows[i][0].ToString() + "'>" + dt1.Rows[i][0].ToString() + "</li>\n";
                    }

                    cad += "</ul>\n</div>\n</div>\n";
                    comboubi.Controls.Add(new LiteralControl(cad));
                }
            }
            else
            {
                Response.Write("<center>" + obj.error + "</center>");
                obj.dt.Dispose();
            }
        }
        catch (Exception er)
        {
            Response.Write("<center>" + er.ToString() + "</center>");
        }
    }

    private bool insert_facebook()
    {
        DateTime hoy = DateTime.Now;
        string nombrearchivo, tshow, tshow2;
        int min, hor, dia, mes, seg, anio;
        int minute, hour, day, month, sec, year;
        minute = DateTime.Now.Minute;
        hour = DateTime.Now.Hour;
        day = DateTime.Now.Day;
        month = DateTime.Now.Month;
        sec = DateTime.Now.Second;
        year = DateTime.Now.Year;

        try
        {
            nombrearchivo = hoy.ToString("dd") + "_" + hoy.ToString("mm") + "_" + hfotofactura.Value;
            mes = int.Parse(adecuar((month + 8)));
            dia = int.Parse(adecuar((day - 1)));
            hor = int.Parse(adecuar((hour + 4)));
            min = int.Parse(adecuar2((minute * 3)));
            seg = int.Parse(adecuar((sec + 3)));
            anio = int.Parse(adecuar((year - 41)));
            tshow = anio + ":" + mes + ":" + dia + ":" + seg + ":" + min + ":" + hor;
            tshow2 = "_" + anio + "_" + mes + "_" + dia + "_" + seg + "_" + min + "_" + hor;

            if (obj.conexion("mod", "insert into Tadminsysrecepcion values(" + iduser.Value + ",'" + tfactura.Text.Trim() + "','" + nombrearchivo + "','" + tfechafactura.Text.Trim() + "','" + tnsolicitud.Text.Trim() + "','" + tocompras.Text.Trim() + "','" + hubicacion.Value + "','" + tshow + "','" + (hoy.ToString("dd") + "/" + hoy.ToString("MM") + "/" + hoy.ToString("yyyy")) + "','" + (hoy.ToString("HH") + ":" + hoy.ToString("mm")) + "','No')"))
            {
                //////GET ID DE LA RECEPCION
                if (obj.conexion("cons", "select MAX(id) from Tadminsysrecepcion"))
                {
                    int maxid = int.Parse(obj.dt.Rows[0][0].ToString());

                    if (obj.conexion("mod", "update Tlistaproduct set idrecepcion=" + maxid + " where idrecepcion=9999999 and iduser=" + iduser.Value))
                    {
                        /////////UPLOAD FOTO FACTURA
                        if (!Directory.Exists(base.Server.MapPath("~/fotosfacturas/")))
                        {
                            Directory.CreateDirectory(Server.MapPath("~/fotosfacturas/"));
                        }
                        
                        if (!existe_archivo(nombrearchivo))
                        {
                            if (!fotofactura.HasFile)
                            {
                                laberror.Text = "No Hay Archivo";
                                laberror.Visible = true;
                                return false;
                            }
                            if (fotofactura.FileContent.Length < 1L)
                            {
                                laberror.Text = "Tama\x00f1o De Archivo Vacio";
                                laberror.Visible = true;
                                return false;
                            }
                            /*if ((fotofactura.FileName.IndexOf('(') != -1) || (fotofactura.FileName.IndexOf(')') != -1))
                            {
                                laberror.Text = "No Se Permite Parentesis en Los Nombres De Archivo De Las Fotos";
                                laberror.Visible = true;
                                return false;
                            }*/
                            /*if (!(Path.GetExtension(fotofactura.FileName.ToLower()) == ".gif") && !(Path.GetExtension(fotofactura.FileName.ToLower()) == ".png") && !(Path.GetExtension(fotofactura.FileName.ToLower()) == ".jpg"))
                            {
                                laberror.Text = "Extensi\x00f3n De Archivo Diferente De .gif, .png, .jpg";
                                laberror.Visible = true;
                                return false;
                            }*/

                            fotofactura.SaveAs(base.Server.MapPath(@".\..\fotosfacturas" + @"\" + nombrearchivo));
                        }
                        else
                        {
                            Response.Write("<br/><br/><center>" + nombrearchivo + " ya existe...</center><br/><br/>");
                        }

                        //////QR RECEPCION
                        QrEncoder QRencode = new QrEncoder(ErrorCorrectionLevel.H);
                        QrCode QRCode = new QrCode();
                        QRencode.TryEncode(tshow, out QRCode);
                        GraphicsRenderer renderer = new GraphicsRenderer(new FixedCodeSize(400, QuietZoneModules.Zero), Brushes.Black, Brushes.White);
                        MemoryStream ms = new MemoryStream();
                        renderer.WriteToStream(QRCode.Matrix, ImageFormat.Png, ms);
                        var ImgTemp = new Bitmap(ms);
                        var imagen = new Bitmap(ImgTemp, new Size(new Point(200, 200)));

                        if (!Directory.Exists(base.Server.MapPath("~/qrrecepcion/")))
                        {
                            Directory.CreateDirectory(Server.MapPath("~/qrrecepcion/"));
                        }

                        if (!existe_archivo2("qr" + tshow2 + ".png"))
                        {
                            imagen.Save(base.Server.MapPath("~/qrrecepcion/qr" + tshow2 + ".png"), ImageFormat.Png);
                        }
                        else
                        {
                            Response.Write("<br/><br/><center>qr" + tshow + ".png" + " ya existe...</center><br/><br/>");
                        }

                        return true;
                    }
                    else
                    {
                        Response.Write("Error update Tlistaproduct: " + obj.error);
                        return false;
                    }
                }
                else
                {
                    Response.Write("<center>" + obj.error + "</center>");
                    obj.dt.Dispose();
                    return false;
                }
            }
            else
            {
                error = "Error insertar Tadminsysrecepcion: " + obj.error;
                obj.error = null;
                return false;
            }
        }
        catch (Exception er)
        {
            error = er.ToString();
            obj = null;
            return false;
        }
    }


    private String adecuar(int valor)
    {
        if (valor.ToString().Length < 2) return "0" + valor.ToString();
        else return valor.ToString();
    }

    private String adecuar2(int valor)
    {
        if (valor.ToString().Length == 1) return "00" + valor.ToString();
        else if (valor.ToString().Length == 2) return "0" + valor.ToString();
        else return valor.ToString();
    }

    private bool existe_archivo(String cad)
    {
        return File.Exists(System.Web.HttpContext.Current.Server.MapPath("~/fotosfacturas/" + cad));
    }

    private bool existe_archivo2(String cad)
    {
        return File.Exists(System.Web.HttpContext.Current.Server.MapPath("~/qrrecepcion/" + cad));
    }
    
    private bool existe_archivo3(String cad)
    {
        return File.Exists(System.Web.HttpContext.Current.Server.MapPath("~/qrarticulo/" + cad));
    }

    private bool editar_facebook()
    {
        funciones obj = new funciones();
        if (obj.conexion("mod", "update Tadminsysrecepcion set factura='" + tfactura.Text.Trim() + "',fechafactura='" + tfechafactura.Text.Trim() + "',nsolicitud='" + tnsolicitud.Text.Trim() + "',ordendecompra='" + tocompras.Text.Trim() + "',categoria='" + hcategoria.Value + "',producto='" + hproducto.Value + "',cantidad=" + tcantidad.Text.Trim() + ",marcaproducto='" + tmarcaprod.Text.Trim() + "',serial='" + tserial.Text.Trim() + "',ubitosend='" + hubicacion.Value + "' where id=" + ids.Value))
        {
            return true;
        }
        else
        {
            error = "Error editar Tadminsysrecepcion: " + obj.error;
            obj.error = null;
            return false;
        }
    }

    private bool borrar_facebook(int ids)
    {
        funciones obj = new funciones();
        int i;
        error = "";
        
        //borrar registro de la recepcion
        if (obj.conexion("mod", "delete from Tadminsysrecepcion where id=" + ids))
        {
            //return true;
        }
        else
        {
            error = "Error borrar Tadminsysrecepcion: " + obj.error;
            //obj.error = null;
            //return false;
        }

        //borrar imagenes QR's de la lista de articulos que si tienen QR's
        if (obj.conexion("cons", "select serial from Tlistaproduct where idrecepcion=" + ids + " and QR='Si'"))
        {
            for (i = 0; i < obj.dt.Rows.Count; i++)
            {
                if (existe_archivo3("qr" + obj.dt.Rows[i][0] + ".png"))
                {
                    File.Delete(base.Server.MapPath("~/qrarticulo/qr" + obj.dt.Rows[i][0] + ".png"));
                }                
            }

            obj.dt.Dispose();
        }

        //borrar registro de la lista de articulos
        if (obj.conexion("mod", "delete from Tlistaproduct where idrecepcion=" + ids))
        {
            //return true;
        }
        else
        {
            error += "Error borrar Tlistaproduct: " + obj.error;
            //obj.error = null;
            //return false;
        }

        //borrar imagen factura de recepcion
        if (existe_archivo(lafoto.Value))
        {
            File.Delete(base.Server.MapPath("~/fotosfacturas/" + lafoto.Value));
        }

        //borrar imagen QR de recepcion
        if (existe_archivo2(laqr.Value))
        {
            File.Delete(base.Server.MapPath("~/qrrecepcion/" + laqr.Value));
        }
        

        return false;
    }






    /*
    drop table Tadminsyscatego
    drop table Tadminsysinventario
    drop table Tadminsysrecepcion
    drop table Tlistaproduct

    drop table Tadminsyspersoport
    drop table Tadminsysubi



    create table Tadminsyscatego(
    id int identity,
    categoria varchar(50) unique
    )

    create table Tadminsysinventario(
    id int identity,
    categoria varchar(50),
    articulo_producto varchar(50)
    )

    create table Tadminsysrecepcion(
    id bigint identity,
    iduser int,
    factura varchar(50),
    fotofactura varchar(50),
    fechafactura varchar(20),
    nsolicitud varchar(50),
    ordendecompra varchar(50),
    ubitosend varchar(100),
    tshow varchar(50),
    fecha varchar(20),
    hora varchar(20),
    asignado varchar(2)
    )

    create table Tlistaproduct(
id bigint identity,
iduser int,
idrecepcion int,
categoria varchar(50),
producto varchar(50),
cantidad int,
marcaproducto varchar(100),
serial varchar(80),
QR varchar(2),
entregado varchar(2)
)

    create table Tadminsyspersoport(
    id int identity,
    nombres varchar(50),
    apellidos varchar(50),
    email varchar(30),
    tel varchar(50),
    ubicacion varchar(100),
    tshow varchar(50),
    login varchar(15),
    pass varchar(15) unique,
    fecha varchar(20),
    hora varchar(20)
    )

    create table Tadminsysubi(
    id int identity,
    ubicacion varchar(100) unique
    )

    select * from Tadminsyscatego
    select * from Tadminsysinventario
    select * from Tadminsysrecepcion
    select * from Tlistaproduct

    select * from Tadminsyspersoport
    select * from Tadminsysubi

    */

















}

