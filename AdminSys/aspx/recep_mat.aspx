<%@ Page Language="C#" AutoEventWireup="true" CodeFile="recep_mat.aspx.cs" Inherits="aspx_recep_mat" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <% archivo_css(); %>

    <link rel="stylesheet" href="../css/jquery200-ui.css" />
<style>

    /*.showlista{
        cursor:pointer;
    }*/

    #anexar{
        cursor:pointer;
    }

    #combo1{
        z-index:100;
    }

    .fechapicker {
        background-color: rgba(8,117,1,0.8);
        border-radius: 12px;
        border: 0;
        box-sizing: border-box;
        color: #fff;
        font-size: 18px;        
        outline: 0;
        padding: 4px 20px 0;
        width: 100%;
        height: 50px;
    }

    .fechapicker::placeholder {
        color: #fff;
        opacity: 0.7; /* Firefox */
    }

    .fechapicker2 {
    background-color: rgba(8,117,1,0.8);
    border-radius: 12px;
    border: 0;
    box-sizing: border-box;
    color: #fff;
    font-size: 16px;        
    outline: 0;
    padding: 4px 15px 0;
    width: 100%;
    height: 28px;
}

.fechapicker2::placeholder {
    color: #fff;
    opacity: 0.7; /* Firefox */
}

    #ventana2{
        width: 60vw;
        height: 68vh;
        /*border: 1px solid yellow;*/
    }

    .fondin{
        background-color: rgba(48,81,16,0.4);
        border-radius: 10px;
        padding:5px
    }

    /*==================================================================*/

    
        .espacio{
            width:10px;
        }
                
        .factfondo {
            background-color: rgba(0,0,0,0.2);            
        }

        .artfondo {
            background-color: rgba(0,0,0,0.1);
        }

        .elid {
            background-color: #026825;
            border-top-left-radius: 6px;
            border-bottom-left-radius: 6px;
        }

        .elcolor {
            color: #00bc1f;
            font-size: 16px;
        }

        
        .c0 {
            text-align: right;
        }

        .c1 {
            /*factura*/
            width:120px;
            text-align: left;
        }

        .c2 {
            text-align: right;
        }

        .c3 {
            /*# de solicitud*/
            width:100px;
            text-align: left;
        }

        .c4 {
            text-align: right;
        }

    .c5 {
        /*enviar a*/
        width: 200px;
        text-align: left;
    }

        .c6 {
            text-align: right;
        }

        .c7 {
            /*iduser*/
            width:150px;
            text-align: left;
        }
                
        .c10 {
            text-align: right;
        }

    .c11 {
        /*fecha*/
        width: 120px;
        text-align: left;
    }

        .r0 {
            text-align: right;
        }

        .r1 {
            /*fecha factura*/
            text-align: left;
        }

        .r2 {
            text-align: right;
        }

        .r3 {
            /*orden de compra*/
            text-align: left;
        }

        .r4 {
            text-align: right;
        }

        .r5 {
            /*tshow*/
            text-align: left;
        }

        .r6 {
            text-align: right;
        }

        .r7 {
            /*lista*/
            text-align: left;
        }

        .r10 {
            text-align: right;
        }

        .r11 {
            /*hora*/
            text-align: left;
        }


        .cola {
            border-top-right-radius: 6px;
            border-bottom-right-radius: 6px;
        }

        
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
    height: 84vh;
}

/*radibuttons*/

.entrada {
    -webkit-appearance: none;
    /* remove default */
    display: block;
    margin: 10px;
    width: 24px;
    height: 24px;
    border-radius: 12px;
    cursor: pointer;
    vertical-align: middle;
    box-shadow: hsla(0,0%,100%,.15) 0 1px 1px, inset hsla(0,0%,0%,.5) 0 0 0 1px;
    background-color: hsla(0,0%,0%,.2);
    /*background-image: -webkit-radial-gradient( hsla(200,100%,90%,1) 0%, hsla(200,100%,70%,1) 15%, hsla(200,100%,60%,.3) 28%, hsla(200,100%,30%,0) 70% );*/
    background-image: -webkit-radial-gradient( hsla(142,100%,90%,1) 0%, hsla(142,100%,70%,1) 15%, hsla(142,100%,60%,.3) 28%, hsla(142,100%,30%,0) 70% );
    background-repeat: no-repeat;
    -webkit-transition: background-position .15s cubic-bezier(.8, 0, 1, 1), -webkit-transform .25s cubic-bezier(.8, 0, 1, 1);
    outline: none;
}

    .entrada:checked {
        -webkit-transition: background-position .2s .15s cubic-bezier(0, 0, .2, 1), -webkit-transform .25s cubic-bezier(0, 0, .2, 1);
    }

    .entrada:active {
        -webkit-transform: scale(1.5);
        -webkit-transition: -webkit-transform .1s cubic-bezier(0, 0, .2, 1);
    }



    /* The up/down direction logic */

    .entrada,
    .entrada:active {
        background-position: 0 24px;
    }

        .entrada:checked {
            background-position: 0 0;
        }

            .entrada:checked ~ .entrada,
            .entrada:checked ~ .entrada:active {
                background-position: 0 -24px;
            }



</style>

  <script type="text/javascript" src="../js/jquery-3.6.0.js"></script>
   <!-- <script type="text/javascript" src="../js/jquery-1.11.3.min.js"></script>
   <script type="text/javascript" src="../js/jquery.min.js"></script>   -->
    <script type="text/javascript" src="../js/jquery100-ui.js"></script>
    <script type="text/javascript">

        <% show_facebook2(); %>

        var x,elqr;
        x = $(document);
        x.ready(def_eventos);

        function def_eventos() {

            if ($("#cmd").val() == "nada") {
                $("#lacaja").hide();
                $("#lacaja2").hide();
            }

            if ($("#cmd").val() == "") {
                $("#lacaja").show();
                $("#lacaja2").hide();
            }

            $(".elqr").click(function () {
                //alert($(this).attr("src"));
                $("#imagen").attr("src", $(this).attr("src"));
            });

            $("[id^='detalle']").click(function () {
                //alert($(this).attr("id").substr(7));
                $('#laventana').attr('src', 'detalleartprod.aspx?idrecepcion=' + $(this).attr("id").substr(7));
            });

            $("[id^='fotofactura']").click(function () {
                //alert($(this).attr("id").substr(11));
                //alert($(this).find("img").attr("src"));
                //$('#laventana').attr('src', $(this).find("img").attr("src"));
                //alert($(this).find("img").attr("alt"));
                $('#laventana').attr('src', $(this).find("img").attr("alt"));
            });

            //alert($("#categotitle").text() + " - " + $("#productotitle").text() + " - " + $("#ubititle").text());
            $("#hcategoria").val($("#categotitle").text());
            $("#hproducto").val($("#productotitle").text());
            $("#hubicacion").val($("#ubititle").text());

            $("#catego li").click(cambiarcombo);

            $("#producto li").click(function () { $("#hproducto").val($(this).attr("id")); $("#productotitle").text($(this).attr("id")); });

            $("#elubi li").click(function () { $("#hubicacion").val($(this).attr("id")); $("#ubititle").text($(this).attr("id")); });

            $(".fechapicker").datepicker({
                changeMonth: true,
                changeYear: true,
                dateFormat: 'dd/mm/yy'
            });

            $(".fechapicker2").datepicker({
                changeMonth: true,
                changeYear: true,
                dateFormat: 'dd/mm/yy'
            });

            $("#anexar").click(function () {

                if (($.trim($("#hcategoria").val()) == "") || ($.trim($("#hproducto").val()) == "") || ($.trim($("#tcantidad").val()) == "") || ($.trim($("#tmarcaprod").val()) == "")) {
                    alert("Los Datos del artículo/Producto Son Requeridos");
                    return;
                }


                if ($("#No").is(":checked")) {
                    elqr = "No";
                }
                else {
                    elqr = "Si";

                    if ($.trim($("#tserial").val())=="") {
                        alert("Serial del artículo/Producto es Requerido");
                        return;
                    }
                }

                //  `  caracter para formater cadenas en javascript

                /*var cadenajson = '{' +
                    '"Articulo":[' +
                    '{' +                    
                    '"categoria":"' + $.trim($("#hcategoria").val()) + '",' +
                    '"producto":"' + $.trim($("#hproducto").val()) + '",' +
                    '"cantidad":' + $.trim($("#tcantidad").val()) + ',' +
                    '"marcaproducto":"' + $.trim($("#tmarcaprod").val()) + '",' +
                    '"serial":"' + $.trim($("#tserial").val()) + '",' +
                    '}' +
                    ']' +
                    '}';*/

                var cadenajson =
                    '{' +
                    '"categoria":"' + $.trim($("#hcategoria").val()) + '",' +
                    '"producto":"' + $.trim($("#hproducto").val()) + '",' +
                    '"cantidad":' + $.trim($("#tcantidad").val()) + ',' +
                    '"marcaproducto":"' + $.trim($("#tmarcaprod").val()) + '",' +
                    '"serial":"' + $.trim($("#tserial").val()) + '",' +
                    '"QR":"' + elqr + '",' +
                    '}';

                //alert($("#hproducto").val() + "  --  " + $("#productotitle").text() + "     " + cadenajson);
                $("#ventana2").attr("src", "altaarticulo.aspx?comando=anexar&iduser=" + $("#iduser").val() + "&cadjson=" + cadenajson);
                $("#tcantidad").val("");
                $("#tmarcaprod").val("");
                $("#tserial").val("");
            });    


            $("#ventana2").attr("src", "altaarticulo.aspx?comando=reset&iduser=" + $("#iduser").val() + "&cadjson=");
        }


        function cambiarcombo () {
            var catego, i, entro = true;

            $("#hcategoria").val($(this).attr("id"));
            $("#categotitle").text($(this).attr("id"));
            $("#producto li").remove();
            catego = $(this).attr("id");

            for (i = 0; i < inventario.length; i++) {
                if (catego == inventario[i][0]) {
                    if (entro) {
                        $("#productotitle").text(inventario[i][1]);
                        $("#hproducto").val($("#productotitle").text());
                        entro = false;
                    }

                    $("#producto").append("\n<li id='" + inventario[i][1] + "'>" + inventario[i][1] + "</li>\n");
                }
            }

            $("#producto li").click(function () { $("#hproducto").val($(this).attr("id")); $("#productotitle").text($(this).attr("id")); });
        }



        function nuevo() {
            $("#boton").hide();
            $("#lacaja").hide();
            $("#lacaja2").show();
            //$("#boton2").attr("value", "Agregar");
            $("#boton2").text("Agregar");
            $("#cmd").val("nuevo");
            $("#tfactura").val("");
            $("#tfechafactura").val("");
            $("#tnsolicitud").val("");
            $("#tocompras").val("");
            $("#tcantidad").val("");
            $("#tmarcaprod").val("");
            $("#tserial").val("");
            $("#subirarchivo").show();
            $("#tfactura").focus();
        }

        function editar(indice) {
            //alert(indice + " - " + $("#ids").val());
            //alert($("#ct" + indice + " .c0").text()  + "//" + $("#ct" + indice + " .c1").text());
            $("#lacaja").hide();
            $("#lacaja2").show();
            //$("#boton2").attr("value", "Editar");
            $("#boton2").text("Editar");
            $("#tfactura").val($.trim($("#ct" + indice + " .c1").text()));
            $("#tfechafactura").val($.trim($("#ct" + indice + " .c3").text()));
            $("#tnsolicitud").val($.trim($("#ct" + indice + " .c5").text()));
            $("#tocompras").val($.trim($("#ct" + indice + " .c7").text()));            
            $("#tcantidad").val($.trim($("#ct" + indice + " .r5").text()));
            $("#tmarcaprod").val($.trim($("#ct" + indice + " .r7").text()));
            $("#tserial").val($.trim($("#ct" + indice + " .r9").text()));
            $("#categotitle").text($("#ct" + indice + " .r1").text());
            $("#hcategoria").val($("#ct" + indice + " .r1").text());
            $("#productotitle").text($("#ct" + indice + " .r3").text());
            $("#hproducto").val($("#ct" + indice + " .r3").text());
            $("#ubititle").text($("#ct" + indice + " .c9").text());
            $("#hubicacion").val($("#ct" + indice + " .c9").text());
            $("#subirarchivo").hide();
            $("#tfactura").focus();            
            
            /*$("#tubicacion").val($.trim($("#ct" + cad + " div:nth-child(2)").text().toString()));
            $("#tubicacion").focus();*/
        }

        function cancelar() {
            $("#ventana2").attr("src", "altaarticulo.aspx?comando=reset&iduser=" + $("#iduser").val() + "&cadjson=");
            $("#lacaja").show();
            $("#lacaja2").hide();
            $("#cmd").val("");
            $("#tubicacion").val("");
        }

        function filtrar(quien) {
            $("#elfiltro").val(quien);

            if (quien == "id") {
                if (($.trim($("#id1").val()) == "") || ($.trim($("#id2").val()) == "")) { alert("Los campos id1 y id2 son requerido."); return true; }
            }
            else if (quien == "factura") {
                if (($.trim($("#factura1").val()) == "") || ($.trim($("#factura2").val()) == "")) { alert("Los campos factura1 y factura2 son requerido."); return true; }
            }
            else if (quien == "solicitud") {
                if (($.trim($("#solicitud1").val()) == "") || ($.trim($("#solicitud2").val()) == "")) { alert("Los campos solicitud1 y solicitud2 son requerido."); return true; }
            }
            else if (quien == "norden") {
                if (($.trim($("#norden1").val()) == "") || ($.trim($("#norden2").val()) == "")) { alert("Los campos norden1 y norden2 son requerido."); return true; }
            }
            else if (quien == "fechafactura") {
                if (($.trim($("#fechafactura1").val()) == "") || ($.trim($("#fechafactura2").val()) == "")) { alert("Los campos fechafactura1 y fechafactura2 son requerido."); return true; }
            }

            document.forms[0].submit();
        }

        function act_boton() {            
            //switch ($("#boton2").attr("value")) {
            switch ($("#boton2").text()) {
                case "Agregar": if (chekeo(true)) { return; } $("#hfotofactura").val($.trim($("#fotofactura").val().split('\\').pop())); $("#cmd").val("nuevo"); break;
                case "Editar": alert("Deshabilitado"); /*if (chekeo(false)) { return; } $("#cmd").val("editar");*/ break;
            }

            document.forms[0].submit();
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




    </script>
    <title></title>
</head>
<body>
<form id="form1" runat="server">
<asp:HiddenField ID="iduser" runat="server" />
<asp:HiddenField ID="cmd" runat="server" />
<asp:HiddenField ID="ids" runat="server" />
<asp:HiddenField ID="hcategoria" runat="server" />
<asp:HiddenField ID="hproducto" runat="server" />
<asp:HiddenField ID="hubicacion" runat="server" />
<asp:HiddenField ID="hfotofactura" runat="server" />
<asp:HiddenField ID="elfiltro" runat="server" />
<asp:HiddenField ID="lafoto" runat="server" />
<asp:HiddenField ID="laqr" runat="server" />
    


    <div class="popup" id="popup">
  <div class="popup-inner">
    
      <img id="imagen" src="" />
    
    <a class="popup__close" href="#">X</a>
  </div>
</div>

   
<div class="modal-container" id="m1-o"">
  <div class="modal">
     <iframe id="laventana" src="" frameborder="0"></iframe>
    <a href="#m1-c" class="link-2"></a>
  </div>  
</div>
        

<asp:Panel ID="lacaja" runat="server">
<asp:Panel ID="pan3" runat="server">
<table border="0" cellspacing="0" width="98%" style="border-collapse:collapse;">
<tr>
<th align="left">
    <table border="0">
        <tr>
            <td>De:</td>
            <td><asp:TextBox ID="id1" CssClass="estilito" runat="server" placeholder="Id" MaxLength="50" autocomplete="off"></asp:TextBox></td>
            <td rowspan="2"><img id="filtroid" style="cursor:pointer;" height="30" src="../img/enviar4.png" onclick="filtrar('id');" /></td>
        </tr>
        <tr>
            <td>Hasta:</td>
            <td><asp:TextBox ID="id2" CssClass="estilito" runat="server" placeholder="Id" MaxLength="50" autocomplete="off"></asp:TextBox></td>
        </tr>
    </table>
</th>
<th align="left">
    <table border="0">
        <tr>
            <td>De:</td>
            <td><asp:TextBox ID="factura1" CssClass="estilito" runat="server" placeholder="# de Factura" MaxLength="50" autocomplete="off"></asp:TextBox></td>
            <td rowspan="2"><img id="filtrofactura" style="cursor:pointer;" height="30" src="../img/enviar4.png" onclick="filtrar('factura');" /></td>
        </tr>
        <tr>
            <td>Hasta:</td>
            <td><asp:TextBox ID="factura2" CssClass="estilito" runat="server" placeholder="# de Factura" MaxLength="50" autocomplete="off"></asp:TextBox></td>
        </tr>
    </table>
</th>
<th align="left">
    <table border="0">
        <tr>
            <td>De:</td>
            <td>
                <asp:TextBox ID="solicitud1" CssClass="estilito" runat="server" placeholder="# de Solicitud" MaxLength="50" autocomplete="off"></asp:TextBox></td>
            <td rowspan="2">
                <img id="filtrosolicitud" style="cursor: pointer;" height="30" src="../img/enviar4.png" onclick="filtrar('solicitud');" />
            </td>
        </tr>
        <tr>
            <td>Hasta:</td>
            <td><asp:TextBox ID="solicitud2" CssClass="estilito" runat="server" placeholder="# de Solicitud" MaxLength="50" autocomplete="off"></asp:TextBox></td>
        </tr>
    </table>
</th>
<th align="left">
    <table border="0">
        <tr>
            <td>De:</td>
            <td>
                <asp:TextBox ID="norden1" CssClass="estilito" runat="server" placeholder="# de Orden" MaxLength="50" autocomplete="off"></asp:TextBox></td>
            <td rowspan="2">
                <img id="filtrosonorden" style="cursor: pointer;" height="30" src="../img/enviar4.png" onclick="filtrar('norden');" />
            </td>
        </tr>
        <tr>
            <td>Hasta:</td>
            <td><asp:TextBox ID="norden2" CssClass="estilito" runat="server" placeholder="# de Orden" MaxLength="50" autocomplete="off"></asp:TextBox></td>
        </tr>
    </table>
</th>
<th align="left">
    <table border="0">
    <tr>
        <td width="155"><asp:TextBox ID="fechafactura1" CssClass="fechapicker2" runat="server" placeholder="Fecha Factura" autocomplete="off"></asp:TextBox></td>
        <td rowspan="2">
           <img id="filtrofechafactura" style="cursor: pointer;" height="30" src="../img/enviar4.png" onclick="filtrar('fechafactura');" />
        </td>
    </tr>
    <tr>        
        <td width="155"><asp:TextBox ID="fechafactura2" CssClass="fechapicker2" runat="server" placeholder="Fecha Factura" autocomplete="off"></asp:TextBox></td>
    </tr>
    </table>
</th>
<th align="right"><img id="imgmas" style="cursor:pointer;" width="30" height="30" src="../img/add.png" onclick="nuevo();" /></th>
</tr>
</table>
<asp:Panel ID="tablon" runat="server"></asp:Panel>
</asp:Panel>
</asp:Panel>



<center>
<asp:Panel ID="lacaja2" runat="server">
<asp:Panel ID="snuevo" runat="server">
    <asp:Label ID="laberror" runat="server" />


    <table border="0" cellpadding="0" cellspacing="0">
        <tr>
            <th align="center"><img height="40" src="../img/facturatitle.png" /></th>
            <th></th>
            <th align="center" colspan="3"><img height="40" src="../img/artititle.png" /></th>
        </tr>
        <tr>
            <td colspan="5"><hr /></td>
        </tr>
        <tr valign="top">
            <td class="fondin">
                <div class="input-container ic1">
                    <asp:TextBox ID="tfactura" CssClass="input" runat="server" placeholder=" " MaxLength="50" autocomplete="off"></asp:TextBox>
                    <div class="cut"></div>
                    <label for="tfactura" class="placeholder">Factura</label>
                </div>
                <br />
                <br />
                <br />
                <div id="subirarchivo">
                <label for="fotofactura" class="cosme">
                    <img src="../img/flechaarriba.png" width="35" height="40" />&nbsp; Foto Factura
                </label>
                <asp:FileUpload ID="fotofactura" onchange="cambiar()" runat="server" />
                </div>
                <br />
                <br />
                <br />
                <asp:TextBox ID="tfechafactura" CssClass="fechapicker" runat="server" placeholder="Fecha Factura" autocomplete="off"></asp:TextBox>
                <br />
                <div class="input-container ic2">
                    <asp:TextBox ID="tnsolicitud" CssClass="input" runat="server" placeholder=" " MaxLength="50" autocomplete="off"></asp:TextBox>
                    <div class="cut"></div>
                    <label for="tnsolicitud" class="placeholder"># de Solicitud</label>
                </div>
                <div class="input-container ic2">
                    <asp:TextBox ID="tocompras" CssClass="input" runat="server" placeholder=" " MaxLength="50" autocomplete="off"></asp:TextBox>
                    <div class="cut cut-long"></div>
                    <label for="tocompras" class="placeholder">Ord. de Compras</label>
                </div>

                <asp:Panel ID="comboubi" runat="server"></asp:Panel>
            </td>
            <td width="15"></td>
            <td align="center">
                <asp:Panel ID="combosinventario" runat="server"></asp:Panel>
                <div class="input-container ic2">                    
                    <asp:TextBox ID="tcantidad" CssClass="input" runat="server" placeholder=" " MaxLength="6" autocomplete="off"></asp:TextBox>
                    <div class="cut"></div>
                    <label for="tcantidad" class="placeholder">Cantidad</label>
                </div>
                <div class="input-container ic2">
                    <asp:TextBox ID="tmarcaprod" CssClass="input" runat="server" placeholder=" " MaxLength="100" autocomplete="off"></asp:TextBox>
                    <div class="cut cut-long"></div>
                    <label for="tmarcaprod" class="placeholder">Marca del Producto</label>
                </div>
                <div class="input-container ic2">
                    <asp:TextBox ID="tserial" CssClass="input" runat="server" placeholder=" " MaxLength="80" autocomplete="off"></asp:TextBox>
                    <div class="cut"></div>
                    <label for="tserial" class="placeholder">Serial</label>
                </div>
                <br />
                <center>
                    <table>
                        <tr>
                            <td colspan="2" style="font-size:15px;"><b>Generar Código QR?</b></td>
                        </tr>
                        <tr>
                            <td align="right"><input id="No" name="radio" type="radio" value="No" class="entrada" checked="checked" /></td>
                            <td align="left">No</td>
                        </tr>
                        <tr>
                            <td align="right"><input id="Si" name="radio" type="radio" value="Si" class="entrada" /></td>
                            <td align="left">Si</td>
                        </tr>
                    </table>
                </center>
                <br />
                <img id="anexar" height="50" src="../img/doublearrowgreen2.png" />
            </td>
            <td width="15"></td>
            <td><iframe id="ventana2" src="" scrolling="auto" frameborder="0"></iframe></td>
        </tr>        
    </table>


</asp:Panel>
    <br />
    <center>
        <button id="boton2" type="button" class="btn btn-primary btn-ghost" onclick="act_boton();"></button>&nbsp;
        <button type="button" class="btn btn-primary btn-ghost" onclick="cancelar();">Cancelar</button>
    </center>
</asp:Panel>
</center>

</form>






    <script id="rendered-js">

        var quien = "", togg = false;

        $(function () {
            $('.toggle').click(function (e) {
                e.preventDefault();
                $(this).closest('.category').siblings().removeClass('active');
                $(this).closest('.category').toggleClass('active');

                if (quien == "") {
                    quien = $(this).attr("id");
                    togg = true;
                    $("#c" + $(this).attr("id")).css('background-color', 'rgba(0, 255, 0, 0.4)');
                    $("#img" + quien).attr("src", "../img/fle10.png");
                }
                else if (quien == $(this).attr("id")) {
                    $("#img" + quien).attr("src", "../img/fle9.png");
                    quien = "";
                    togg = false;
                    $("#c" + $(this).attr("id")).css('background-color', 'rgba(0, 255, 0, 0.2)');
                }
                else {
                    $("#c" + quien).css('background-color', 'rgba(0, 255, 0, 0.2)');
                    $("#img" + quien).attr("src", "../img/fle9.png");
                    quien = $(this).attr("id");
                    togg = true;
                    $("#c" + $(this).attr("id")).css('background-color', 'rgba(0, 255, 0, 0.4)');
                    $("#img" + quien).attr("src", "../img/fle10.png");
                }
            });

            $("[id^='new']").click(function (e) {
                nuevo();
            });

            $("[id^='edition']").click(function (e) {
                $("#ids").val($(this).attr("id").substring(7));
                alert("Deshabilitado");
                ///editar($(this).attr("alt"));

            });

            $("[id^='delete']").click(function (e) {
                $("#ids").val($(this).attr("id").substring(6));
                //alert($("#fotofact" + $(this).attr("id").substring(6)).attr("alt"));
                //alert($("#fotoqr" + $(this).attr("id").substring(6)).attr("alt"));
                $("#lafoto").val($("#fotofact" + $(this).attr("id").substring(6)).attr("alt"));
                $("#laqr").val($("#fotoqr" + $(this).attr("id").substring(6)).attr("alt"));
                $("#cmd").val("borrar");
                document.forms[0].submit();
            });

            /*********************************************************/

            $('.dropdown').click(function () {
                $(this).attr('tabindex', 1).focus();
                $(this).toggleClass('active');
                $(this).find('.dropdown-menu').slideToggle(300);
            });
            $('.dropdown').focusout(function () {
                $(this).removeClass('active');
                $(this).find('.dropdown-menu').slideUp(300);
            });


            /*$('.dropdown .dropdown-menu li').click(function () {
                $(this).parents('.dropdown').find('span').text($(this).text());
                //$(this).parents('.dropdown').find('input').attr('value', $(this).attr('id'));
                $("#opcion").val($(this).attr('id'));
            });

            $('.dropdown-menu li').click(function () {
                var input = '<strong>' + $(this).parents('.dropdown').find('input').val() + '</strong>',
                    msg = '<span class="msg">Hidden input value: ';
                $('.msg').html(msg + input + '</span>');
            });*/

        });
    </script>



</body>
</html>

