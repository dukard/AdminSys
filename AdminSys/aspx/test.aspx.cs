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

public partial class aspx_test : System.Web.UI.Page
{
    string codigo= "<html>\r\n<head>\r\n    <title></title>\r\n    <style>\r\n        .ajuste {\r\n margin-top:8px;\r\n    margin-bottom:8px;\r\n   width: 135px;\r\n            height: 135px;\r\n        }\r\n    </style>\r\n</head>\r\n<body>\r\n    <table width='100%' bgcolor='#FFFFFF' border='0'>\r\n        <tr>\r\n            <td align='center' valign='middle'>\r\n                <img class=\"ajuste\"  src=\"../qrarticulo/arlong.png\" >\r\n            </td>\r\n            <td align='center' valign='middle'>\r\n                <img class=\"ajuste\" src=\"../qrarticulo/deer.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n        </tr>\r\n        <tr>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n        </tr>\r\n        <tr>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n        </tr>\r\n        <tr>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n        </tr>\r\n        <tr>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n        </tr>\r\n        <tr>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n            <td align='center' valign='middle' >\r\n                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n            </td>\r\n        </tr>\r\n    </table>\r\n</body>\r\n</html>";

    protected void Page_Load(object sender, EventArgs e)
    {
        convertir();
    }

    protected void convertir()
    {
        try
        {
            if (!Directory.Exists(base.Server.MapPath("~/pdfsfiles/")))
            {
                Directory.CreateDirectory(Server.MapPath("~/pdfsfiles/"));
            }

            if (existe_archivo("1.pdf"))
            {
                File.Delete(System.Web.HttpContext.Current.Server.MapPath("~/pdfsfiles/1.pdf"));
            }

            ConverterProperties properties = new ConverterProperties();
            properties.SetBaseUri(System.Web.HttpContext.Current.Server.MapPath("~/qrarticulo"));
            //properties.SetBaseUri(System.Web.HttpContext.Current.Server.MapPath("~"));
            PdfWriter writer = new PdfWriter(System.Web.HttpContext.Current.Server.MapPath("~/pdfsfiles/1.pdf"));
            PdfDocument pdf = new PdfDocument(writer);
            //////pdf.SetDefaultPageSize(PageSize.LETTER.Rotate());
            pdf.SetDefaultPageSize((PageSize)PageSize.LETTER.ApplyMargins(0, 0, 0, 0, false)); ///???????????
            pdf.SetTagged();

            HtmlConverter.ConvertToPdf(codigo, pdf, properties);

            WebClient user = new WebClient();
            Byte[] filebuffer = user.DownloadData(System.Web.HttpContext.Current.Server.MapPath("~/pdfsfiles/1.pdf"));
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


    /*
     <html>\r\n
<head>\r\n
    <title></title>\r\n
    <style>\r\n
        .ajuste {\r\n
             width: 150px;\r\n
             height: 150px;\r\n
        }\r\n
    </style>\r\n
</head>\r\n
<body>\r\n
    <table width='100%' bgcolor='#FFFFFF' border='0'>\r\n
        <tr>\r\n
            <td align='center' valign='middle'>\r\n
                <img class=\"ajuste\"  src=\"../qrarticulo/qr51268.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle'>\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/qr1514573.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
        </tr>\r\n
        <tr>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
        </tr>\r\n
        <tr>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
        </tr>\r\n
        <tr>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
        </tr>\r\n
        <tr>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
        </tr>\r\n
        <tr>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
            <td align='center' valign='middle' >\r\n
                <img class=\"ajuste\" src=\"../qrarticulo/nada.png\" >\r\n
            </td>\r\n
        </tr>\r\n
    </table>\r\n
</body>\r\n
</html>
     */


}