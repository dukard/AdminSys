using ClosedXML.Excel;
using DocumentFormat.OpenXml.Office.Word;
using Gma.QrCodeNet.Encoding;
using Gma.QrCodeNet.Encoding.Windows.Render;
using intra_library;
using System;
using System.Activities.Statements;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class aspx_importdevices : System.Web.UI.Page
{
     protected void Page_Load(object sender, EventArgs e)
    {
        Response.ExpiresAbsolute = DateTime.Now.AddDays(-1d);
        Response.Expires = -1500;
        Response.CacheControl = "no-cache";
        int k;
        DataTable dt1;
        funciones obj;

        if (Page.IsPostBack)
        {
            if ((cmd.Value == "importar")&&(valido.Value=="SI"))
            {
                try
                {
                    obj = new funciones();
                    DateTime hoy = DateTime.Now;
                    DataTable Texcel2 = (DataTable)Session["datatabla"];
                    Session.Remove("datatabla");

                    for (k = 0; k < Texcel2.Rows.Count; k++)
                    {
                        if (obj.conexion("mod", "insert into Tdispositivos values(" + iduser.Value + ",'" + Texcel2.Rows[k][0].ToString().Trim() + "','" + Texcel2.Rows[k][1].ToString().Trim() + "','" + Texcel2.Rows[k][2].ToString().Trim() + "','" + Texcel2.Rows[k][3].ToString().Trim() + "','" + Texcel2.Rows[k][4].ToString().Trim() + "','" + Texcel2.Rows[k][5].ToString().Trim() + "','" + Texcel2.Rows[k][6].ToString().Trim() + "','" + Texcel2.Rows[k][7].ToString().Trim() + "','" + Texcel2.Rows[k][8].ToString().Trim() + "','" + Texcel2.Rows[k][9].ToString().Trim() + "','" + Texcel2.Rows[k][10].ToString().Trim() + "','" + Texcel2.Rows[k][11].ToString().Trim() + "','" + Texcel2.Rows[k][12].ToString().Trim() + "','" + (hoy.ToString("dd") + "/" + hoy.ToString("MM") + "/" + hoy.ToString("yyyy")) + "','" + (hoy.ToString("HH") + ":" + hoy.ToString("mm") + ":" + hoy.ToString("ss")) + "')"))
                        {
                            status.Controls.Add(new LiteralControl(Texcel2.Rows[k][0] + " + " + Texcel2.Rows[k][1] + " + " + Texcel2.Rows[k][2] + " + " + Texcel2.Rows[k][3] + " + " + Texcel2.Rows[k][4] + " + " + Texcel2.Rows[k][5] + " + " + Texcel2.Rows[k][6] + " + " + Texcel2.Rows[k][7] + " + " + Texcel2.Rows[k][8] + " + " + Texcel2.Rows[k][9] + " + " + Texcel2.Rows[k][10] + " + " + Texcel2.Rows[k][11] + " + " + Texcel2.Rows[k][12] + " " + "<br><br>"));
                        }
                        else
                        {
                            status.Controls.Add(new LiteralControl("Error insertar Tdispositivos: " + obj.error + " --->"));
                            status.Controls.Add(new LiteralControl(Texcel2.Rows[k][0] + " + " + Texcel2.Rows[k][1] + " + " + Texcel2.Rows[k][2] + " + " + Texcel2.Rows[k][3] + " + " + Texcel2.Rows[k][4] + " + " + Texcel2.Rows[k][5] + " + " + Texcel2.Rows[k][6] + " + " + Texcel2.Rows[k][7] + " + " + Texcel2.Rows[k][8] + " + " + Texcel2.Rows[k][9] + " + " + Texcel2.Rows[k][10] + " + " + Texcel2.Rows[k][11] + " + " + Texcel2.Rows[k][12] + " " + "<br><br>"));
                        }
                    }

                    valido.Value = "";
                }
                catch (Exception er)
                    {
                    Response.Write(er.ToString());
                }                
            }
            else if (cmd.Value == "subir")
            {
                if (!fotofactura.HasFile)
                {
                    laberror.Text = "No Hay Archivo";
                    laberror.Visible = true;
                    return;
                }
                if (fotofactura.FileContent.Length < 1L)
                {
                    laberror.Text = "Tama\x00f1o De Archivo Vacio";
                    laberror.Visible = true;
                    return;
                }
                if (!(Path.GetExtension(fotofactura.FileName) == ".xls") && !(Path.GetExtension(fotofactura.FileName) == ".xlsx"))
                {
                    laberror.Text = "Extensi\x00f3n De Archivo Diferente De xls o xlsx";
                    laberror.Visible = true;
                    return;
                }

                if (existeono(fotofactura.FileName))
                {
                    laberror.Text = "Archivo Excel ya existe";
                    laberror.Visible = true;
                    return;
                }
                else
                {
                    fotofactura.SaveAs(base.Server.MapPath(@"~/excelfiles/" + fotofactura.FileName));
                }

                cmd.Value = "";
            }
            else if (cmd.Value == "delete")
            {   
                if (existeono(filename.Value))
                {
                    File.Delete(System.Web.HttpContext.Current.Server.MapPath("~/excelfiles/" + filename.Value));
                }

                cmd.Value = "";
            }
            else if (cmd.Value == "abrir")
            {
                if (existeono(filename.Value))
                {
                    try
                    {
                        string headers = "",valores="";
                        string ruta = System.Web.HttpContext.Current.Server.MapPath("~/excelfiles/" + filename.Value);

                        using (XLWorkbook wb = new XLWorkbook(ruta))
                        {
                            IXLWorksheet ws = wb.Worksheet(1);
                            DataTable Texcel = new DataTable();
                            bool firstrow = true;
                            int contador=0;
                            int cantidad = ws.RowsUsed().Count();

                            foreach (IXLRow row in ws.Rows())
                            {
                                if (contador == cantidad) break;

                                if (firstrow)
                                {
                                    foreach (IXLCell cell in row.Cells())
                                    {
                                        if (!string.IsNullOrEmpty(cell.Value.ToString().Trim()))
                                        {
                                            Texcel.Columns.Add(cell.Value.ToString().Trim());
                                            headers += cell.Value.ToString().Trim() + "%&";
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }

                                    firstrow = false;
                                }
                                else
                                {
                                    int j = 0;
                                    DataRow toinsert = Texcel.NewRow();

                                    foreach (IXLCell cell in row.Cells(1, Texcel.Columns.Count))
                                    {
                                        try
                                        {
                                            if (!string.IsNullOrEmpty(cell.Value.ToString().Trim()))
                                            {
                                                toinsert[j] = cell.Value.ToString().Trim();
                                                valores += cell.Value.ToString().Trim() + "%&";
                                            }
                                        }
                                        catch (Exception ex)
                                        {
                                            Response.Write(ex.ToString());
                                        }

                                        j++;
                                    }

                                    Texcel.Rows.Add(toinsert);
                                }

                                contador++;
                            }

                            if (headers != "") headers = headers.Substring(0, (headers.Length - 2));
                            if (valores != "") valores = valores.Substring(0, (valores.Length - 2));

                            gv2.DataSource = Texcel;
                            gv2.DataBind();
                            valido.Value = "SI";
                            Session["datatabla"] = Texcel;
                            Texcel.Dispose();

                        }
                    }
                    catch (Exception er)
                    {
                        Response.Write(er.ToString());
                    }                    
                }

                cmd.Value = "";
            }

            if (!laberror.Visible)
            {
                cmd.Value = "";
                filename.Value = "";
            }
        }
        else
        {
            //Response.Write(Request.QueryString["iduser"]);
            iduser.Value = Request.QueryString["iduser"];
        }

            llena_grid();        
        filename.Value = "";

    }

    protected void archivo_css()
    {
        Response.Write("<link rel='stylesheet' href='../css/estiloimportar.css?t=" + DateTime.Now.Ticks + "' media='screen' />\n");
        Response.Write("<link rel='stylesheet' href='../css/aqua2.min.css?t=" + DateTime.Now.Ticks + "' media='screen' />\n");
        //Response.Write("<link rel='stylesheet' href='../css/estilorecepcion.css' media='screen' />");
    }


    private void llena_grid()
    {
        if (!Directory.Exists(System.Web.HttpContext.Current.Server.MapPath("~/excelfiles")))
        {
            Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath("~/excelfiles"));
            //System.Web.HttpContext.Current.Server.MapPath("~/img/lasfuentes/" + arch))
            //Directory.Delete(root);
        }

        int j = 0;
        DataTable tabla;
        DataRow dr;
        tabla = new DataTable();
        tabla.Clear();
        tabla.Columns.Add("Archivo", typeof(string));
        tabla.Columns.Add("Borrar", typeof(string));
        string[] files = Directory.GetFiles(System.Web.HttpContext.Current.Server.MapPath("~/excelfiles"));

        foreach (var file in files)
        {
            dr = tabla.NewRow();
            //Response.Write(file.Replace(System.Web.HttpContext.Current.Server.MapPath("~/excelfiles/"),""));
            tabla.Rows.Add(file.Replace(System.Web.HttpContext.Current.Server.MapPath("~/excelfiles/"), ""));
        }

        gv.DataSource = tabla;
        gv.DataBind();
    }

    private bool existeono(String arch)
    {
        return File.Exists(System.Web.HttpContext.Current.Server.MapPath("~/excelfiles/" + arch));
    }

    protected void data_enlace(object sender, GridViewRowEventArgs e)
    {
        try
        {
            if (e.Row.DataItemIndex > -1)
            {
                if (e.Row.DataItemIndex == 0)
                {
                    gv.HeaderRow.Cells[0].Text = "Archivos";
                    gv.HeaderRow.Cells[0].HorizontalAlign = HorizontalAlign.Center;
                }

                String ids = e.Row.Cells[0].Text.ToString();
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
                div = null;

            }
        }
        catch (Exception er)
        {
            Response.Write(er.ToString());
        }
    }


    protected void data_enlace2(object sender, GridViewRowEventArgs e)
    {
        try
        {

        }
        catch (Exception er)
        {
            //Response.Write(er.ToString());
        }
    }




    /*
     
     create table Tdispositivos(
id bigint identity,
iduser int,
equipo varchar(100),
carpetaZENworks varchar(200),
direcciónIP varchar(20),
sistemaoperativo varchar(200),
CPU varchar(100),
fabricantedesistema varchar(100),
productodesistema varchar(200),
velocidaddeCPU_MHz varchar(10),
memoriatotal varchar(20),
gatewaypordefecto varchar(20),
espaciolibreendisco varchar(10),
numerodeserie varchar(50) unique,
fechadecreacióndeldispositivo varchar(10),
fecha varchar(10),
hora varchar(7)
)
     
     
     */













}

