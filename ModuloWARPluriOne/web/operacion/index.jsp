<%@page language="java" import="sis.neg.*"%>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1" />
<title>Bienvenidos a Sistema de Individualizaci&oacute;n</title>


<script type="text/JavaScript">
<!--


function envia()
{
	var F1=document.frmLogin;
	
	document.frmLogin.usr.value="";
	document.frmLogin.psw.value="";
	
	if(F1.txtPas.value=='')
	{
		alert("Favor de capturar la Clave");
		F1.txtPas.focus();
		return false;
	}
	else if(F1.txtUsr.value=='')
	{
		alert("Favor de capturar el Usuario");
		F1.txtUsr.focus();
		return false;
	}
	else
	{	
                document.frmLogin.usr.value=F1.txtUsr.value;
                document.frmLogin.psw.value=F1.txtPas.value;
		document.frmLogin.action="accesar.jsp";
		document.frmLogin.submit();
	}
	F1.txtPas.value='';
}
//-->
</script>
<link href="../general.css" rel="stylesheet" type="text/css" />
<style type="text/css">
<!--
body {
	margin-left: 0px;
	margin-top: 0px;
}
-->
</style></head>

<body>
<table border="0" height="100%" align="center" cellpadding="0" cellspacing="2" bgcolor="#FFFFFF"><tr align="center" valign="middle"><td>
<table border="0" align="center" cellpadding="0" cellspacing="2" bgcolor="#F2F2F2" class="estilos_menu">
  <tr>    
      <td><div align="center"><img src="../imagenes/logoPluri.gif" alt=""/></div></td>
    </tr>
  <tr>    
      <td class="Titulos"><div align="center" class="TituloAzul">Sistema de Individualizaci&oacute;n</div></td>
            </tr>
  </table>
  <p>&nbsp;</p>
  <p>&nbsp;</p>
      <form name="frmLogin" method="post" border="0">
 <table border="0" align="center" cellpadding="0" cellspacing="2" bgcolor="#F2F2F2" class="estilos_menu">
    
    <tr>
      <td colspan="2" align="center"><label><p>&nbsp;</p></label></td>
    </tr>

    <tr>
      <td align="right" class="TitulosGris">Usuario</td>
        <td><label>
                <div align="left">
                  <input name="txtUsr" type="text" class="estilos_menu" size="12" maxlength="<%=NegConstantes.LongitudesCampos.USUARIO%>"/>
                  <input type="hidden" name="usr"/>
                </div>
              </label></td>
    </tr>
    <tr>

      <td align="right" class="TitulosGris">Clave</td>
            <td><div align="left">
                <input name="txtPas" type="password" class="estilos_menu" size="12" maxlength="<%=NegConstantes.LongitudesCampos.CONTRASENIA%>"/>
                <input type="hidden" name="psw"/>
                <img src="../imagenes/botonEntrar.gif" onClick='envia();' /></div></td>
    </tr><tr>
      <td colspan="2" align="center"><label><p>&nbsp;</p></label></td>
            </tr>
  </table>
  </form>

</td></tr></table>
</body>
</html>
