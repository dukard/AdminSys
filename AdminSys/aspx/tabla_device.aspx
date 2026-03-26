<%@ Page Language="C#" AutoEventWireup="true" CodeFile="tabla_device.aspx.cs" Inherits="aspx_tabla_device" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <style>

        body{
            color:#FFFFFF;
        }



  
/*::-webkit-scrollbar-thumb {
    background-color: rgba(8,150,1,0.7);
    border-radius: 5px;
}

    ::-webkit-scrollbar-thumb:hover {
        background-color: rgba(0,255,0,0.7);
    }


    
#gv::-webkit-scrollbar-thumb {
    background-color: rgba(8,150,1,0.7);
    border-radius: 5px;
}

    #gv::-webkit-scrollbar-thumb:hover {
        background-color: rgba(0,255,0,0.7);
    }*/


    </style>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        
                 <asp:GridView ID="gv" runat="server" OnRowDataBound="data_enlace"></asp:GridView>
    </form>
</body>
</html>
