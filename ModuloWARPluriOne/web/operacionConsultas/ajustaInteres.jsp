<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<%
	String idGrupo = request.getParameter("idGrupoInteres");
	new sis.ejb.AccesoEJB().inicializaEjbGrupos().sinInteresLiquidado(idGrupo);
%>
<html>
<head>
<title>
Cambio Realizado con Exito
</title>
</head>
<body bgcolor="#000000">
<h1>
<font size="10" color=RGB(255,255,255)> FELICIDADES CALCULO DE INTERES REALIZADO CON EXITO</font>
</h1>

<form name="cambiaClaves" method="POST" action="claveRfc.jsp">
<table border="1">
<tr>
	<td><button type="submit" >Regresar a la Herramienta</button></td>
</tr>
</table>
</form>

</body>
</html>
