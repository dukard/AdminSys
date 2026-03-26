<%@ Page Language="C#" AutoEventWireup="true" CodeFile="detalleartprod.aspx.cs" Inherits="aspx_detalleartprod" ValidateRequest="false" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <style>
    body {        
        font-family: arial, sans-serif;
    }

    #icoimp{
        cursor:pointer;
    }

    .codigos{
       cursor:pointer;
       width:150px;
       height:150px;
    }
    
::-webkit-scrollbar {
    width: 10px;    
}

::-webkit-scrollbar-thumb {
    background-color: rgba(0,255,0,0.4);
    border-radius: 5px;
}

::-webkit-scrollbar-thumb:hover {
        background-color: rgba(0,255,0,0.7);
    }

    </style>
    <title></title>
      <script type="text/javascript" src="../js/jquery-3.6.0.js"></script>
  <script type="text/javascript">
      var x, contador, html_code1 = "";
      x = $(document);
      x.ready(def_eventos);

      function def_eventos() {   
          otravez();
          $("#gv").attr("style", "border-collapse:collapse;");
          $("[id^='gv_nek0']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:40px;");
          $("[id^='gv_nek1']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:70px;");
          $("[id^='gv_nek2']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:100px;");
          $("[id^='gv_nek3']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:250px;");
          $("[id^='gv_nek4']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:300px;");
          $("[id^='gv_nek5']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:80px;");
          $("[id^='gv_nek6']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:250px;");
          $("[id^='gv_nek7']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:250px;");
          $("[id^='gv_nek8']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:100px;");

          $("#encab0").attr("style", "font-size:18px;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;background-color:#00FF00;color:#FFFFFF");
          $("[class^='hor']").attr("style", "font-size:18px;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;background-color:#FFFFFF;color:#004f0d;");
          $("[class^='hor']").hover(estilo1, estilo2);
          $("#pan1").attr("width", (((screen.width) * 95) / 100));
          $("#pan1").attr("height", ((screen.height * 80) / 100));
          $("#icoimp").click(mandarimprimir);

          $("#ventana2").attr("width", (((screen.width) * 80) / 100));
          $("#ventana2").attr("height", ((screen.height * 67) / 100));
          $("#ventana2").hide();
          $("#pan2").append(html_code1);
          $("#pan2").hide();

          $(".codigos").click(function () {
              var arreglo, elid;

              arreglo = $("#losseriales").val().split(",");
              if (contador >= arreglo.length) return;

              //$("#" + elid).attr("src", "../qrarticulo/qrjolly.png");             
              $(this).attr("src", "../qrarticulo/qr" + arreglo[contador] + ".png");
              contador++;
              $("#labcontador").text((arreglo.length - contador));
          });

          $("#limpiada").click(function () {
              contador = 0;
              arreglo = $("#losseriales").val().split(",");
              $("#labcontador").text((arreglo.length - contador));
              $(".codigos").attr("src", "../qrarticulo/noimage.png");
          });



          $("#topdf").click(function () {
              var i = 0, j = 0, pedazo = "";
              var codigo_html = "<style>.ajuste {margin-top:8px;margin-bottom:8px;width:135px;height:135px;}</style></head><body><table width='100%' bgcolor='#FFFFFF' border='0'><tr>";
              
              $("#tablon tr td").each(function () {
                  if (i > 0) {

                      pedazo = $.trim($(this).html());
                      pedazo = pedazo.substring(50, (pedazo.indexOf(".png") + 4));
                      if (pedazo == "noimage.png") pedazo = "nada.png";
                      codigo_html += "<td align='center' valign='middle'><img class='ajuste'  src='../qrarticulo/" + pedazo + "' ></td>";

                      if (j >= 4) {
                          codigo_html += "</tr><tr>";
                          j = 0;
                      }                      
                  }

                  i++;
                  j++;
              }
              );

              codigo_html += "</table></body></html>";

              $("#cmd").val("htmltopdf");
              $("#codigo").val("<html><head><title></title>" + codigo_html);
              //alert($("#codigo").val());
              document.forms[0].submit();
          });


          $("#regresar").click(function () {
              contador = 0;
              arreglo = $("#losseriales").val().split(",");
              $("#labcontador").text((arreglo.length - contador));
              $(".codigos").attr("src", "../qrarticulo/noimage.png");


              $("#gv").show();
              $("#pan2").hide();
          });
      }

      function mandarimprimir() {
          var t = 0, j = 0, seriales = "";

          $("#gv tr").each(function () {
              if (t > 0) {
                  if (($.trim($("input[type='checkbox'][id=fila" + t + "]:checked", "#form1").val()) != "") && ($.trim($(this).children(":eq(7)").text()) != "")) {
                      seriales += $.trim($(this).children(":eq(7)").text()) + ",";
                      j++;
                  }
              }

              t++;
          });

          if (seriales != "") {
              seriales = seriales.substr(0, (seriales.length - 1));
              $("#losseriales").val(seriales);
          }
          else {
              alert("No hay QR's Seleccionado(s).");
              return;
          }

          contador = 0;
          $("#gv").hide();
          $("#pan2").show();
          $("#labcontador").text(j);
      }

      function get_hostname(url) {
          var m = url.match(/^http:\/\/[^/]+/);
          return m ? m[0] : null;
      }

      function otravez() {
          var i = 0;

          $("#gv tr").each(function () {
              if (i > 0) {
                  $(this).attr("id", $.trim($(this).children(":eq(0)").text()) + "_" + i);
                  $(this).attr("class", "hor" + i);
                  $(this).children(":first").attr("id", "ver" + i);

                  if ($.trim($(this).children(":eq(8)").text()) == "No") {
                      $(this).append("<td style='overflow:hidden;width:30px;'></td>");
                  }
                  else {
                      $(this).append("<td style='overflow:hidden;width:30px;'><input type='checkbox' id='fila" + i + "' name='fila" + i + "' value='fila" + i + "'></td>");
                  }
              }
              else {
                  $(this).attr("id", "encab0");
                  $(this).append("<th align='left' style='width:30px;' scope='col'><img id='icoimp' width='35' height='35' src='../img/impresora.png' /></th>");
              }
              i++;
          }
          );
      }


      function estilo1() {
          $("#" + $(this).attr("id")).attr("style", "font-size:18px;font-weight: bold;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;background-color:#bbf7c5;cursor:pointer;");
      }

      function estilo2() {
          $("#" + $(this).attr("id")).attr("style", "font-size:18px;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;background-color:#FFFFFF;cursor:default;color:#004f0d;");
      }

     

      
  </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="cmd" runat="server" />
        <asp:HiddenField ID="codigo" runat="server" />
        <asp:HiddenField ID="idrecepcion" runat="server" />
        <asp:HiddenField ID="losseriales" runat="server" />
           
           <asp:Panel ID="pan1" runat="server">                 
                 <asp:GridView ID="gv" runat="server" style="border: 2px solid yellow;" GridLines="None" onrowdatabound="data_enlace"></asp:GridView>
               <asp:Panel ID="pan2" runat="server">
                   <iframe id="ventana2" src="" scrolling="no" frameborder="0"></iframe>
                   <table id="tablon" width="100%" border="0">
                       <tr>
                           <td colspan="4" align="center"><font color="white">NÚMERO DE QRs:&nbsp;<span id="labcontador"></span>
                               &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</font>
                               <img id="limpiada" style="cursor: pointer;" width="50" height="50" src="../img/clear.png" alt="" />
                               &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                               <img id="topdf" style="cursor: pointer;" width="45" height="45" src="../img/acrobat.png" alt="" />
                               &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                               <img id="regresar" style="cursor: pointer;" width="45" height="45" src="../img/fle9.png" alt="" />
                           </td>
                       </tr>
                       <tr>
                           <td width="25%" align="center">
                               <img id="f1c1" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f1c2" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f1c3" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f1c4" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                       </tr>
                       <tr>
                           <td width="25%" align="center">
                               <img id="f2c1" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f2c2" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f2c3" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f2c4" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                       </tr>
                       <tr>
                           <td width="25%" align="center">
                               <img id="f3c1" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f3c2" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f3c3" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f3c4" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                       </tr>
                       <tr>
                           <td width="25%" align="center">
                               <img id="f4c1" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f4c2" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f4c3" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f4c4" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                       </tr>
                       <tr>
                           <td width="25%" align="center">
                               <img id="f5c1" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f5c2" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f5c3" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f5c4" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                       </tr>
                       <tr>
                           <td width="25%" align="center">
                               <img id="f6c1" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f6c2" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f6c3" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                           <td width="25%" align="center">
                               <img id="f6c4" class="codigos" src="../qrarticulo/noimage.png" alt="" /></td>
                       </tr>
                   </table>
               </asp:Panel>
           </asp:Panel>
       
    </form>
</body>
</html>
