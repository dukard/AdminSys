<%@ Page Language="C#" AutoEventWireup="true" CodeFile="altaenvio.aspx.cs" Inherits="aspx_altaenvio" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <style>
        
html body {
    color: #FFFFFF;
    font-family: Verdana, sans-serif;
    font-size: 14px;
}

.fuente1{
    font-size: 20px;
    color:#00FF00;
}

.fuente2{
    font-size: 20px;
}

.input-container {
    height: 50px;
    position: relative;
    width: 100%;
}


.input {
    background-color: rgba(8,117,1,0.8);
    border-radius: 12px;
    border: 0;
    box-sizing: border-box;
    color: #fff;
    font-size: 18px;
    height: 100%;
    outline: 0;
    padding: 4px 20px 0;
    width: 100%;
}

.input:focus ~ .cut,
.input:not(:placeholder-shown) ~ .cut {
    transform: translateY(8px);
}

.placeholder {
    color: #fff;
    font-family: sans-serif;
    left: 20px;
    line-height: 14px;
    pointer-events: none;
    position: absolute;
    transform-origin: 0 50%;
    transition: transform 200ms, color 200ms;
    top: 20px;
}

.input:focus ~ .placeholder,
.input:not(:placeholder-shown) ~ .placeholder {
    transform: translateY(-30px) translateX(10px) scale(0.75);
}

.input:not(:placeholder-shown) ~ .placeholder {
    color: #FFFFFF;
}

.input:not(:placeholder-shown) ~ .cut {
    background-color: rgba(0,255,0,0.3);
}

.input:focus ~ .placeholder {
    color: #00FF00;
}

.input:focus ~ .cut {
    background-color: rgba(0,255,0,0.3);
}


.button {
    text-decoration: none;
    /*font-size: 0.875rem;
    font-weight: 300;
    text-transform: uppercase;
    display: inline-block;
    border-radius: 1.5rem;
    padding: 1rem 2rem;*/
}
   
.fondin{
    background-color: rgba(48,81,16,0.4);
    border-radius: 10px;
    padding:10px
}


.cut {
    border-radius: 10px;
    height: 20px;
    left: 20px;
    position: absolute;
    top: -20px;
    transform: translateY(0);
    transition: transform 200ms;
    width: 80px;
}

.cut-short {
    width: 60px;
}

.cut-long {
    width: 100px;
}

#combo1{
    z-index:100;
}

.container {
    width: 251px;
    /*margin: 40px auto 0;*/
    /*margin: 100px 0 0 0;*/ 
    text-align: center;
    /*margin-bottom: 80px;*/
}

/*Styling Selectbox*/
.dropdown {
    width: 250px;
    display: inline-block;
    background-color: rgba(0,255,0,0.2);
    border-radius: 2px;
    box-shadow: 0 0 2px rgb(255, 255, 255);
    transition: all .5s ease;
    position: relative;
    font-size: 18px;
    color: #FFFFFF;
    /*height: 100%;*/
    text-align: left
}

    .dropdown .select {
        cursor: pointer;
        display: block;
        padding: 10px
    }
    /*
        .dropdown .select > i {
            font-size: 13px;
            color: #888;
            cursor: pointer;
            transition: all .3s ease-in-out;
            float: right;
            line-height: 20px
        }
        */

    .dropdown:hover {
        box-shadow: 0 0 10px rgb(255, 255, 255)
    }

    .dropdown:active {
        /*cuando das click*/
        background-color: #FFFFFF;
    }

    .dropdown.active:hover,
    .dropdown.active {
        box-shadow: 0 0 4px rgb(255, 255, 255);
        border-radius: 2px 2px 0 0;
        background-color: rgba(8,117,1,0.5);
    }
    /*
        .dropdown.active .select > i {
            transform: rotate(-90deg)
        }
        */

    .dropdown .dropdown-menu {
        position: absolute;
        /*background-color:#FFFF00;*/
        background-color: rgba(0,255,0,0.8);
        width: 100%;
        left: 0;
        margin-top: 1px;
        box-shadow: 0 1px 2px rgb(255, 255, 255);
        border-radius: 0 1px 2px 2px;
        overflow: hidden;
        display: none;
        max-height: 150px;
        overflow-y: auto;
        z-index: 5
    }

        .dropdown .dropdown-menu li {
            padding: 10px;
            transition: all .2s ease-in-out;
            cursor: pointer
        }

    .dropdown .dropdown-menu {
        padding: 0;
        list-style: none
    }

        .dropdown .dropdown-menu li:hover {
            background-color: rgba(0,0,0,0.5);
        }

        .dropdown .dropdown-menu li:active {
            background-color: rgba(8,117,1,0.5);
        }

.dropdown-menu::-webkit-scrollbar {
    width: 10px;
}

.dropdown-menu::-webkit-scrollbar-thumb {
    background-color: rgba(8,117,1,0.7);
    border-radius: 5px;
}

    .dropdown-menu::-webkit-scrollbar-thumb:hover {
        background-color: rgba(0,255,0,0.7);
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

/******************checkboxes******************/


  .checkbox-wrapper-43{
      margin-bottom:15px;
  }

  .checkbox-wrapper-43 input[type="checkbox"] {
      display: none;
      visibility: hidden;
  }

  .checkbox-wrapper-43 label {
      display: inline-block;
  }

  .checkbox-wrapper-43 .check {
      cursor: pointer;
      position: relative;
      margin: auto;
      width: 18px;
      height: 18px;
      -webkit-tap-highlight-color: transparent;
      transform: translate3d(0, 0, 0);
  }

      .checkbox-wrapper-43 .check:before {
          content: "";
          position: absolute;
          top: -15px;
          left: -15px;
          width: 48px;
          height: 48px;
          border-radius: 50%;
          /*background: rgba(34,50,84,0.03);*/
          background: rgba(255,255,255,0.2);
          opacity: 0;
          transition: opacity 0.2s ease;
      }

      .checkbox-wrapper-43 .check svg {
          position: relative;
          z-index: 1;
          fill: none;
          stroke-linecap: round;
          stroke-linejoin: round;
          /*stroke: #c8ccd4;*/
          stroke: #FFFFFF;
          stroke-width: 1.5;
          transform: translate3d(0, 0, 0);
          transition: all 0.2s ease;
      }

          .checkbox-wrapper-43 .check svg path {
              stroke-dasharray: 60;
              stroke-dashoffset: 0;
          }

          .checkbox-wrapper-43 .check svg polyline {
              stroke-dasharray: 22;
              stroke-dashoffset: 66;
          }

      .checkbox-wrapper-43 .check:hover:before {
          opacity: 1;
      }

      .checkbox-wrapper-43 .check:hover svg {
          stroke: #00FF00;
      }

  .checkbox-wrapper-43 input[type="checkbox"]:checked + .check svg {
      stroke: #00FF00;
  }

      .checkbox-wrapper-43 input[type="checkbox"]:checked + .check svg path {
          stroke-dashoffset: 60;
          transition: all 0.3s linear;
      }

      .checkbox-wrapper-43 input[type="checkbox"]:checked + .check svg polyline {
          stroke-dashoffset: 42;
          transition: all 0.2s linear;
          transition-delay: 0.15s;
      }

      
#pan1 {
    display:inline-block;
    width: 74vw;
    height: 68vh;
    background-color: rgba(0,255,0,0.3);
    border-radius: 20px;
    padding: 10px;
    overflow:auto;
    /*box-shadow: 0 3px 15px 3px rgba(255,255,255,0.8);    
    box-sizing: border-box;
    margin:10px;
    border: 1px solid yellow;*/    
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


/***************************************/


.popup {
    display: flex;
    align-items: center;
    justify-content: center;
    position: fixed;
    width: 100vw;
    height: 100vh;
    bottom: 0;
    right: 0;
    background-color: rgba(0, 0, 0, 0.7);
    z-index: 3;
    visibility: hidden;
    opacity: 0;
    overflow: hidden;
    transition: 0.64s ease-in-out;
    /*border: 2px solid yellow;*/
}

.popup-inner {
    position: relative;
    bottom: -100vw;
    right: -100vh;
    align-items: center;
    display: flex;
    max-width: 90%;
    max-height: 90%;
    /*width: 50vw;
    height: 50vh;*/
    padding: 50px;
    border-radius: 20px;
    transform: rotate(32deg);
    transition: 0.64s ease-in-out;
    /*border: 2px solid yellow;*/
    overflow: auto;
    box-shadow: 0 3px 15px 3px rgba(255,255,255,0.8);
}

    .popup-inner::-webkit-scrollbar {
        width: 10px;
    }

    .popup-inner::-webkit-scrollbar-thumb {
        background-color: rgba(8,117,1,0.7);
        border-radius: 5px;
    }

        .popup-inner::-webkit-scrollbar-thumb:hover {
            background-color: rgba(0,255,0,0.7);
        }


.popup:target {
    visibility: visible;
    opacity: 1;
}

    .popup:target .popup-inner {
        bottom: 0;
        right: 0;
        transform: rotate(0);
    }

.popup__close {
    position: absolute;
    right: 0rem;
    top: 0rem;
    width: 3rem;
    height: 3rem;
    font-size: 0.875rem;
    font-weight: 300;
    border-radius: 100%;
    background-color: rgba(8,117,1,0.7);
    box-shadow: 0 3px 15px 3px rgba(255,255,255,0.8);
    z-index: 8;
    color: #fff;
    line-height: 3rem;
    text-align: center;
    cursor: pointer;
    text-decoration: none;
}

/**************************************************/


    .checkbox-wrapper-ansina input[type="checkbox"] {
        display: none;
        visibility: hidden;
    }

    .checkbox-wrapper-ansina label {
        display: inline-block;
    }

    .checkbox-wrapper-ansina .check {
        cursor: pointer;
        position: relative;
        margin: auto;
        width: 18px;
        height: 18px;
        -webkit-tap-highlight-color: transparent;
        transform: translate3d(0, 0, 0);
    }

        .checkbox-wrapper-ansina .check:before {
            content: "";
            position: absolute;
            top: -15px;
            left: -15px;
            width: 48px;
            height: 48px;
            border-radius: 50%;
            background: rgba(34,50,84,0.03);
            /*background: rgba(0,255,0,0.03);*/
            opacity: 0;
            transition: opacity 0.2s ease;
        }

        .checkbox-wrapper-ansina .check svg {
            position: relative;
            z-index: 1;
            fill: none;
            stroke-linecap: round;
            stroke-linejoin: round;
            stroke: #c8ccd4;
            stroke-width: 1.5;
            transform: translate3d(0, 0, 0);
            transition: all 0.2s ease;
        }

            .checkbox-wrapper-ansina .check svg path {
                stroke-dasharray: 60;
                stroke-dashoffset: 0;
            }

            .checkbox-wrapper-ansina .check svg polyline {
                stroke-dasharray: 22;
                stroke-dashoffset: 66;
            }

        .checkbox-wrapper-ansina .check:hover:before {
            opacity: 1;
        }

        .checkbox-wrapper-ansina .check:hover svg {
            stroke: #00FF00;
        }

    .checkbox-wrapper-ansina input[type="checkbox"]:checked + .check svg {
        stroke: #00FF00;
    }

        .checkbox-wrapper-ansina input[type="checkbox"]:checked + .check svg path {
            stroke-dashoffset: 60;
            transition: all 0.3s linear;
        }

        .checkbox-wrapper-ansina input[type="checkbox"]:checked + .check svg polyline {
            stroke-dashoffset: 42;
            transition: all 0.2s linear;
            transition-delay: 0.15s;
        }


/*******************************************************************************************/

    </style>
    <link rel='stylesheet' href='../css/aqua2.min.css' media='screen' />
    <link rel="stylesheet" href="../css/jquery200-ui.css" />
    <title></title>
    <script type="text/javascript" src="../js/jquery-3.6.0.js"></script>
    <script type="text/javascript" src="../js/jquery100-ui.js"></script>
  <script type="text/javascript">

      var x, elqr;
      x = $(document);
      x.ready(def_eventos);

      function def_eventos() {
          otravez();
          $("#boton2").text("Agregar");
          $("#gv").attr("style", "border-collapse:collapse;");
          $("[id^='gv_nek0']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:60px;");
          $("[id^='gv_nek1']").attr("style", "width:0px;display:none;");
          $("[id^='gv_nek2']").attr("style", "width:0px;display:none;");
          $("[id^='gv_nek3']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:100px;");
          $("[id^='gv_nek4']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:250px;");
          $("[id^='gv_nek5']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:50px;");
          $("[id^='gv_nek6']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:100px;");
          $("[id^='gv_nek7']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:150px;");
          $("[id^='gv_nek8']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:140px;");
          $("[id^='gv_nek9']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:40px;");

          $("[class^='hor']").attr("style", "font-size:16px;border-bottom-style:groove;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;border-color:#FFFFFF;");
          $("#encab0").attr("style", "font-size:18px;border-bottom-style:groove;border-bottom-width:thin;border-color:#00FF00;color:#FFFF00;");


          //$("#soporte").val($(this).attr("id"));
          $("#elsoporte li").click(function () { $("#soporte").val($(this).attr("id")); $("#soportetitle").text($(this).text()); });

          $(".elqr").click(function () {
              //alert($(this).attr("src"));
              $("#imagen").attr("src", $(this).attr("src"));
          });

          $("#cbx-0").click(function () {
              $("[id^='cbx-']").prop('checked', $("#cbx-0").is(':checked'));
          });

          $("#recargar").click(function () {
              if (window.parent) {
                  window.parent.location.reload();
              } else {
                  console.log("No parent window found.");
              }
          });
          
      }

      function act_boton() {
          //switch ($("#boton2").attr("value")) {
          switch ($("#boton2").text()) {
              case "Agregar": if (chekeo(true)) { return; } cargardatos(); break;
              case "Editar": alert("Deshabilitado"); /*if (chekeo(false)) { return; } $("#cmd").val("editar");*/ break;
          }

          if ($("#articulos").val() == "") { alert("lista de artículos vacio..."); return; }

          document.forms[0].submit();
      }

      function chekeo(quien) {
          if (quien) {
              if (($.trim($("#nombre1").val()) == "")) { alert("Nombre1 es requerido."); return true; }
              if (($.trim($("#email1").val()) == "")) { alert("Email1 es requerido."); return true; }
              if ($.trim($("#email1").val()) != "") {
                  if (!email_val($.trim($("#email1").val()))) { alert("Correo email1 no válido."); return true; }
              }
              if ($.trim($("#email2").val()) != "") {
                  if (!email_val($.trim($("#email2").val()))) { alert("Correo email2 no válido."); return true; }
              }
          }
          else {
              if (($.trim($("#tfactura").val()) == "") || ($.trim($("#tfechafactura").val()) == "") || ($.trim($("#tnsolicitud").val()) == "") || ($.trim($("#tocompras").val()) == "") || ($.trim($("#hubicacion").val()) == "")) { alert("Los campos son requerido."); return true; }
          }

          /////if (chk_int($.trim($("#tcantidad").val()))) { alert("Cantidad:sólo numero entero."); return true; }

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

      function cargardatos() {
          var losarticulos = "";

          $("#cmd").val("nuevo");

          /*$("input[@type=checkbox][@checked]").each(function () {
              alert("ansina");
          });*/

          $("[id^='cbx-']").each(function () {
              //alert($(this).attr("id"));
              //alert($(this).attr("id") + "->" + $("#" + $(this).attr("id")).is(':checked'));              

              if (($(this).attr("id")!="cbx-0")&&($("#" + $(this).attr("id")).is(':checked') == true)) {
                  //alert($(this).attr("id").replaceAll("cbx-", ""));
                  losarticulos += $(this).attr("id").replaceAll("cbx-", "") + "|";
              }

          });

          $("#articulos").val(losarticulos.substring(0, (losarticulos.length - 1)));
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


  </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="idrecepcion" runat="server" />
        <asp:HiddenField ID="cmd" runat="server" />
        <asp:HiddenField ID="articulos" runat="server" />
        <asp:HiddenField ID="soporte" runat="server" />
        <asp:Panel ID="todo" runat="server">

        <div class="popup" id="popup">
            <div class="popup-inner">

                <img id="imagen" src="" />

                <a class="popup__close" href="#">X</a>
            </div>
        </div>

      
    <center>
        <table border="0" style="background-color: #005913;border-radius:12px;" cellpadding="0" cellspacing="0">
            <tr>
                <td><div class="fuente1">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Id:</div></td>
                <td><asp:Label runat="server" ID="labid" CssClass="fuente2"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td><div class="fuente1">Factura:</div></td>
                <td><asp:Label runat="server" ID="labfactura" CssClass="fuente2"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td><div class="fuente1">Solicitud:</div></td>
                <td><asp:Label runat="server" ID="labsolicitud" CssClass="fuente2"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td><div class="fuente1">Ord. Compra:</div></td>
                <td><asp:Label runat="server" ID="labocompra" CssClass="fuente2"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td><div class="fuente1">Ubicacion:</div></td>
                <td><asp:Label runat="server" ID="labubicacion" CssClass="fuente2"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                <td><div class="fuente1">Asignado:</div></td>
                <td><asp:Label runat="server" ID="labasignado" CssClass="fuente2"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>                
            </tr>
            <tr>
                <td colspan="12" style="padding-left:15px;padding-right:15px;"><hr /></td>
            </tr>
        </table>
        <br />
        <table border="0" cellpadding="0" cellspacing="0" style="width: 98vw;">
        <tr valign="top">
        <td class="fondin">            
            <asp:Panel ID="combosoporte" runat="server"></asp:Panel>
            <br /><br /><br />
            <div class="input-container ic1">
                <asp:TextBox ID="nombre1" CssClass="input" runat="server" placeholder=" " MaxLength="100" autocomplete="off"></asp:TextBox>
                <div class="cut"></div>
                <label for="nombre1" class="placeholder">Nombre 1</label>
            </div>
            <br /><br />
            <div class="input-container ic2">
                <asp:TextBox ID="email1" CssClass="input" runat="server" placeholder=" " MaxLength="50" autocomplete="off"></asp:TextBox>
                <div class="cut"></div>
                <label for="email1" class="placeholder">Email 1</label>
            </div>
            <br /><br />
            <div class="input-container ic2">
                <asp:TextBox ID="puesto1" CssClass="input" runat="server" placeholder=" " MaxLength="100" autocomplete="off"></asp:TextBox>
                <div class="cut cut-long"></div>
                <label for="puesto1" class="placeholder">Puesto 1</label>
            </div>
            <br /><br />
            <div class="input-container ic2">                    
                <asp:TextBox ID="nombre2" CssClass="input" runat="server" placeholder=" " MaxLength="100" autocomplete="off"></asp:TextBox>
                <div class="cut"></div>
                <label for="nombre2" class="placeholder">Nombre 2</label>
            </div>
            <br /><br />
            <div class="input-container ic2">
                <asp:TextBox ID="email2" CssClass="input" runat="server" placeholder=" " MaxLength="50" autocomplete="off"></asp:TextBox>
                <div class="cut cut-long"></div>
                <label for="email2" class="placeholder">Email 2</label>
            </div>
            <br /><br />
            <div class="input-container ic2">
                <asp:TextBox ID="puesto2" CssClass="input" runat="server" placeholder=" " MaxLength="100" autocomplete="off"></asp:TextBox>
                <div class="cut"></div>
                <label for="puesto2" class="placeholder">Puesto 2</label>
            </div>      
            </td>
            <td style="width: 2vw;"></td>
        <td style="width: 78vw;" class="fondin">
            <center>
                <asp:Panel ID="pan1" runat="server">
                   <asp:GridView ID="gv" runat="server" GridLines="None" onrowdatabound="data_enlace"></asp:GridView>
                </asp:Panel>
            </center>
        </td>
    </tr>        
</table>

    <button id="boton2" type="button" class="btn btn-primary btn-ghost" onclick="act_boton();"></button>
</center>

    </asp:Panel>



        <asp:Panel ID="siguiente" runat="server">
            <pre>







            </pre>
            <center><img id="recargar" src="../img/regresar.png" style="cursor:pointer" height="50" /></center>

        </asp:Panel>
    </form>



    
    <script id="rendered-js">

        var quien = "", togg = false;

        $(function () {
            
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
