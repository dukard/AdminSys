<%@ Page Language="C#" AutoEventWireup="true" CodeFile="categorias.aspx.cs" Inherits="aspx_categorias" %>

<!DOCTYPE html>


<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<style>

/*
#latabla {
    position: fixed;
}
*/

    .enc{
        background: #087501;
        border-radius: 20px;
        padding:10px;
        margin: 3px 5px 3px 5px;
        border: 1px groove white;
    }

    #imgmas{
        cursor:pointer;
    }


</style>

<!--
<link rel="stylesheet" href="../css/estilocategorias.css" />
-->

    <script type="text/javascript" src="../js/jquery-1.11.3.min.js"></script>
    <script type="text/javascript">

        var x;
        x = $(document);
        x.ready(def_eventos);

        function def_eventos() {

            //$("#ancho").val($("#lacaja").width());

            if ($("#cmd").val() == "nada") {
                $("#lacaja").hide();
                $("#lacaja2").hide();
            }

            if ($("#cmd").val() == "") {
                //$("#pan3").show();
                //$("#snuevo").hide();
                //$("#lacaja").css({ 'width': '99%' });
                $("#lacaja").show();
                $("#lacaja2").hide();
            }

        }


        function nuevo() {
            $("#boton").hide();
            //$("#pan3").hide();
            //$("#snuevo").show();
            //$("#lacaja").css({ 'width': $("#ancho").val(), 'left': '41%' });
            $("#lacaja").hide();
            $("#lacaja2").show();
            $("#boton2").attr("value", "Agregar");
            $("#cmd").val("nuevo");
            $("#tcategoria").val("");
            $("#tcategoria").focus();
        }

        function editar(cad) {
            //alert($.trim($("#ct" + cad + " div:nth-child(2)").text().toString()));
            //$("#pan3").hide();
            //$("#snuevo").show();
            //$("#lacaja").css({ 'width': $("#ancho").val(), 'left': '41%' });
            $("#lacaja").hide();
            $("#lacaja2").show();
            $("#boton2").attr("value", "Editar");
            $("#cmd").val("editar");
            $("#tcategoria").val($.trim($("#ct" + cad + " div:nth-child(2)").text().toString()));
            $("#tcategoria").focus();
        }

        function cancelar() {
            //$("#pan3").show();
            //$("#snuevo").hide();
            //$("#lacaja").css({ 'width': '99%', 'left': '0' });
            $("#lacaja").show();
            $("#lacaja2").hide();
            $("#tcategoria").val("");
        }


        function act_boton() {
            switch ($("#boton2").attr("value")) {
                case "Agregar": if (chekeo(true)) { return; } $("#cmd").val("nuevo"); break;
                case "Editar": if (chekeo(false)) { return; } $("#cmd").val("editar"); break;
            }

            document.forms[0].submit();
        }

        function chekeo(quien) {
            if (quien) {
                if ($.trim($("#tcategoria").val()) == "") { alert("El campo es requerido."); return true; }
            }
            else {
                if ($.trim($("#tcategoria").val()) == "") { alert("El campo es requerido."); return true; }
            }
            /*if (!email_val($.trim($("#t4").val()))) { alert("Correo no válido."); return true; }
            if (chk_int($.trim($("#t3").val()))) { alert("Agencia:sólo numero entero."); return true; }*/

            return false;
        }



    </script>
    <title></title>
</head>
<body>
<form id="form1" runat="server">
<asp:HiddenField ID="cmd" runat="server" />
<asp:HiddenField ID="ids" runat="server" />

<asp:Panel ID="lacaja" runat="server">
<asp:Panel ID="pan3" runat="server">
  <table border="0" cellspacing="0" width="98%" id="latabla" style="border-collapse:collapse;">
  <tr id="larow">
  <th align="left" width="50"><div class="enc">Id</div></th>
  <th align="left" width="500"><div class="enc">Categoria</div></th>
  <th align="right"><img id="imgmas" width="30" height="30" src="../img/add.png" onclick="nuevo();" /></th>
  </tr>
  </table>
<asp:Panel ID="tablon" runat="server"></asp:Panel>
</asp:Panel>
</asp:Panel>




<asp:Panel ID="lacaja2" runat="server">
<asp:Panel ID="snuevo" runat="server">
<asp:Label ID="laberror" runat="server" />

    <div class="input-data">
    <asp:TextBox ID="tcategoria" runat="server" MaxLength="50" required></asp:TextBox>
    <div class="underline"></div>
    <label for="">Categoria</label>
    </div>

    <div class="form-row submit-btn">
        <div class="input-data">
            <div class="inner"></div>
            <input id="boton2" type="button" onclick="act_boton();" />
        </div>
    </div>

    <div class="form-row submit-btn">
    <div class="input-data">
        <div class="inner"></div>
        <input id="boton3" type="button" value="CANCELAR" onclick="cancelar();" />
    </div>
</div>
</asp:Panel>
</asp:Panel>






    

                









</form>






    <script id="rendered-js">

        var quien = "", togg = false;

        $(function () {
            $('.toggle').click(function (e) {
                e.preventDefault();
                $(this).closest('.category').siblings().removeClass('active');
                $(this).closest('.category').toggleClass('active');

                //alert($(this).attr("id"));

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
                //alert($(this).attr("id").substring(3));
                nuevo();
            });

            $("[id^='edition']").click(function (e) {
                //alert($(this).attr("id").substring(7));
                $("#ids").val($(this).attr("id").substring(7));
                editar($(this).attr("alt"));

            });

            $("[id^='delete']").click(function (e) {
                //alert($(this).attr("id")  + " - " + $(this).attr("id").substring(6));
                $("#ids").val($(this).attr("id").substring(6));
                $("#cmd").val("borrar");
                document.forms[0].submit();
            });


        });
    </script>



</body>
</html>

