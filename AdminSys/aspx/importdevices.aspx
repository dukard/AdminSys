<%@ Page Language="C#" AutoEventWireup="true" CodeFile="importdevices.aspx.cs" Inherits="aspx_importdevices" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <% archivo_css(); %>

    <link rel="stylesheet" href="../css/jquery200-ui.css" />
<style>

    
    #ventana2{
        width: 95vw;
        height: 78vh;
        overflow:auto;
        /*border: 1px solid yellow;*/
    }


    #ventana2::-webkit-scrollbar {
    width: 10px;
    }

    #ventana2::-webkit-scrollbar-thumb {
    background-color: rgba(8,150,1,0.7);
    border-radius: 5px;
    }

    #ventana2::-webkit-scrollbar-thumb:hover {
        background-color: rgba(0,255,0,0.7);
    }

    #status{
    width: 95vw;
    height: 78vh;
    overflow:auto;
    /*border: 1px solid yellow;*/
    }

    #status::-webkit-scrollbar {
    width: 10px;
    }

    #status::-webkit-scrollbar-thumb {
    background-color: rgba(8,150,1,0.7);
    border-radius: 5px;
    }

#status::-webkit-scrollbar-thumb:hover {
    background-color: rgba(0,255,0,0.7);
}

    #pan1{
        height: 70vh;
        overflow:auto;
        /*border: 1px solid yellow;*/
    }

    #pan2{
        width:78vw;
        height:70vh;
        overflow:auto;
    }

    
#pan2::-webkit-scrollbar {
    width: 10px;
}

#pan2::-webkit-scrollbar-thumb {
    background-color: rgba(8,150,1,0.7);
    border-radius: 5px;
}

    #pan2::-webkit-scrollbar-thumb:hover {
        background-color: rgba(0,255,0,0.7);
    }


    .losbotones{
        cursor:pointer;
        z-index:99;
    }


    .fondin{
        width:23vw;
        height: 78vh;
        background-color: rgba(48,81,16,0.4);
        border-radius: 10px;
        padding:5px;
        overflow:auto;
    }

    .prevista{
        width:76vw;
        height: 78vh;
    }
        
    #anexar{
        cursor:pointer;
    }

    #anexar1{
    cursor:pointer;
}


    /*==================================================================*/

             
        
a,
a:link {
  font-family: inherit;
  text-decoration: none;
}

a:focus {
  outline: none;
}


/* modal */
.modal-container {
  position: fixed;
  top: 0;
  left: 0;
  z-index: 10;
  width: 100vw;
  height: 100vh;

  display: none;
  justify-content: center;
  align-items: center;
}


.modal-container:target {
  display: flex;
}

    .modal {
        /*width: 60rem;*/
        width: 90vw;
        height: 80vh;
        padding: 4rem 2rem;
        border-radius: .8rem;
        color: var(--light);
        background-color: rgba(8,117,1,0.8);
        box-shadow: var(--m-shadow, .4rem .4rem 10.2rem .2rem) var(--shadow-1);
        position: relative;
        overflow: hidden;
    }

    
.link-2 {
  width: 2rem;
  height: 2rem;
  border: 1px solid #0b7200;
  border-radius: 100rem;
  background: #0e4400;

  color: inherit;
  font-size: 2.2rem;

  position: absolute;
  top: 1rem;
  right: 1rem;

  display: flex;
  justify-content: center;
  align-items: center;

  transition: .2s;
}

.link-2::before {
  content: '×';
  transform: translateY(-.1rem);
}

.link-2:hover,
.link-2:focus {
  background: #00FF00;
  border-color: #00FF00;
  transform: translateY(-.2rem);
}

#laventana{
    width: 91vw;
    height: 86vh;
}

</style>

  <script type="text/javascript" src="../js/jquery-3.6.0.js"></script>
   <!-- <script type="text/javascript" src="../js/jquery-1.11.3.min.js"></script>
   <script type="text/javascript" src="../js/jquery.min.js"></script>   -->
    <script type="text/javascript" src="../js/jquery100-ui.js"></script>
    <script type="text/javascript">

        var x;
        x = $(document);
        x.ready(def_eventos);

        function def_eventos() {

            otravez();
            $("#gv").attr("style", "border-collapse:collapse;");
            $("[id^='gv_nek0']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:100%;");
            $("#encab0").attr("style", "font-size:15px;color:#FFFFFF");
            $("[class^='hor']").attr("style", "font-size:15px;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;");
            //$("[class^='hor']").hover(estilo1, estilo2);
            //$("[class^='hor']").click(show_excel);
            $("[id^='ver']").hover(estilo1, estilo2);
            $("[id^='ver']").click(show_excel);


            $("#boton2").text("Importar");
            $("#ventana2").hide();
            $("#status").hide();
            $("#circulo").hide();
            $("#snuevo").show();
            $("#boton").show();
            $("#boton2").show();

            
            $("#anexar").click(function () {

                if ($("#valido").val() == "") {
                    alert("Seleccione un Archivo Excel a Importar.");
                    return;
                }

                //$("#ventana2").attr("src", "altaarticulo.aspx?comando=anexar&iduser=" + $("#iduser").val() + "&cadjson=" + cadenajson);
                //$("#ventana2").attr("src", "altaarticulo.aspx?comando=reset&iduser=" + $("#iduser").val() + "&cadjson=");

                $("#tablon").hide();
                $("#status").show();
                $("#cmd").val("importar");
                document.forms[0].submit();
            });

            $("#anexar1").click(function () {
                $("#cmd").val("subir");
                document.forms[0].submit();
            });

            $(".losbotones").click(function () {
                //alert($(this).attr("id"));
                $("#cmd").val("delete");
                $("#filename").val($(this).attr("id"));
                document.forms[0].submit();
            });
                        
            if ($("#cmd").val() == "importar") {
                $("#tablon").hide();
                $("#status").show();
            }

        }

         

        function importar() {
            $("#tablon").show();
            $("#ventana2").hide();
            $("#status").hide();
        }

        function dispositivos() {
            $("#tablon").hide();
            $("#ventana2").show();
            $("#status").hide();
            $("#ventana2").attr("src","tabla_device.aspx");
        }

        function chekeo(quien) {
            if (quien) {
                if (($.trim($("#tfactura").val()) == "") || ($.trim($("#fotofactura").val()) == "") || ($.trim($("#tfechafactura").val()) == "") || ($.trim($("#tnsolicitud").val()) == "") || ($.trim($("#tocompras").val()) == "") || ($.trim($("#hubicacion").val()) == "")) { alert("Los campos son requerido."); return true; }
            }
            else {
                if (($.trim($("#tfactura").val()) == "") || ($.trim($("#tfechafactura").val()) == "") || ($.trim($("#tnsolicitud").val()) == "") || ($.trim($("#tocompras").val()) == "") || ($.trim($("#hubicacion").val()) == "")) { alert("Los campos son requerido."); return true; }
            }

            /*if ($.trim($("#temail").val()) != "") {
                if (!email_val($.trim($("#temail").val()))) { alert("Correo no válido."); return true; }
            }*/

            if (chk_int($.trim($("#tcantidad").val()))) { alert("Cantidad:sólo numero entero."); return true; }

            return false;
        }

        function email_val(correo) {
            var regex = /^([a-zA-Z0-9_\.\-\+])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
            return regex.test(correo);
        }

        function chk_int(valor) {
            var n, num;
            for (n = 0; n < valor.length; n++) {
                num = valor.charCodeAt(n);
                if (!((num > 47) && (num < 58))) return true;
            }

            return false;
        }

        function cambiar() {
            var file = $('#fotofactura')[0].files[0];

            if (file) {
                //alert(file.name);
                //NO JALÓ $('.cosme').append("<img src='../img/flechaarriba.png' width='35' height='40' />&nbsp;");
                $('.cosme').text(file.name);
            }
        }

        function show_excel() {
            //alert($.trim($(this).text()));
            $("#cmd").val("abrir");
            //$("#filename").val($.trim($(this).find("td:eq(0)").text()));
            $("#filename").val($.trim($(this).text()));
            $("#snuevo").hide();
            $("#circulo").show();
            $("#boton").hide();
            $("#boton2").hide();
            document.forms[0].submit();
        }


        function otravez() {
            var i;

            i = 0;
            $("#gv tr").each(function () {
                if (i > 0) {
                    $(this).attr("id", "index_" + i);
                    $(this).attr("class", "hor" + i);
                    $(this).children(":first").attr("id", "ver" + i);
                }
                else {
                    $(this).attr("id", "encab0");
                }
                i++;
            }
            );
        }

        function estilo1() {
            $("#" + $(this).attr("id")).attr("style", "font-size:15px;font-weight: bold;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;background-color:#4ad600;cursor:pointer;");
        }

        function estilo2() {
            $("#" + $(this).attr("id")).attr("style", "font-size:15px;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;cursor:default;");
        }




    </script>
    <title></title>
</head>
<body>
<form id="form1" runat="server">
<asp:HiddenField ID="cmd" runat="server" />
<asp:HiddenField ID="filename" runat="server" />
<asp:HiddenField ID="valido" runat="server" />
<asp:HiddenField ID="iduser" runat="server" />
<center>
<asp:Panel ID="lacaja2" runat="server">

    <img id="circulo" src="../img/loading_circle.gif" />

<asp:Panel ID="snuevo" runat="server">
    <asp:Label ID="laberror" runat="server" />


    <table id="tablon" border="0" cellpadding="0" cellspacing="0">        
        <tr valign="top">
            <td class="fondin">
                
                <table border="0">
                    <tr>
                        <td>
                            <asp:Panel ID="pan1" runat="server">
                                <asp:GridView ID="gv" runat="server" GridLines="None" OnRowDataBound="data_enlace"></asp:GridView>
                            </asp:Panel>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <table border="0">
                                <tr>
                                    <td style="width: 12vw;">
                                        <div id="subirarchivo">
                                            <label for="fotofactura" class="cosme">
                                                <img src="../img/flechaarriba.png" width="35" height="40" />&nbsp; Archivo Excel
                                            </label>
                                            <asp:FileUpload ID="fotofactura" onchange="cambiar()" runat="server" />
                                        </div>
                                    </td>
                                    <td width="15"></td>
                                    <td>
                                        <img id="anexar1" height="50" src="../img/up2.png" />
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </td>
            <td width="8"></td>
            <td class="prevista" align="center">
                <table border="0">
                    <tr>
                        <td style="width:80vw;height:72vh;">
                            <asp:Panel ID="pan2" runat="server">
                                 <asp:GridView ID="gv2" runat="server" onrowdatabound="data_enlace2"></asp:GridView>
                            </asp:Panel>
                        </td>
                    </tr>
                    <tr>
                        <td><center><img id="anexar" height="50" src="../img/doublearrowgreen2.png" /></center></td>
                    </tr>
                </table>                           
            </td>
        </tr>        
    </table>

    <iframe id="ventana2" src="" scrolling="auto" frameborder="0"></iframe>
    <asp:Panel ID="status" runat="server"></asp:Panel>

</asp:Panel>
    <br />
    <center>
        <button id="boton2" type="button" class="btn btn-primary btn-ghost" onclick="importar();"></button>&nbsp;
        <button id="boton" type="button" class="btn btn-primary btn-ghost" onclick="dispositivos();">Dispositivos</button>
    </center>
</asp:Panel>
</center>

</form>








</body>
</html>

