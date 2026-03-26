using System;
using System.Collections.Generic;
using System.Security.Principal;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Newtonsoft.Json;
using System.Text.RegularExpressions;
using System.Data;
using System.Data.SqlClient;
using intra_library;
using System.Activities.Statements;
using Gma.QrCodeNet.Encoding;
using Gma.QrCodeNet.Encoding.Windows.Render;
using System.Drawing;
using System.IO;
using System.Drawing.Imaging;

public partial class aspx_altaarticulo : System.Web.UI.Page
{
    DataTable dt1;
    funciones obj;
    string error, comando, iduser, cadjson;

    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            funciones obj = new funciones();

            if (Page.IsPostBack)
            {
                if (cmd.Value == "borrar") borrar();
                if (cmd.Value == "editar") editar();
            }
            else
            {
                comando = Request.QueryString["comando"];
                iduser = Request.QueryString["iduser"];
                hiduser.Value = iduser;
                cadjson = Request.QueryString["cadjson"];


                if (comando == "reset")
                {
                    if (obj.conexion("mod", "delete from Tlistaproduct where idrecepcion=9999999 and iduser=" + iduser))
                    {

                    }
                    else
                    {
                        Response.Write("Error borrar Tlistaproduct: " + obj.error);
                        obj.error = null;
                    }
                }
                else if (comando == "anexar")
                {
                    //Response.Write(Request.QueryString["cadjson"]);
                    articuloproducto artproduct = JsonConvert.DeserializeObject<articuloproducto>(cadjson);
                    //Response.Write(artproduct.categoria + "<br/>" + artproduct.producto + "<br/>" + artproduct.cantidad + "<br/>" + artproduct.marcaproducto + "<br/>" + artproduct.serial);

                    obj = new funciones();


                    if ((artproduct.QR == "Si")&&(artproduct.serial.Trim() != ""))
                    {
                        if (obj.conexion("cons", "select * from Tlistaproduct where serial='" + artproduct.serial + "'"))
                        {
                            if (obj.dt.Rows.Count < 1)
                            {
                                if (obj.conexion("mod", "insert into Tlistaproduct values(" + iduser + ",9999999,'" + artproduct.categoria + "','" + artproduct.producto + "'," + artproduct.cantidad + ",'" + artproduct.marcaproducto + "','" + artproduct.serial + "','" + artproduct.QR + "','No')"))
                                {
                                    //////QR RECEPCION
                                    QrEncoder QRencode = new QrEncoder(ErrorCorrectionLevel.H);
                                    QrCode QRCode = new QrCode();
                                    QRencode.TryEncode(artproduct.serial, out QRCode);
                                    GraphicsRenderer renderer = new GraphicsRenderer(new FixedCodeSize(400, QuietZoneModules.Zero), Brushes.Black, Brushes.White);
                                    MemoryStream ms = new MemoryStream();
                                    renderer.WriteToStream(QRCode.Matrix, ImageFormat.Png, ms);
                                    var ImgTemp = new Bitmap(ms);
                                    var imagen = new Bitmap(ImgTemp, new Size(new Point(200, 200)));

                                    if (!Directory.Exists(base.Server.MapPath("~/qrarticulo/")))
                                    {
                                        Directory.CreateDirectory(Server.MapPath("~/qrarticulo/"));
                                    }

                                    if (!existe_archivo3("qr" + artproduct.serial + ".png"))
                                    {
                                        imagen.Save(base.Server.MapPath("~/qrarticulo/qr" + artproduct.serial + ".png"), ImageFormat.Png);
                                    }
                                    else
                                    {
                                        Response.Write("<br/><br/><center>qr" + artproduct.serial + ".png" + " ya existe...</center><br/><br/>");
                                    }
                                }
                                else
                                {
                                    error = "Error insertar Tlistaproduct: " + obj.error;
                                    obj.error = null;
                                    Response.Write(error);
                                }
                            }
                            else
                            {
                                error = "Serial del Artículo Repetido...";
                                obj.dt.Dispose();
                                Response.Write(error);
                            }
                        }
                        else
                        {
                            error = obj.error;
                            Response.Write(error);
                            obj.dt.Dispose();
                        }
                    }
                    else  //No QR
                    {
                        if (obj.conexion("mod", "insert into Tlistaproduct values(" + iduser + ",9999999,'" + artproduct.categoria + "','" + artproduct.producto + "'," + artproduct.cantidad + ",'" + artproduct.marcaproducto + "','" + artproduct.serial + "','" + artproduct.QR + "','No')"))
                        {
                        }
                        else
                        {
                            error = "Error insertar Tlistaproduct: " + obj.error;
                            obj.error = null;
                            Response.Write(error);
                        }

                    }

                    llena_datos();
                }

            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
        }        
    }

    private bool existe_archivo3(String cad)
    {
        return File.Exists(System.Web.HttpContext.Current.Server.MapPath("~/qrarticulo/" + cad));
    }

    protected void llena_datos()
    {        
        try
        {
            obj = new funciones();
            if (obj.conexion("cons", "select * from Tlistaproduct where idrecepcion=9999999 and iduser=" + hiduser.Value + " order by id"))
            {
                if (obj.dt.Rows.Count < 1)
                {
                    error = "Sin Datos";
                    obj.dt.Dispose();
                    gv.Visible = false;
                }
                else
                {
                    gv.DataSource = obj.dt;
                    obj.dt.Dispose();
                    gv.DataBind();
                    gv.Visible = true;
                }
            }
            else
            {
                error = obj.error;
                obj.dt.Dispose();
            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
        }
    }


    private void editar()
    {

    }

    private void borrar()
    {
        funciones obj = new funciones();
        if (obj.conexion("mod", "delete from Tlistaproduct where id=" + ids.Value))
        {

        }
        else
        {
            Response.Write("Error borrar Tlistaproduct: " + obj.error);
            obj.error = null;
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
                    gv.HeaderRow.Cells[0].Text = "Id";
                    gv.HeaderRow.Cells[0].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[1].Text = "";
                    gv.HeaderRow.Cells[2].Text = "";
                    gv.HeaderRow.Cells[3].Text = "Categoria";
                    gv.HeaderRow.Cells[3].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[4].Text = "Producto";
                    gv.HeaderRow.Cells[4].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[5].Text = "Cantidad";
                    gv.HeaderRow.Cells[5].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[6].Text = "Marca Producto";
                    gv.HeaderRow.Cells[6].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[7].Text = "Serial";
                    gv.HeaderRow.Cells[7].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[8].Text = "";
                    //gv.HeaderRow.Cells[8].HorizontalAlign = HorizontalAlign.Left;
                    gv.HeaderRow.Cells[9].Text = "";
                    //gv.HeaderRow.Cells[9].HorizontalAlign = HorizontalAlign.Left;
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
                div.Controls.Add(new LiteralControl(e.Row.Cells[7].Text.Trim()));
                e.Row.Cells[7].Text = "";
                e.Row.Cells[7].Controls.Add(div);
                div = null;


                div = new Panel();
                div.ID = "nek8_" + ids;
                div.Controls.Add(new LiteralControl(e.Row.Cells[8].Text.Trim()));
                e.Row.Cells[8].Text = "";
                e.Row.Cells[8].Controls.Add(div);
                div = null;

                div = new Panel();
                div.ID = "nek9_" + ids;
                //div.Controls.Add(new LiteralControl(e.Row.Cells[9].Text.Trim()));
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









}





public class articuloproducto
{
    public string iduser { get; set; }
    public string categoria { get; set; }
    public string producto { get; set; }
    public string cantidad { get; set; }
    public string marcaproducto { get; set; }
    public string serial { get; set; }
    public string QR { get; set; }
}