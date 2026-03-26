<%@ Page Language="C#" AutoEventWireup="true" CodeFile="soporte.aspx.cs" Inherits="aspx_soporte" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<style>

    .enc{
        display:inline-block;
        background: #087501;
        border-radius: 20px;
        padding:5px;
        /*margin: 3px 5px 3px 15px;*/
        border: 1px groove white;
    }

    #imgmas{
        cursor:pointer;
    }

    #c0{
        width:50px;
    }

    #c1{
        width:110px;
    }

    #c2{
        width:110px;
    }

    #c3{
        width:210px;
    }

    #c4{
    width:110px;
    }

    #c5{
    width:110px;
    }

    #c6{
    width:220px;
    }

    #c7{
    width:120px;
    }

    #c8{
    width:110px;
    }

    #c9{
    width:90px;
    }

    #c10{
    width:90px;
    }

    #c11{
     width:90px;
    }

    .bordo3    {
 display:inline-block;
-moz-border-radius-topleft: 5px;
-webkit-border-top-left-radius: 5px;
border-top-left-radius: 5px;
-moz-border-radius-topright: 5px;
-webkit-border-top-right-radius: 5px;
border-top-right-radius: 5px;    
-moz-border-radius-bottomright: 5px;
-webkit-border-bottom-right-radius: 5px;
border-bottom-right-radius: 5px;
-moz-border-radius-bottomleft: 5px;
-webkit-border-bottom-left-radius: 5px;
border-bottom-left-radius: 5px;
border:1px solid #FFFFFF;
}

#clientdat3{
    /*width:98vh;
    height:500px;*/
    /*background-color:rgba(60,147,234,0.8);
    background-color:rgba(0,76,114,0.8);*/
    background-color:rgba(8,117,1,0.8);
    overflow:auto;
}


     #modal2{
    width:100%;
    height:100%;
    display:none;
    -webkit-border-radius:8px;
    -moz-border-radius:8px;
    border-radius:8px;
    position:absolute !important;
    z-index:101;
    }



     
    #equis4{
    display:inline-block;
    position:relative;
    left: 97%;
    }

    
    .close2:hover
     {
        cursor: pointer;
     }

    
    .reveal-modal2-bg {
    position: fixed;
    height: 100%;
    width: 100%;
    z-index: 100;
    display: none;
    top: 0;
    left: 0;
    }




</style>

    <!-- <script type="text/javascript" src="../js/jquery-1.11.3.min.js"></script>  -->
    <script type="text/javascript" src="../js/jquery.min.js"></script>
    <script type="text/javascript" src="../js/jquery.reveal.js"></script>
    <script type="text/javascript">

        var x;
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
                $('#clientdat3').attr("src", $(this).attr("src"));
                $('#modal2').reveal({
                    animation: 'fade',
                    animationspeed: 600,
                    closeonbackgroundclick: true,
                    dismissmodalclass: 'close2'
                });                
            });
        }

        function nuevo() {
            $("#boton").hide();
            $("#lacaja").hide();
            $("#lacaja2").show();
            $("#boton2").attr("value", "Agregar");
            $("#cmd").val("nuevo");
            $("#tnombres").val("");
            $("#tapellidos").val("");
            $("#temail").val("");
            $("#ttelefono").val("");
            $("#Tlogin").val("");
            $("#Tpass").val("");
            //$("#tubicacion").val("");
            //$("#tubicacion").focus();
        }

        function editar(cad) {
            $("#lacaja").hide();
            $("#lacaja2").show();
            $("#boton2").attr("value", "Editar");
            $("#cmd").val("editar");

            $("#tnombres").val($.trim($("#ct" + cad + " div:nth-child(2)").text().toString()));
            $("#tapellidos").val($.trim($("#ct" + cad + " div:nth-child(3)").text().toString()));
            $("#temail").val($.trim($("#ct" + cad + " div:nth-child(4)").text().toString()));
            $("#ttelefono").val($.trim($("#ct" + cad + " div:nth-child(5)").text().toString()));
            $("#Tlogin").val($.trim($("#ct" + cad + " div:nth-child(8)").text().toString()));
            $("#Tpass").val($.trim($("#ct" + cad + " div:nth-child(9)").text().toString()));

            $('.dropdown .dropdown-menu li').parents('.dropdown').find('span').text($.trim($("#ct" + cad + " div:nth-child(6)").text().toString()));
            $("#opcion").val($.trim($("#ct" + cad + " div:nth-child(6)").text().toString()));
            $("#idedit").val($.trim($("#id" + cad).text().toString()));

            //alert($.trim($("#id" + cad).text().toString()));
            //$("#tubicacion").val($.trim($("#ct" + cad + " div:nth-child(2)").text().toString()));
            //$("#tubicacion").focus();
        }

        function cancelar() {
            $("#lacaja").show();
            $("#lacaja2").hide();
            //$("#tubicacion").val("");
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
                if (($.trim($("#Tlogin").val()) == "") || ($.trim($("#Tpass").val()) == "")) { alert("El log y pass es requerido."); return true; }
            }
            else {
                if (($.trim($("#Tlogin").val()) == "") || ($.trim($("#Tpass").val()) == "")) { alert("El log y pass es requerido."); return true; }
                if ($.trim($("#opcion").val()) == "") { alert("Seleccione Ubicacion."); return true; }
            }

            if ($.trim($("#temail").val()) != "") {
                if (!email_val($.trim($("#temail").val()))) { alert("Correo no válido."); return true; }
            }

            //if (chk_int($.trim($("#t3").val()))) { alert("Agencia:sólo numero entero."); return true; }

            return false;
        }

        function email_val(correo) {
            var regex = /^([a-zA-Z0-9_\.\-\+])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
            return regex.test(correo);
        }


    </script>
    <title></title>
</head>
<body>
<form id="form1" runat="server">
<asp:HiddenField ID="cmd" runat="server" />
<asp:HiddenField ID="ids" runat="server" />
<asp:HiddenField ID="opcion" runat="server" />
<asp:HiddenField ID="idedit" runat="server" />


    
    
    
        <div id='modal2'>
            <div id='equis4'><img class='close2' src='../img/equis3.png' alt='' /></div>
            <center>
            <iframe id="clientdat3" src="" style="width:95%;height:93vh;overflow:auto;" frameborder="0" class="bordo3"></iframe>
            </center>
        </div>
        






<asp:Panel ID="lacaja" runat="server">
<asp:Panel ID="pan3" runat="server">
  <table border="0" cellspacing="0" id="latabla" style="border-collapse:collapse;width:99%;">
  <tr id="larow">
  <th width="50"><div id="c0" class="enc">Id</div></th>
  <th width="110"><div id="c1" class="enc">Nombres</div></th>
  <th width="110"><div id="c2" class="enc">Apellidos</div></th>
  <th width="210"><div id="c3" class="enc">Email</div></th>
  <th width="110"><div id="c4" class="enc">Teléfono</div></th>
  <th width="110"><div id="c5" class="enc">Ubicación</div></th>
  <th width="220"><div id="c6" class="enc">Tshow</div></th>
  <th width="120"><div id="c7" class="enc">Login</div></th>
  <th width="110"><div id="c8" class="enc">Password</div></th>
  <th width="90"><div id="c9" class="enc">Fecha</div></th>
  <th width="90"><div id="c10" class="enc">Hora</div></th>
  <th width="90"><div id="c11" class="enc">QR</div></th>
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
    <asp:TextBox ID="tnombres" runat="server" MaxLength="50" required></asp:TextBox>
    <div class="underline"></div>
    <label for="">Nombres</label>
    </div>

    
    <div class="input-data">
    <asp:TextBox ID="tapellidos" runat="server" MaxLength="50" required></asp:TextBox>
    <div class="underline"></div>
    <label for="">Apellidos</label>
    </div>

    
    <div class="input-data">
    <asp:TextBox ID="temail" runat="server" MaxLength="30" required></asp:TextBox>
    <div class="underline"></div>
    <label for="">Email</label>
    </div>


    
    <div class="input-data">
    <asp:TextBox ID="ttelefono" runat="server" MaxLength="50" required></asp:TextBox>
    <div class="underline"></div>
    <label for="">Teléfono</label>
    </div>

    <asp:Panel ID="elcombo" runat="server"></asp:Panel>

    <!--
    Ubicacion:<br />
    <asp:DropDownList ID="ddl1" runat="server" AutoPostBack="false"></asp:DropDownList>
    -->

    
    <div class="input-data">
    <asp:TextBox ID="Tlogin" runat="server" MaxLength="15" required></asp:TextBox>
    <div class="underline"></div>
    <label for="">Login</label>
    </div>


    
    <div class="input-data">
    <asp:TextBox ID="Tpass" runat="server" MaxLength="15" required></asp:TextBox>
    <div class="underline"></div>
    <label for="">Password</label>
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
                editar($(this).attr("alt"));

            });

            $("[id^='delete']").click(function (e) {
                $("#ids").val($(this).attr("id").substring(6));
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
            $('.dropdown .dropdown-menu li').click(function () {
                $(this).parents('.dropdown').find('span').text($(this).text());
                //$(this).parents('.dropdown').find('input').attr('value', $(this).attr('id'));
                $("#opcion").val($(this).attr('id'));
                //////alert($(this).attr('id') + " - " + $(this).text());
            });
            /*End Dropdown Menu*/


            $('.dropdown-menu li').click(function () {
                /*var input = '<strong>' + $(this).parents('.dropdown').find('input').val() + '</strong>',
                    msg = '<span class="msg">Hidden input value: ';
                $('.msg').html(msg + input + '</span>');*/
            });

        });
    </script>



</body>
</html>

