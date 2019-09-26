<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>

<html>
<head>
<script language="javascript" type="">
<!--
function pasaIdGrupo(){

	if(document.cambiaClave.idGrupo.value==''){
			alert("Error:\n IdGrupo Vacio para realizar el cambio de clave y RFC");
			document.cambiaClave.idGrupo.focus();
	}else{
		document.cambiaClave.action="claveRfcAction.jsp";
		document.cambiaClave.submit();
	}
}


function pasaIdGrupoInteres(){

	if(document.ajustaInteres.idGrupoInteres.value==''){
			alert("Error:\n IdGrupo Vacio para realizar el ajuste de Interes");
			document.cambiaClave.idGrupo.focus();
	}else{
		document.ajustaInteres.action="ajustaInteres.jsp";
		document.ajustaInteres.submit();
	}
}
function pasaIdGrupoActualizar(){

	if(document.actualizaLiquidados.idGrupoActualiza.value==''){
			alert("Error:\n IdGrupo Vacio para realizar la actualizacion de liquidados");
			document.actualizaLiquidados.idGrupoActualiza.focus();
	}else{
		document.actualizaLiquidados.action="actualizaLiquidadosAction.jsp";
		document.actualizaLiquidados.submit();
	}

}

-->
</script>
<title>
Herramienta para Cambiar los RFC a ClaveParticipante y ajuste de liquidaciones
</title>
</head>
<body bgcolor="#000000">
<h1>
<font size="10" color=RGB(255,255,255)> Recuerda que para Utilizar esta herramienta la empresa debe ser migrada</font>
</h1>


<h1>
<font size="8" color=RGB(0,255,0)>Intercambia ClaveParticipante-->> RFC</font>
</h1>
<form name="cambiaClave" method="POST" action="">
<table border="1">
<tr>
	<td><font size="5" color=RGB(255,255,255)>IdGrupo en PluriOne</font></td>
	<td><input name="idGrupo"/>	</td>
	<td><button onClick="pasaIdGrupo()">Intercambia Datos</button></td>
</tr>
</table>
</form>

<h1>
<font size="8" color=RGB(0,255,0)>Ajusta Interes de Liquidados</font>
</h1>

<form name="ajustaInteres" method="POST" action="">
<table border="1">
<tr>
	<td><font size="5" color=RGB(255,255,255)>IdGrupo en PluriOne</font></td>
	<td><input name="idGrupoInteres"/>	</td>
	<td><button onClick="pasaIdGrupoInteres()">Ajusta Interes</button></td>
</tr>
</table>
</form>

<h1>
<font size="8" color=RGB(0,255,0)>Actualiza Liquidados</font>
</h1>

<form name="actualizaLiquidados" method="POST" action="">
<table border="1">
<tr>
	<td><font size="5" color=RGB(255,255,255)>IdGrupo en PluriOne</font></td>
	<td><input name="idGrupoActualiza"/>	</td>
	<td><button onClick="pasaIdGrupoActualizar()">Actualiza</button></td>
</tr>
</table>
</form>

</body>
</html>
