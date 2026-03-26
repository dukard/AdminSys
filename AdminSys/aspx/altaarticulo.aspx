<%@ Page Language="C#" AutoEventWireup="true" CodeFile="altaarticulo.aspx.cs" Inherits="aspx_altaarticulo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <style>
        .bquitar{
            cursor:pointer;
        }

        
::-webkit-scrollbar {
    width: 10px;
}

::-webkit-scrollbar-thumb {
    /*background-color: rgba(8,117,1,0.7);*/
    background-color: rgba(0,255,0,0.4);
    border-radius: 5px;
}

::-webkit-scrollbar-thumb:hover {
        background-color: rgba(0,255,0,0.7);
    }




    </style>
    <title></title>
    <script type="text/javascript" src="../js/jquery-1.11.3.min.js"></script>
<script type="text/javascript">

    var x;
    x = $(document);
    x.ready(def_eventos);

    function def_eventos() {
        otravez();
        $("#gv").attr("style", "border-collapse:collapse;");
        $("[id^='gv_nek0']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:90px;");
        $("[id^='gv_nek1']").attr("style", "display:none;");
        $("[id^='gv_nek2']").attr("style", "display:none;");
        $("[id^='gv_nek3']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:150px;");
        $("[id^='gv_nek4']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:230px;");
        $("[id^='gv_nek5']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:90px;");
        $("[id^='gv_nek6']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:170px;");
        $("[id^='gv_nek7']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:200px;");
        $("[id^='gv_nek8']").attr("style", "display:none;");
        //$("#larow").attr("style", "font-size:15px;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;color:#FFFFFF");
        $("#encab0").attr("style", "font-size:20px;color:#FFFFFF;background-color: rgba(0,0,0,0.4);");
        $("[class^='hor']").attr("style", "font-size:18px;color:#FFFFFF");
        ///////////////$("[class^='hor']").attr("style", "font-size:15px;border-color:#00FFFF;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;color:#FFFFFF");
        $("[class^='hor']").hover(estilo1, estilo2);
        /*$("#pan3").width((((screen.width) * 83) / 100))
        $("#pan3").height((((screen.height) * 76) / 100));*/
        $(".bquitar").click(quitar_art);
    }

    function quitar_art() {
        //alert($(this).attr("id").substring(1));
        $("#ids").val($(this).attr("id").substring(1));
        $("#cmd").val("borrar");
        document.forms[0].submit();
    }

    function otravez() {
        var i = 0;
        $("#gv tr").each(function () {
            if (i > 0) {
                $(this).attr("id", $.trim($(this).children(":eq(0)").text()) + "_" + i);
                $(this).attr("class", "hor" + i);
                $(this).children(":first").attr("id", "ver" + i);
                $(this).find('td').eq(7).after("<td><img id='q" + $.trim($(this).children(":eq(0)").text()) + "' width='30' height='30' class='bquitar' src='../img/botonx.png' /></td>");
            }
            else {
                $(this).attr("id", "encab0");
                $(this).find('th').eq(7).after('<th></th>');
            }
            i++;
        }
        );
    }


    function estilo1() {
        $("#" + $(this).attr("id")).attr("style", "font-size:18px;color:#FFFFFF;font-weight: bold;background-color: rgba(0,0,0,0.2);cursor:pointer;");
    }

    function estilo2() {
        $("#" + $(this).attr("id")).attr("style", "font-size:18px;color:#FFFFFF;background-color: rgba(0,0,0,0);cursor:default;");
    }

</script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="hiduser" runat="server" />
        <asp:HiddenField ID="cmd" runat="server" />
        <asp:HiddenField ID="ids" runat="server" />


        <asp:GridView ID="gv" runat="server" GridLines="None" onrowdatabound="data_enlace"></asp:GridView>
    </form>
</body>
</html>
