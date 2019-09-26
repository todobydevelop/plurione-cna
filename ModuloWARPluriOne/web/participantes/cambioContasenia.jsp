<%@page import="sis.neg.HerramientasStrings"%>
<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.mbd.*,java.util.*,sis.dat.*" session="true" %>
<%
String usr                  = (String)request.getParameter("usr");
String idParticipante       = (String)request.getParameter("idParticipante");
%>
<html>
<head>
<title>Sistema</title>
<link rel="stylesheet" href="../general.css" />
<script type="text/JavaScript">
<!--
function envia(){

    var F1=document.frmLogin;

    document.frmLogin.pass.value="";
    document.frmLogin.passN.value="";

    if(F1.txtPass.value==''){
        alert("Favor de ingresar el Password");
        F1.txtPass.focus();
        return false;
    }else if(F1.txtPassN.value==''){
        alert("Favor de confirmar el Password");
        F1.txtPassN.focus();
        return false;
    }else if(F1.txtPassN.value!=F1.txtPass.value){
        alert("Verificar que la contraseña y su confirmación sean iguales.");
        F1.txtPassN.focus();
        return false;
    }else{
        document.frmLogin.pass.value                 = F1.txtPass.value;
        document.frmLogin.passN.value                = F1.txtPassN.value;
        document.frmLogin.action="cambioContraseniaAceptado.jsp";
        document.frmLogin.submit();
    }
}
//-->
</script>
<title>Sistema</title>
</head>
<body>
<FORM name="frmLogin" method="post" border="0">    
<table height="200px" align="center" bgcolor="#011332">
    <tr>    
        <td colspan="2"><img src="../imagenes/logoEntrada.png" alt=""/></td>
    </tr>
    <tr><td>&nbsp;</td></tr>
    <tr>    
        <td colspan="2"><div align="center" class="TituloEntrada">Cambio de Contraseña requerido</div></td>
    </tr>
  <p>&nbsp;</p>
  <p>&nbsp;</p>
  <tr><td>&nbsp;</td></tr>
  <tr><td>&nbsp;</td></tr>
  <input type="hidden" name="usr" value="<%=usr%>"/>
  <input type="hidden" name="idParticipante" value="<%=idParticipante%>"/>
    <tr><td>&nbsp;</td></tr>
    <tr>
        <td align="right" class="TituloAmarillo">Nuevo Password:</td>
        <td>
            <label>
                <div align="left">
                    &nbsp;&nbsp;&nbsp;<input name="txtPass" type="password" class="estilos_menu" size="20" maxlength="20"/>
                    <input type="hidden" name="pass"/>
                </div>
            </label>
        </td>
    </tr>
    <tr><td>&nbsp;</td></tr>
    <tr>
        <td align="right" class="TituloAmarillo">Confirmar:</td>
        <td>
            <div align="left">
                &nbsp;&nbsp;&nbsp;<input name="txtPassN" type="password" class="estilos_menu" size="20" maxlength="20"/>
                <input type="hidden" name="passN"/>
                </div></td>
    </tr>
    <tr><td>&nbsp;</td></tr>
    <tr>
        <td colspan="2">
            <div align="center">
                <a href="#" onClick='envia();'><img src="../imagenes/botonAceptar.png"/></a></div></td>
    </tr>
    <tr><td>&nbsp;</td></tr>
    <tr bgcolor="#0140A5">
        <td colspan="2" align="center">&nbsp;</td>
    </tr>
</table>
</FORM>    
</body>
</html>