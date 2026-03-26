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

public partial class aspx_soporte : System.Web.UI.Page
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
        Page.Header.Controls.Add(new LiteralControl("<link rel='stylesheet' href='../css/estilosoporte.css?t=" + DateTime.Now.Ticks + "' media='screen' />"));
        //Page.Header.Controls.Add(new LiteralControl("<link rel='stylesheet' href='../css/estilosoporte.css?t=<%= DateTime.Now.Ticks %>' media='screen' />"));
    }



    protected void llena_datos()
    {
        obj = new funciones();
        try
        {
            int i;
            string cad = "";

            if (show_facebook2())
            {
                /*ddl1.DataSource = dt1;
                dt1.Dispose();
                ddl1.DataValueField = "ubicacion";
                ddl1.DataTextField = "ubicacion";
                ddl1.DataBind();*/

                cad = "\n<div class='container'>\n<div class='dropdown'>\n<div class='select'>\n<span>Ubicacion</span>\n</div>\n<ul class='dropdown-menu'>\n";

                for (i = 0; i < dt1.Rows.Count; i++)
                {
                    cad += "<li id='" + dt1.Rows[i][0].ToString() + "'>" + dt1.Rows[i][0].ToString() + "</li>\n";
                }

                cad += "</ul>\n</div>\n</div>\n";

                obj.dt.Dispose();
                elcombo.Controls.Add(new LiteralControl(cad));
            }
            else
            {
                if (error == "Sin Datos")
                {
                    Response.Write("Sin Datos");
                }
                else
                {
                    Response.Write(error);
                    obj.dt.Dispose();
                }
            }



            if (show_facebook())
            {   
                cad = "\n<div class='nano'>\n";

                for (i = 0; i < dt1.Rows.Count; i++)
                {
                    cad += "<div id='ct" + i + "' class='category'>\n";
                    cad += "<div class='statistic-wrap'>\n";
                    cad += "<div id='id" + i + "' style='width:40px;' class='statistic'>" + dt1.Rows[i][0].ToString() + "</div>\n";
                    cad += "<div style='width:100px;' class='statistic'>" + dt1.Rows[i][1].ToString() + "</div>\n";
                    cad += "<div style='width:100px;' class='statistic'>" + dt1.Rows[i][2].ToString() + "</div>\n";
                    cad += "<div style='width:200px;' class='statistic'>" + dt1.Rows[i][3].ToString() + "</div>\n";
                    cad += "<div style='width:100px;' class='statistic'>" + dt1.Rows[i][4].ToString() + "</div>\n";
                    cad += "<div style='width:100px;' class='statistic'>" + dt1.Rows[i][5].ToString() + "</div>\n";
                    cad += "<div style='width:160px;' class='statistic'>" + dt1.Rows[i][6].ToString() + "</div>\n";
                    cad += "<div style='width:110px;' class='statistic'>" + dt1.Rows[i][7].ToString() + "</div>\n";
                    cad += "<div style='width:100px;' class='statistic'>" + dt1.Rows[i][8].ToString() + "</div>\n";
                    cad += "<div style='width:80px;' class='statistic'>" + dt1.Rows[i][9].ToString() + "</div>\n";
                    cad += "<div style='width:80px;' class='statistic'>" + dt1.Rows[i][10].ToString() + "</div>\n";
                    cad += "<div style='width:80px;' class='statistic'><img class='elqr' width='50' height='50' src='../qrsupport/qr_" + dt1.Rows[i][6].ToString().Replace(":","_") + ".png' /></div>\n";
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
            if (obj.conexion("cons", "select * from Tadminsyspersoport with (nolock) order by ubicacion,id"))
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

    private bool show_facebook2()
    {
        try
        {
            if (obj.conexion("cons", "select ubicacion from Tadminsysubi with (nolock) order by ubicacion"))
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

    private bool insert_facebook()
    {
        string fecha, hora, tshow,tshow2;
        int min, hor, dia, mes, seg, anio;
        int minute, hour, day, month, sec, year;
        minute = DateTime.Now.Minute;
        hour = DateTime.Now.Hour;
        day = DateTime.Now.Day;
        month = DateTime.Now.Month;
        sec = DateTime.Now.Second;
        year = DateTime.Now.Year;

        fecha = adecuar(day) + "/" + adecuar(month) + "/" + year;
        hora = adecuar(hour) + ":" + adecuar(minute) + ":" + adecuar(sec);
        //(hoy.ToString("dd") + "/" + hoy.ToString("MM") + "/" + hoy.ToString("yyyy")) + "','" + (hoy.ToString("HH") + ":" + hoy.ToString("mm"))

        mes = int.Parse(adecuar((month + 8)));
        dia = int.Parse(adecuar((day - 1)));
        hor = int.Parse(adecuar((hour + 4)));
        min = int.Parse(adecuar2((minute * 3)));
        seg = int.Parse(adecuar((sec + 3)));
        anio = int.Parse(adecuar((year - 41)));
        tshow = anio + ":" + mes + ":" + dia + ":" + seg + ":" + min + ":" + hor;
        tshow2 = "_" + anio + "_" + mes + "_" + dia + "_" + seg + "_" + min + "_" + hor;

        if (obj.conexion("mod", "insert into Tadminsyspersoport values('" + tnombres.Text.Trim() + "','" + tapellidos.Text.Trim() + "','" + temail.Text.Trim() + "','" + ttelefono.Text.Trim() + "','" + opcion.Value + "','" + tshow + "','" + Tlogin.Text.Trim() + "','" + Tpass.Text.Trim() + "','" + fecha + "','" + hora + "')"))
        {
            QrEncoder QRencode = new QrEncoder(ErrorCorrectionLevel.H);
            QrCode QRCode = new QrCode();
            QRencode.TryEncode(tshow, out QRCode);
            GraphicsRenderer renderer = new GraphicsRenderer(new FixedCodeSize(400, QuietZoneModules.Zero), Brushes.Black, Brushes.White);
            MemoryStream ms = new MemoryStream();
            renderer.WriteToStream(QRCode.Matrix, ImageFormat.Png, ms);
            var ImgTemp = new Bitmap(ms);
            var imagen = new Bitmap(ImgTemp, new Size(new Point(200, 200)));

            if (!Directory.Exists(base.Server.MapPath("~/qrsupport/")))
            {
                Directory.CreateDirectory(Server.MapPath("~/qrsupport/"));
            }

            if (!existe_archivo("qr" + tshow2 + ".png"))
            {
                imagen.Save(base.Server.MapPath("~/qrsupport/qr" + tshow2 + ".png"), ImageFormat.Png);
                StringBuilder builder3;

                if (temail.Text.Trim()!="")
                {
                    builder3 = new StringBuilder();
                    builder3.Append("<center>\n");
                    builder3.Append("<table cellpadding='5' cellspacing='0' border='0'>\n");
                    builder3.Append("<tbody>\n");
                    builder3.Append("<tr><td colspan='3' style='font-size:15px;background-color:#0c7fa8;color:#ffffff'>DATOS:</td></tr>\n");
                    builder3.Append("<tr><td bgcolor='#990099' align='right' style='font-family:Arial;font-weight:bold;color:#ffffff' width='300'>NOMBRES:</td><td bgcolor='#669999' align='left' style='font-family:Arial;color:#ccccff' width='300'>" + tnombres.Text.Trim() + "</td><td rowspan='16'><img src=cid:myImageID></td></tr>\n");
                    builder3.Append("<tr><td bgcolor='#990099' align='right' style='font-family:Arial;font-weight:bold;color:#ffffff' width='300'>APELLIDOS:</td><td bgcolor='#669999' align='left' style='font-family:Arial;color:#ccccff' width='300'>" + tapellidos.Text.Trim() + "</td></tr>\n");
                    builder3.Append("<tr><td bgcolor='#990099' align='right' style='font-family:Arial;font-weight:bold;color:#ffffff' width='300'>EMAIL:</td><td bgcolor='#669999' align='left' style='font-family:Arial;color:#ccccff' width='300'>" + temail.Text.Trim() + "</td></tr>\n");
                    builder3.Append("<tr><td bgcolor='#990099' align='right' style='font-family:Arial;font-weight:bold;color:#ffffff' width='300'>TELÉFONO:</td><td bgcolor='#669999' align='left' style='font-family:Arial;color:#ccccff' width='300'>" + ttelefono.Text.Trim() + "</td></tr>\n");
                    builder3.Append("<tr><td bgcolor='#990099' align='right' style='font-family:Arial;font-weight:bold;color:#ffffff' width='300'>UBICACIÓN:</td><td bgcolor='#669999' align='left' style='font-family:Arial;color:#ccccff' width='300'>" + opcion.Value + "</td></tr>\n");
                    builder3.Append("<tr><td bgcolor='#990099' align='right' style='font-family:Arial;font-weight:bold;color:#ffffff' width='300'>TSHOW:</td><td bgcolor='#669999' align='left' style='font-family:Arial;color:#ccccff' width='300'>" + tshow + "</td></tr>\n");
                    builder3.Append("<tr><td bgcolor='#990099' align='right' style='font-family:Arial;font-weight:bold;color:#ffffff' width='300'>LOGIN:</td><td bgcolor='#669999' align='left' style='font-family:Arial;color:#ccccff' width='300'>" + Tlogin.Text.Trim() + "</td></tr>\n");
                    builder3.Append("<tr><td bgcolor='#990099' align='right' style='font-family:Arial;font-weight:bold;color:#ffffff' width='300'>PASSWORD:</td><td bgcolor='#669999' align='left' style='font-family:Arial;color:#ccccff' width='300'>" + Tpass.Text.Trim() + "</td></tr>\n");
                    builder3.Append("<tr><td bgcolor='#990099' align='right' style='font-family:Arial;font-weight:bold;color:#ffffff' width='300'>FECHA:</td><td bgcolor='#669999' align='left' style='font-family:Arial;color:#ccccff' width='300'>" + fecha + "</td></tr>\n");
                    builder3.Append("<tr><td bgcolor='#990099' align='right' style='font-family:Arial;font-weight:bold;color:#ffffff' width='300'>HORA:</td><td bgcolor='#669999' align='left' style='font-family:Arial;color:#ccccff' width='300'>" + hora + "</td></tr>\n");
                    builder3.Append("</tbody>\n");
                    builder3.Append("</table>\n");

                    /*builder3.Append("<center><table background='https://i.ibb.co/PMfnWQ4/plantilla02.png' cellpadding='20' cellspacing='0' border='0' width='1200' height='600'>");
                    builder3.Append("<tr><td valign='top' align='left'><font size='4' face='arial' color='#FFFFFF'>¡Buen día!<br/><br/>");
                    builder3.Append("Utilizamos este medio para pedirle, si nos puede hacer el favor, de realizar la evaluación que acontinuación se presenta.<br/><br/><br/><br/>Éste es el vínculo para la Evaluación:");
                    builder3.Append("<a href='http://prospectos.carone.com.mx:8880/evaluaciones/index.aspx?ticket=" + tshow + "'>VINCULO 1</a><br><br>");
                    builder3.Append("Si el Vinculo no funciona, favor de ir a la siguiente dirección:<br><a href='http://192.168.11.171:8880/evaluaciones/index.aspx?ticket=" + tshow + "'>VINCULO 2</a>");
                    builder3.Append("<br/><br/></b></font></td></tr></table><br/><br/><br/><br/><img src=cid:myImageID></center>");
                    */

                    if (sendero("caronemsg@carone.com.mx", temail.Text.Trim(), "", "", "Alta de support", "",builder3.ToString(), "ansinaes", "qr" + tshow2 + ".png"))
                    {
                        //Response.Write("<br/><br/><center>Correo Enviado a:&nbsp;&nbsp;&nbsp;" + pedazos2[1] + "&nbsp;&nbsp;&nbsp;" + pedazos2[2] + "</center><br/><br/>");
                    }
                    else
                    {
                        //Response.Write("<br/><br/><center>No se pudo enviar correo a:&nbsp;&nbsp;&nbsp;" + pedazos2[1] + "&nbsp;&nbsp;&nbsp;" + pedazos2[2] + "</center><br/><br/>");
                        //Response.Write("<br/><br/><center>" + error_sender + "<center><br/><br/>");
                    }
                }
            }
            else
            {
                Response.Write("<br/><br/><center>qr" + tshow + ".png" + " ya existe...</center><br/><br/>");
            }

            return true;
        }
        else
        {
            error = "Error insertar Tadminsyspersoport: " + obj.error;
            obj.error = null;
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
        return File.Exists(System.Web.HttpContext.Current.Server.MapPath("~/qrsupport/" + cad));
    }

    private bool editar_facebook()
    {
        funciones obj = new funciones();
        if (obj.conexion("mod", "update Tadminsyspersoport set nombres='" + tnombres.Text.Trim() + "',apellidos='" + tapellidos.Text.Trim() + "',email='" + temail.Text.Trim() + "',tel='" + ttelefono.Text.Trim() + "',ubicacion='" + opcion.Value + "',login='" + Tlogin.Text.Trim() + "',pass='" + Tpass.Text.Trim() + "' where id=" + idedit.Value))
        {
            return true;
        }
        else
        {
            error = "Error editar Tadminsyspersoport: " + obj.error;
            obj.error = null;
            return false;
        }
    }

    private bool borrar_facebook(int ids)
    {
        funciones obj = new funciones();

        //borrar imagen QR de id de la persona de soporte
        if (obj.conexion("cons", "select tshow from Tadminsyspersoport where id=" + ids))
        {
            String tshow2 = "_" + obj.dt.Rows[0][0].ToString().Replace(':', '_');

            if (existe_archivo("qr" + tshow2 + ".png"))
            {
                File.Delete(base.Server.MapPath("~/qrsupport/qr" + tshow2 + ".png"));
            }

            obj.dt.Dispose();
        }


        if (obj.conexion("mod", "delete from Tadminsyspersoport where id=" + ids))
        {
            return true;
        }
        else
        {
            error = "Error borrar Tadminsyspersoport: " + obj.error;
            obj.error = null;
            return false;
        }
    }


    private bool sendero(String from, String to, String cc, String bcc, String subject, String text, String html, String pass, String QRimage)
    {
        try
        {
            int i;
            MailMessage correo1 = new MailMessage();
            SmtpClient smtp1 = new SmtpClient();
            if (from == "") return false;
            else correo1.From = new MailAddress(from);
            if (to == "") return false;
            else
            {
                string[] para = Regex.Split(to, ",");
                for (i = 0; i < para.Length; i++)
                {
                    if (para[i].ToString() != "") correo1.To.Add(para[i]);
                }
            }
            if (cc != "")
            {
                string[] copias = Regex.Split(cc, ",");
                for (i = 0; i < copias.Length; i++)
                {
                    if (copias[i] != "") correo1.CC.Add(copias[i]);
                }
            }
            if (bcc != "")
            {
                string[] hiden_copias = Regex.Split(bcc, ",");
                for (i = 0; i < hiden_copias.Length; i++)
                {
                    if (hiden_copias[i] != "") correo1.Bcc.Add(hiden_copias[i]);
                }
            }

            //Add Image
            LinkedResource theEmailImage = new LinkedResource(base.Server.MapPath("~/qrsupport/" + QRimage));
            theEmailImage.ContentId = "myImageID";

            correo1.Subject = subject;
            AlternateView item = AlternateView.CreateAlternateViewFromString(text, null, "text/plain");
            AlternateView view2 = AlternateView.CreateAlternateViewFromString(html, null, "text/html");
            view2.LinkedResources.Add(theEmailImage);
            correo1.Body = "";
            correo1.IsBodyHtml = true;
            correo1.AlternateViews.Add(item);
            correo1.AlternateViews.Add(view2);
            correo1.Priority = MailPriority.Normal;

            //smtp1.Host = "192.168.11.97";
            smtp1.Host = "192.168.11.190";
            smtp1.Port = 25;

            smtp1.Credentials = new NetworkCredential(from, pass);
            smtp1.Send(correo1);
            correo1 = null;
            smtp1 = null;
            item = null;
            view2 = null;
            return true;
        }
        catch (Exception er)
        {
            return false;
        }
    }















}




