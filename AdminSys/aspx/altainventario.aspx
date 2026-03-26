<%@ Page Language="C#" AutoEventWireup="true" CodeFile="altainventario.aspx.cs" Inherits="aspx_altainventario" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<style>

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

    #enviar4{
    cursor:pointer;
    padding-left:20px;
    }

    #elcombo2{
        padding-left:50px;
    }


     /*Styling Selectbox*/
 .dropdown {
     width: 400px;
     display: inline-block;
     background-color:rgba(0,255,0,0.3);
     border-radius: 2px;
     box-shadow: 0 0 2px rgb(255, 255, 255);
     transition: all .5s ease;
     position: relative;
     font-size: 14px;
     color: #FFFFFF;
     height: 100%;
     text-align: left
 }

     .dropdown .select1 {
         cursor: pointer;
         display: block;
         padding: 10px;
     }

         /*.dropdown .select1 > i {
             font-size: 13px;
             color: #FFFFFF;
             cursor: pointer;
             transition: all .3s ease-in-out;
             float: right;
             line-height: 20px
         }*/

     .dropdown:hover {
         box-shadow: 0 0 4px rgb(0, 255, 0);
     }

     .dropdown:active {
         background-color: #FFFF00;
     }

     .dropdown.active:hover,
     .dropdown.active {
         box-shadow: 0 0 4px rgb(255, 0, 0);
         border-radius: 2px 2px 0 0;
         background-color: rgba(0,255,0,0.6);
     }

         .dropdown.active .select1 > i {
             transform: rotate(-90deg)
         }

     .dropdown .dropdown-menu {
         position: absolute;
         background-color: #fff;
         width: 100%;
         left: 0;
         margin-top: 1px;
         box-shadow: 0 1px 2px rgb(255, 255, 255);
         border-radius: 0 1px 2px 2px;
         overflow: hidden;
         display: none;
         max-height: 144px;
         overflow-y: auto;
         z-index: 9;
     }



         .dropdown .dropdown-menu li {
             padding: 10px;
             transition: all .2s ease-in-out;
             cursor: pointer
         }

     .dropdown .dropdown-menu {
         padding: 0;
         list-style: none;
         background-color: rgba(0,255,0,0.3);
     }

         .dropdown .dropdown-menu li:hover {
             background-color: rgba(0,255,0,0.3);
         }

         .dropdown .dropdown-menu li:active {
             background-color: #FF0000;
         }

                 
.dropdown-menu::-webkit-scrollbar {
    width: 10px;
}

.dropdown-menu::-webkit-scrollbar-thumb {
    background-color: rgba(0,255,0,0.4);
    border-radius: 5px;
}

.dropdown-menu::-webkit-scrollbar-thumb:hover {
    background-color: rgba(0,255,0,0.7);
}


</style>

    <!-- <script type="text/javascript" src="../js/jquery-1.11.3.min.js"></script> -->
    <script type="text/javascript" src="../js/jquery-3.7.1.js"></script>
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

            $("#filtro4").val("Todas");

            $(".select-dropdown li").click(function () {
                $('#opseleccionado').val($.trim(this.children[1].textContent));
                selectedValue.textContent = $.trim(this.children[1].textContent);
                customSelect.classList.remove("active");
            });

        }


        function nuevo() {
            $("#boton").hide();
            $("#lacaja").hide();
            $("#lacaja2").show();
            $("#boton2").attr("value", "Agregar");
            $("#cmd").val("nuevo");
            $("#tartprod").val("");
        }

        function editar(cad) {
            $("#lacaja").hide();
            $("#lacaja2").show();
            $("#boton2").attr("value", "Editar");
            $("#cmd").val("editar");
            $("#opseleccionado").val($.trim($("#ct" + cad + " div:nth-child(2)").text().toString()));
            selectedValue.textContent = $.trim($("#ct" + cad + " div:nth-child(2)").text().toString());
            $("#tartprod").val($.trim($("#ct" + cad + " div:nth-child(3)").text().toString()));            
        }

        function cancelar() {
            $("#lacaja").show();
            $("#lacaja2").hide();
            $("#tartprod").val("");
        }

        function filtrar() {
            $("#cmd").val("filtrar");            
            document.forms[0].submit();
        }


        function act_boton() {
            switch ($("#boton2").attr("value")) {
                case "Agregar": if (chekeo(true)) { return; } $("#cmd").val("nuevo"); $("#hartprod").val($.trim($("#tartprod").val())); break;
                case "Editar": if (chekeo(false)) { return; } $("#cmd").val("editar"); $("#hartprod").val($.trim($("#tartprod").val())); break;
            }

            document.forms[0].submit();
        }

        function chekeo(quien) {
            if (quien) {
                if ($("#opseleccionado").val() == "" || $.trim($("#tartprod").val()) == "") { alert("Los campos son requeridos."); return true; }
            }
            else {
                if ($("#opseleccionado").val() == "" || $.trim($("#tartprod").val()) == "") { alert("Los campos son requeridos."); return true; }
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
<asp:HiddenField ID="opseleccionado" runat="server" />
<asp:HiddenField ID="hartprod" runat="server" />
<asp:HiddenField ID="filtro4" runat="server" />


<asp:Panel ID="lacaja" runat="server">
<asp:Panel ID="pan3" runat="server">
  <table border="0" cellspacing="0" width="98%" id="latabla" style="border-collapse:collapse;">
  <tr id="larow">
  <th align="left" width="60"><div class="enc">Id</div></th>
  <th align="left" width="260"><div class="enc">Categoria</div></th>
  <th align="left" width="610"><div class="enc">Artículo/Producto</div></th>
  <th width="420">
      <asp:Panel ID="elcombo2" runat="server"></asp:Panel>      
  </th>
  <th align="left"><img id="enviar4" height="30" src="../img/enviar4.png" onclick="filtrar();" /></th>
  <th align="right"><img id="imgmas" width="30" height="30" src="../img/add.png" onclick="nuevo();" /></th>
  </tr>
  </table>
<asp:Panel ID="tablon" runat="server"></asp:Panel>
</asp:Panel>
</asp:Panel>




<asp:Panel ID="lacaja2" runat="server">
<asp:Panel ID="snuevo" runat="server">
<asp:Label ID="laberror" runat="server" />




<asp:Panel ID="elcombo" runat="server"></asp:Panel>



    <div class="input-data">
    <input id="tartprod" maxlength="50" required />
    <!--   <asp:TextBox ID="tcategoria" runat="server" MaxLength="50" required></asp:TextBox>   ->
    <!--   <asp:TextBox ID="tartprod" runat="server" MaxLength="50" oninvalid="this.setCustomValidity(' ')" oninput="setCustomValidity(' ')" required></asp:TextBox>   -->
    <div class="underline"></div>
    <label for="">Artículo o Producto</label>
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

    <script id="rendered-js2">


        const customSelect = document.querySelector(".custom-select");
        const selectBtn = document.querySelector(".select-button");
        const selectedValue = document.querySelector(".selected-value");
        
        //////const optionsList = document.querySelectorAll(".select-dropdown li");

        // add click event to select button
        selectBtn.addEventListener("click", () => {
            // add/remove active class on the container element
            customSelect.classList.toggle("active");
            // update the aria-expanded attribute based on the current state
            selectBtn.setAttribute(
                "aria-expanded",
                selectBtn.getAttribute("aria-expanded") === "true" ? "false" : "true");

        });

        
        /*optionsList.forEach(option => {
            function handler(e) {
                // Click Events
                if (e.type === "click" && e.clientX !== 0 && e.clientY !== 0) {
                    selectedValue.textContent = $.trim(this.children[1].textContent);
                    customSelect.classList.remove("active");

                }
                // Key Events
                if (e.key === "Enter") {
                    selectedValue.textContent = $.trim(this.textContent);
                    customSelect.classList.remove("active");
                }

                $('#opseleccionado').val(selectedValue.textContent);
            }

            option.addEventListener("keyup", handler);
            option.addEventListener("click", handler);
        });*/

        
    </script>

     <script id="rendered-js3">
         /*Dropdown Menu*/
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
             $(this).parents('.dropdown').find('input').attr('value', $(this).attr('id'));
         });
         /*End Dropdown Menu*/


         $('.dropdown-menu li').click(function () {
             /*var input = '<strong>' + $(this).parents('.dropdown').find('input').val() + '</strong>',
                 msg = '<span class="msg">Hidden input value: ';
             $('.msg').html(msg + input + '</span>');*/
             //alert($(this).parents('.dropdown').find('input').val());

             $("#filtro4").val($(this).parents('.dropdown').find('input').val());
         });
         
     </script>


</body>
</html>

