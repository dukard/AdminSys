<%@ Page Language="C#" AutoEventWireup="true" CodeFile="logistica.aspx.cs" Inherits="aspx_logistica" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <style>
        body {
          margin: 0;
          color:#FFFFFF;
    }

     #tablon {
         /* From https://css.glass */
         display:inline-block;
         padding:100px;
         background: rgba(255, 255, 255, 0.21);
         border-radius: 16px;
         box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
         backdrop-filter: blur(3.5px);
         -webkit-backdrop-filter: blur(3.5px);
         border: 1px solid rgba(255, 255, 255, 0.84);
     }

     
#snuevo {
    /*box-shadow: 0 3px 15px 3px rgba(255,255,255,0.8);
    display:inline-block;*/
    height: 95vh;
    /*background-color: rgba(0,255,0,0.3);
    border-radius: 20px;
    box-sizing: border-box;
    margin:10px;*/
    padding: 10px;
    /*border: 1px solid red;*/
}

#ventana4{
    width: 99vw;
    height: 90vh;
    /*background-color: rgba(0,255,0,0.3);*/
    /*border: 1px solid red;*/
    /*overflow:auto;*/
}

#pan1 {
    display:inline-block;
    height: 90vh;
    background-color: rgba(0,255,0,0.3);
    border-radius: 20px;
    padding: 10px;
    /*box-shadow: 0 3px 15px 3px rgba(255,255,255,0.8);    
    box-sizing: border-box;
    margin:10px;*/
    /*border: 1px solid yellow;*/
    overflow:auto;
}


#pan1::-webkit-scrollbar {
    width: 10px;
}

#pan1::-webkit-scrollbar-thumb {
    background-color: rgba(0,255,0,0.7);
    border-radius: 5px;
}

#pan1::-webkit-scrollbar-thumb:hover {
    background-color: rgba(255,255,0,0.7);
}


#ventana3{
    width: 76vw;
    height: 83vh;
    background-color: rgba(0,255,0,0.3);
    border-radius: 20px;
}

     
    #t1 {
        background-color: rgba(0, 153, 0,0.8);
        border-radius: 12px;
        border: 0;
        box-sizing: border-box;
        color: #fff;
        font-size: 18px;        
        outline: 0;
        padding: 4px 20px 0;
        width: 150px;
        height: 30px;
    }

    #t1::placeholder {
        color: #fff;
        opacity: 0.7; /* Firefox */
    }
    
    #enviar{
        cursor:pointer;
    }

    

.tname{
    color:#FFFFFF;
    font-size:18px;
}


.estilito {
    background-color: rgba(8,117,1,0.8);
    border-radius: 12px;
    border: 0;
    box-sizing: border-box;
    color: #fff;
    font-size: 18px;
    outline: 0;
    padding: 4px 10px 0;
    width:150px;
}

    .estilito::placeholder {
        color: #efefef;
        opacity: .8; /* Firefox */
    }

    .estilito::-ms-input-placeholder { /* Edge 12 -18 */
        color: #efefef;
    }

    

.btn {
    width: 150px;
    padding: 8px 20px;
    border-radius: 0;
    overflow: hidden;
}

    .btn::before {
        position: absolute;
        content: "";
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: linear-gradient(120deg, transparent, var(--primary-color), transparent);
        transform: translateX(-100%);
        transition: 0.6s;
    }

    .btn:hover {
        background: transparent;
        box-shadow: 0 0 20px 10px rgba(0, 255, 0, 0.5);
    }

        .btn:hover::before {
            transform: translateX(100%);
        }


.btn {
    margin: 18px 200px 9px 0;
}



    </style>
    <link rel='stylesheet' href='../css/aqua2.min.css' media='screen' />
    <link rel="stylesheet" href="../css/jquery200-ui.css" />
    <title></title>
    <script type="text/javascript" src="../js/jquery-3.6.0.js"></script>    
  <script type="text/javascript" src="../js/jquery100-ui.js"></script>
    <script type="text/javascript">
        var x, igual,actual;
        x = $(document);
        x.ready(def_eventos);

        function def_eventos() {
            otravez();
            $("#gv").attr("style", "border-collapse:collapse;");
            $("[id^='gv_nek0']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:100px;");
            $("[id^='gv_nek1']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:180px;");
            //$("#pan1").attr("width", (((screen.width) * 20) / 100));
            //$("#pan1").attr("height", ((screen.height * 88) / 100));
            $("#boton3").attr("value", "Cancelar");

            if ($("#cmd").val() == "") {
                $("#snuevo").hide();
            } 
            else {
                switch ($("#cmd").val()) {
                    case "nuevo": $("#boton2").attr("value", "Agregar"); break;
                    case "editar": $("#boton2").attr("value", "Editar"); break;
                }
            }

            $("#enviar").click(cargar);
            $("[class^='hor']").attr("style", "font-size:15px;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;color:#FFFFFF;background-color:#06692c;");
            $("[class^='hor']").hover(estilo1, estilo2);
            $("[class^='hor']").click(memclick);    

            /*$("#t1").on('keyup', function (e) {
                if (e.key === 'Enter' || e.keyCode === 13) {
                    alert("aplastastes enter");
                }
            });*/

        }

        function cancelar() {
            $("#latabla").show();
            $("#snuevo").hide();
            $("#ventana3").attr("src", "");
        }

        function cargar() {
            $("#cmd").val("env_pass");
            document.forms[0].submit();
        }

        function nuevo() {
            $("#latabla").hide();
            $("#cmd").val("nuevo");
            /*$("#tfactura").val("");
            $("#tfechafactura").val("");
            $("#tnsolicitud").val("");
            $("#tocompras").val("");
            $("#tcantidad").val("");
            $("#tmarcaprod").val("");
            $("#tserial").val("");*/
            $("#snuevo").show();
            /*$("#tfactura").focus();*/
        }

        function filtrar(quien) {
            $("#elfiltro").val(quien);

            if (quien == "id") {
                if (($.trim($("#id1").val()) == "") || ($.trim($("#id2").val()) == "")) { alert("Los campos id1 y id2 son requerido."); return true; }
            }            
            else if (quien == "norden") {
                if (($.trim($("#norden1").val()) == "") || ($.trim($("#norden2").val()) == "")) { alert("Los campos norden1 y norden2 son requerido."); return true; }
            }

            $("#ventana4").attr("src", "envios.aspx?quien=" + quien + "&id1=" + $.trim($("#id1").val()) + "&id2=" + $.trim($("#id2").val()) + "&norden1=" + $.trim($("#norden1").val()) + "&norden2=" + $.trim($("#norden2").val()));
        }

        function otravez() {
            var i;

            i = 0;
            $("#gv tr").each(function () {
                if (i > 0) {
                    $(this).attr("id", $.trim($(this).children(":eq(0)").text()) + "_" + i);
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
            $("#" + $(this).attr("id")).attr("style", "font-size:20px;font-weight: bold;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;color:#8100c4;background-color:#FFFF00;cursor:pointer;");
        }

        function estilo2() {
            actual = $(this).attr("id");

            if ($("#memoria").val() == actual) return;

            $("#" + actual).attr("style", "font-size:15px;border-bottom-style:groove;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;color:#FFFFFF;background-color:#06692c;cursor:default;");
        }


        function memclick() {

            actual = $.trim($("#" + $(this).attr("id") + " td:nth-child(1)").text().toString());
            //alert(actual);

            $("#ventana3").attr("src", "altaenvio.aspx?idrecepcion=" + actual);


            /**********$("[class^='hor']").attr("style", "font-size:15px;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;background-color:#FFFFFF;");
            $("#" + actual).attr("style", "font-size:15px;font-weight: bold;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;background-color:#DBBCF8;cursor:pointer;");

            if ($("#memoria").val() != "") {
                if ($("#memoria").val() == actual) {
                    //es igual
                    $("#" + actual).attr("style", "font-size:15px;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;background-color:#FFFFFF;");
                    $("#memoria").val("");
                    $("#ids").val("");
                    return;
                }
                else {
                    //no es igual

                }
            }


            /////////$("#marca").val($.trim($("#" + $(this).attr("id") + " td:nth-child(4)").text().toString()));
            ////////$("#agencia").val($.trim($("#" + $(this).attr("id") + " td:nth-child(5)").text().toString()));
            $("#memoria").val(actual);
            $("#ids").val($.trim($("#" + actual + " td:nth-child(1)").text().toString()));**********/
        }

    </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="cmd" runat="server" />
        <asp:HiddenField ID="memoria" runat="server" />
        <asp:HiddenField ID="ids" runat="server" />
                
            <center>
            <asp:Panel ID="tablon" Style="margin-top:100px;" runat="server">
                <asp:TextBox ID="t1" runat="server" MaxLength="20" TextMode="Password" placeholder="Password" Width="300px"></asp:TextBox><br /><br />
                <img id="enviar" src="../img/enviar4.png" height="30" />                
            </asp:Panel>
            </center>

        <asp:Panel ID="pan5" runat="server">

            <asp:Panel ID="latabla" runat="server">
            <table border="0" cellspacing="0" width="98%" style="border-collapse: collapse;">
                <tr>
                    <th>
                    <table border="0">
                    <tr>
                        <td align="right">De:</td>
                        <td align="left"><asp:TextBox ID="id1" CssClass="estilito" runat="server" placeholder="Id" MaxLength="50" autocomplete="off"></asp:TextBox></td>
                        <td align="right"> &nbsp; &nbsp; &nbsp;Hasta:</td>
                        <td align="left"><asp:TextBox ID="id2" CssClass="estilito" runat="server" placeholder="Id" MaxLength="50" autocomplete="off"></asp:TextBox></td>
                        <td> &nbsp; &nbsp; &nbsp;<img id="filtroid" style="cursor: pointer;" height="30" src="../img/enviar4.png" onclick="filtrar('id');" /></td>
                    </tr>
                    </table>
                    </th>
                    <th width="10%"></th>
                    <th>
                        <table border="0">
                          <tr>
                             <td align="right">De:</td>
                             <td align="left"><asp:TextBox ID="norden1" CssClass="estilito" runat="server" placeholder="# de Orden" MaxLength="50" autocomplete="off"></asp:TextBox></td>
                             <td align="right"> &nbsp; &nbsp; &nbsp;Hasta:</td>
                             <td align="left"><asp:TextBox ID="norden2" CssClass="estilito" runat="server" placeholder="# de Orden" MaxLength="50" autocomplete="off"></asp:TextBox></td>
                             <td> &nbsp; &nbsp; &nbsp;<img id="filtrosonorden" style="cursor: pointer;" height="30" src="../img/enviar4.png" onclick="filtrar('norden');" /></td>                            
                          </tr>
                        </table>
                    </th>
                    <th width="10%"></th>
                    <th align="right"><img id="imgmas" style="cursor: pointer;" width="30" height="30" src="../img/add.png" onclick="nuevo();" /></th>
                </tr>
            </table>

                  <iframe id="ventana4" src="" scrolling="auto" frameborder="0"></iframe>
           
            </asp:Panel>


            <asp:Panel ID="snuevo" runat="server">
                <table border="0">
                    <tr>
                        <td valign="top">
                           <!-- <img id="bregresar" height="30" style="cursor:pointer;" src="../img/regresar.png" alt="" /><br /><br />  -->
                            <asp:Panel ID="pan1" runat="server">
                                <asp:GridView ID="gv" runat="server" GridLines="None" onrowdatabound="data_enlace"></asp:GridView>
                            </asp:Panel>
                        </td>
                        <td width="5%"></td>
                        <td valign="top">
                            <iframe id="ventana3" src="" scrolling="no" frameborder="0"></iframe>
                             <br /><br />
                            <center>
                                <button type="button" class="btn btn-primary btn-ghost" onclick="cancelar();">Cancelar</button>
                            </center>
                        </td>
                        
                    </tr>
                </table>
            </asp:Panel>
       </asp:Panel>

    </form>
</body>
</html>
