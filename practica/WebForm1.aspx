<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="practica.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <link type="text/css" rel="stylesheet" href="StyleSheet1.css?id=1"/>
    <title>Ejercicio</title>
</head>
 
<body>
    <form id="form1" runat="server">
        <div id="header">
            Bienvenido a la clase de programación
        </div>
        <div style="background-color:brown";min-height: 500 px>
            <table>
                <tr>
                    <th>
                      Tipo
                    </th>
                    <th>
                        NUMERO UNO
                    </th>
                    <th>
                        NUMERO DOS
                    </th> 
                    <th>
                        ACCIONES
                    </th>
                    <th>
                        RESULTADO
                    </th>
                 </tr>
                <tr> 
                    <td>
                        suma sin java script
                    </td>
                        
                    <td>
                        <asp:TextBox ID="TextNum1" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:TextBox ID="TextNum2" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Button ID="SUMAR" runat="server" Text="Sumar" OnClick="SUMAR_Click"></asp:Button>
                    </td>
                    <td>
                        <asp:TextBox ID="lblResultado" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Label ID="LabelResultado" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr> 
                    <td>
                        suma java script
                    </td>
        
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Button ID="Sumar2" runat="server" Text="Sumar" OnClientClick="Sumar()"></asp:Button>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Label ID="Label1" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
               <asp:Label ID="LabelError" runat="server" ForeColor="Red"></asp:Label>
        </div>
        <div id="footer">
            curso 4to semestre
        </div>
    </form>
    <script type="text/javascript">
       /* function Sumar() {
            var num1 = parseFloat(document.getElementById('<%= TextBox1.ClientID %>').value);
       /*     var num2 = parseFloat(document.getElementById('<%= TextBox2.ClientID %>').value);
        /*    if (isNaN(num1) || isNaN(num2)) {
                document.getElementById('<%= LabelError.ClientID %>').innerText = "Por favor ingrese números válidos.";
        /*            return false; // Evita que el botón haga postback
                }
       /*         var resultado = num1 + num2;
                document.getElementById('<%= TextBox3.ClientID %>').value = resultado;
                            document.getElementById('<%= LabelError.ClientID %>').innerText = ""; // Limpia el mensaje de error
       /*     return false; // Evita que el botón haga postback
        }*/
        

                function Sumar() {
                    let num1 = parseFloat(document.getElementById('<%= TextBox1.ClientID %>').value);
                    let num2 = parseFloat(document.getElementById('<%= TextBox2.ClientID %>').value);

                if (isNaN(num1) || isNaN(num2)) {
                    document.getElementById('<%= LabelError.ClientID %>').innerText = "Por favor ingrese números válidos.";
                        return false;
                    }

                    let resultado = num1 + num2;

                    document.getElementById('<%= TextBox3.ClientID %>').value = resultado;
                    document.getElementById('<%= LabelError.ClientID %>').innerText = "";

                return false;

        }
    </script>
</body>
</html>
