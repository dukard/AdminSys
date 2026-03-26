<%@ Page Language="C#" AutoEventWireup="true" CodeFile="envios.aspx.cs" Inherits="aspx_envios" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <style>

    html body {
        height: 98vh;        
        font-family: Verdana, sans-serif;        
        background-image: url(windows_green.jpg);
        background-size: cover;
        background-size: 100% 100%;
    }

    
::-webkit-scrollbar {
    width: 10px;
}

::-webkit-scrollbar-thumb {
    background-color: rgba(8,117,1,0.7);
    border-radius: 5px;
}

::-webkit-scrollbar-thumb:hover {
        background-color: rgba(0,255,0,0.7);
}

    .accordion {
        font-size: 20px;
        text-align: left;
        color: #12cf21;
        /*background: rgba(0,0,0,0.1);*/
        background: rgba(10,79,9,0.6);
        cursor: pointer;
        padding: 10px;
        width: 98%;
        border: none;
        outline: none;
        border-top-left-radius: 20px;
        border-top-right-radius: 20px;
        border-bottom-left-radius: 20px;
        border-bottom-right-radius: 20px;
        /*border-radius: 20px;*/
        transition: 0.4s;
        margin-top: 10px;
    }

    /*.active, .accordion:hover {
            background: rgba(247,255,0,0.2);
            background: rgba(93,4,117,0.5);
            box-shadow: 0 3px 15px 3px rgba(255,255,255,0.8);
        }*/

    .active {
        color:#FFFF00;
        background: rgba(93,4,117,0.6);
    }

    .accordion:hover {
        box-shadow: 0 3px 15px 3px rgba(255,255,255,0.8);
    }

.accordion:after {
  content: '\002B';
  color: #777;
  font-weight: bold;
  float: right;
  margin-left: 5px;
}

.active:after {
  content: "\2212";
}

    .panel {
        display: inline-grid;
        width: 95%;
        color: #FFFFFF;
        background: rgba(0,255,0,0.2);
        text-align: left;
        max-height: 0;
        padding: 0 20;
        overflow: hidden;
        margin: 0 30px 0 30px;
        border-bottom-left-radius: 10px;
        border-bottom-right-radius: 10px;
        transition: max-height 0.2s ease-out;
    }

    .encb0{
        color:#FFFFFF;
    }

    th{
        background:rgb(6,46,5,0.6);
        /*padding:5px;*/
    }

    /*td{        
        padding:5px;
    }*/

    .pintada{
        background:rgb(0, 255, 44, 0.40);
    }

     .pintada2{
         background:rgb(0, 255, 44, 0.90);
     }
    
/***********************************************************/



.button {
    text-decoration: none;
    font-size: 0.875rem;
    font-weight: 300;
    text-transform: uppercase;
    display: inline-block;
    border-radius: 1.5rem;
    /*background-color: #fff;
  color: #9191E9;*/
    /*padding: 1rem 2rem;*/
}

.popup {
    display: flex;
    align-items: center;
    justify-content: center;
    position: fixed;
    width: 100vw;
    height: 100vh;
    bottom: 0;
    right: 0;
    /*background-color: rgba(0, 0, 0, 0.7);*/
    background-color: rgba(0, 0, 0, 1.0);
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


.elqr {
    cursor: pointer;
    z-index:100;
}

/**************************************************/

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



</style>
    <title></title>
    <script type="text/javascript" src="../js/jquery-3.6.0.js"></script>
    <script type="text/javascript">

        var x, elqr;
        x = $(document);
        x.ready(def_eventos);

        function def_eventos() {
            
            $(".elqr").click(function () {
                $("#imagen").attr("src", $(this).attr("src"));
            });

            $("[id^='fotofactura']").click(function () {
                //alert($(this).attr("id").substr(11));
                //alert($(this).find("img").attr("src"));
                //$('#laventana').attr('src', $(this).find("img").attr("src"));
                //alert($(this).find("img").attr("alt"));
                $('#laventana').attr('src', $(this).find("img").attr("alt"));
            });

            $(".bborrar").click(function () {
                //alert($(this).attr("id"));
                $('#cmd').val("Borrar");
                $('#ids').val($(this).attr("id"));

                document.forms[0].submit();
            });

        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="quien" runat="server" />
        <asp:HiddenField ID="cmd" runat="server" />
        <asp:HiddenField ID="ids" runat="server" />
    </form>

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
        

    <center>
        <asp:Panel ID="grilla" runat="server"></asp:Panel>
    </center>

<script>
var acc = document.getElementsByClassName("accordion");
var i;

for (i = 0; i < acc.length; i++) {
  acc[i].addEventListener("click", function() {
    this.classList.toggle("active");
    var panel = this.nextElementSibling;
    if (panel.style.maxHeight) {
      panel.style.maxHeight = null;
    } else {
      panel.style.maxHeight = panel.scrollHeight + "px";
    } 
  });
}
</script>
   
</body>
</html>
