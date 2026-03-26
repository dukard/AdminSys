using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;
using System.Data;
using System.Data.SqlClient;
using intra_library;
using DocumentFormat.OpenXml.Office.Word;
using System.IO;
using iText.Html2pdf;
using iText.Kernel.Pdf;
using iText.Layout;
using iText.Layout.Element;
using System.Text;
using iText.Kernel.Geom;
using System.Net;

public partial class aspx_detalleartprod : System.Web.UI.Page
{
    DataTable dt1;
    funciones obj;
    string error;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack)
        {
            if (cmd.Value == "htmltopdf") convertir();
        }
        else
        {
            //Response.Write(Request.QueryString["idrecepcion"]);
            obj = new funciones();
            try
            {
                idrecepcion.Value = Request.QueryString["idrecepcion"];
                if (obj.conexion("cons", "select * from Tlistaproduct with (nolock) where idrecepcion=" + idrecepcion.Value + " order by id"))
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
    }


    protected void convertir()
    {
        try
        {
            if (!Directory.Exists(base.Server.MapPath("~/pdfsfiles/")))
            {
                Directory.CreateDirectory(Server.MapPath("~/pdfsfiles/"));
            }

            if (existe_archivo(idrecepcion.Value + ".pdf"))
            {
                File.Delete(System.Web.HttpContext.Current.Server.MapPath("~/pdfsfiles/" + idrecepcion.Value + ".pdf"));
            }

            ConverterProperties properties = new ConverterProperties();
            properties.SetBaseUri(System.Web.HttpContext.Current.Server.MapPath("~/qrarticulo"));
            //properties.SetBaseUri(System.Web.HttpContext.Current.Server.MapPath("~"));
            PdfWriter writer = new PdfWriter(System.Web.HttpContext.Current.Server.MapPath("~/pdfsfiles/" + idrecepcion.Value + ".pdf"));
            PdfDocument pdf = new PdfDocument(writer);
            //////pdf.SetDefaultPageSize(PageSize.LETTER.Rotate());
            pdf.SetDefaultPageSize((PageSize)PageSize.LETTER.ApplyMargins(0, 0, 0, 0, false)); ///???????????
            pdf.SetTagged();

            HtmlConverter.ConvertToPdf(codigo.Value, pdf, properties);

            WebClient user = new WebClient();
            Byte[] filebuffer = user.DownloadData(System.Web.HttpContext.Current.Server.MapPath("~/pdfsfiles/" + idrecepcion.Value + ".pdf"));
            if (filebuffer != null)
            {
                Response.ContentType = "application/pdf";
                Response.AddHeader("content-length", filebuffer.Length.ToString());
                Response.BinaryWrite(filebuffer);
            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
        }
    }

    private bool existe_archivo(String cad)
    {
        return File.Exists(System.Web.HttpContext.Current.Server.MapPath("~/pdfsfiles/" + cad));
    }


    protected void data_enlace(object sender, GridViewRowEventArgs e)
    {
        try
        {
            if (e.Row.DataItemIndex > -1)
            {
                if (e.Row.DataItemIndex == 0)
                {
                    gv.HeaderRow.Cells[0].Text = "Id";
                    gv.HeaderRow.Cells[0].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[1].Text = "Iduser";
                    gv.HeaderRow.Cells[1].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[2].Text = "Idrecepcion";
                    gv.HeaderRow.Cells[2].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[3].Text = "Categoria";
                    gv.HeaderRow.Cells[3].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[4].Text = "Producto";
                    gv.HeaderRow.Cells[4].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[5].Text = "Cantidad";
                    gv.HeaderRow.Cells[5].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[6].Text = "Marca/Producto";
                    gv.HeaderRow.Cells[6].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[7].Text = "Serial";
                    gv.HeaderRow.Cells[7].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[8].Text = "QR";
                    gv.HeaderRow.Cells[8].HorizontalAlign = HorizontalAlign.Left;
                    //gv.HeaderRow.Cells[9].Text = "Entregado";
                    //gv.HeaderRow.Cells[9].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[9].Text = "";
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
                string serial = e.Row.Cells[7].Text.Trim();
                div.Controls.Add(new LiteralControl(e.Row.Cells[7].Text.Trim()));
                e.Row.Cells[7].Text = "";
                e.Row.Cells[7].Controls.Add(div);
                div = null;

                string QR = e.Row.Cells[8].Text.Trim();

                if ((QR=="Si")&&(serial.Trim()!=""))
                {
                    div = new Panel();
                    div.ID = "nek8_" + ids;
                    //div.Controls.Add(new LiteralControl("<img width='300' src='http://prospectos.carone.com.mx:8880/adminsys/qrarticulo/" + QR + "' />"));
                    div.Controls.Add(new LiteralControl("<img width='80' src='../qrarticulo/qr" + serial + ".png' />"));
                    e.Row.Cells[8].Text = "";
                    e.Row.Cells[8].Controls.Add(div);
                    div = null;
                }
                else
                {
                    div = new Panel();
                    div.ID = "nek8_" + ids;
                    div.Controls.Add(new LiteralControl(e.Row.Cells[8].Text.Trim()));
                    e.Row.Cells[8].Text = "";
                    e.Row.Cells[8].Controls.Add(div);
                    div = null;
                }

                div = new Panel();
                div.ID = "nek9_" + ids;
                div.Controls.Add(new LiteralControl(""));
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

    /*
     select * from Tlistaproduct

select * from Tadminsysrecepcion

drop table Tlistaproduct

drop table Tadminsysrecepcion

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
hora varchar(20)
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
     */





}