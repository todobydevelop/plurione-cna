<%@page import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Seleccion de tipos de movimientos</title>
<link href="../general.css" rel="stylesheet" type="text/css">
<SCRIPT >

function mensaje(){
var entrar = confirm("¿Esta seguro que desea relizar esta operación?.No se puede deshacer movimientos")
if ( entrar ){
		document.form1.submit();
}else{
		return false;

}
}
</SCRIPT>
</head>
<%
ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
String dirWeb 			  = texto.getString("dirWeb");
String idParticipanteListaUno=request.getParameter("check1");
String idParticipanteListaDos=request.getParameter("check2");

if(idParticipanteListaUno.equals(idParticipanteListaDos)){
%>
<jsp:forward page="unificaParticipante.jsp">
    <jsp:param name="validacionID" value="true" />
</jsp:forward>
<%
}

String plan=(String) session.getAttribute("plan");
boolean actualizado=false;
ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
int idGrupo=objGrupo.getIdGrupo();
ArrayList objsParticipante=new ArrayList();
if(idParticipanteListaUno!=null){
objsParticipante.add( new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaObjParticipantePorId(idParticipanteListaUno,idGrupo, plan));
}
if(idParticipanteListaDos!=null){
objsParticipante.add( new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaObjParticipantePorId(idParticipanteListaDos,idGrupo, plan));
}
session.setAttribute("objsParticipante",objsParticipante);
String p1=((ObjParticipante)objsParticipante.get(0)).getNombre();
int h1=((ObjParticipante)objsParticipante.get(0)).getIdParticipante();
String p2=((ObjParticipante)objsParticipante.get(1)).getNombre();
int h2=((ObjParticipante)objsParticipante.get(1)).getIdParticipante();
String radio=request.getParameter("radioLista");
if(radio==null){radio="0";}
%>
<body>
<div align="center" >
<table width="100%">
<tr>
<td>
<IMG src="../imagenes/logos/plecaSuperior.gif" width="770" height="38" >
</td>
</tr>
<TR>
	<TD width="18%"><IMG src="<%=dirWeb+"logoPluri.gif"%>"  alt=""></TD>
		<TD class="Forma" width="25%">&nbsp;</TD>
		<TD width="13%">&nbsp;</TD>
</TR>
</table>

<table border="0" cellspacing="3" >
<tr>
	<td colspan="3" align="center" class="TituloAzul">Seleccione una opci&oacute;n para transladar los movimientos </td>
</tr>
<form  name="form1" method="post">
<tr>
	<td BGCOLOR="#EAF4FF" class="lista" colspan="3" align="left">
	  	<input name="radioLista" type="radio" value="1" <%if(radio.equals("0")||radio.equals("1")){%>checked="checked"<%}%>/>
	  		<%=p1%>
		      <font color="#FF0000">a</font>
	  		<%=p2%>
	</td>
</tr>
	<tr>
			<td BGCOLOR="#EAF4FF" class="lista"  align="left" colspan="3">
			  <input name="radioLista" type="radio" value="2" <%if(radio.equals("2")){%>checked="checked"<%}%> />
				<%=p2%>
					<font color="#FF0000">a</font>
				<%=p1%>
			</td>
	</tr>
	<tr>
		<td align="right">
				  <input type="hidden" name="check1" value="<%=h1%>">
				  <input type="hidden" name="check2" value="<%=h2%>">
	</form>
				  <input name="image"  type="image" onclick="javascript:mensaje()"  src="../imagenes/botonAplicar.gif" alt="aplicar"/>
	     </td>

		<td>
		<input  type="image" onClick="javascript:history.go(-1)"  src="../imagenes/botonRegresar.gif"  alt="regresar"/>
		</td>
	</tr>

</table>

<%
switch(Integer.parseInt(radio)){
case 1:
		int idParticipante1=((ObjParticipante)objsParticipante.get(0)).getIdParticipante();
		int idParticipante2=((ObjParticipante)objsParticipante.get(1)).getIdParticipante();
		ObjCuenta objCuenta=new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(idParticipante1,plan);
		ObjCuenta objCuenta2=new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(idParticipante2,plan);
		actualizado=new sis.ejb.AccesoEJB().inicializaEjbMovimientos().asignaMovimientosACuenta(objCuenta.getIdCuenta(),objCuenta2.getIdCuenta());
                new sis.ejb.AccesoEJB().inicializaEjbParticipantes().asignaMenorFechaUnificacion(idParticipante1,idParticipante2);
		if(actualizado){
			new sis.neg.NegUnificar().eliminarInformacionParticipante(objCuenta.getIdCuenta(), idParticipante1);
		out.print("<p class='lista'>Transacción Exitosa</p>");
		out.print("<p class='lista'>Cerrar Ventana <input  type='image' onClick='window.close()'  src='../imagenes/close.gif' /></p>");
		}else{
			out.print("<p class='lista'>Fállo la transacción</p>");
		}
break;
case 2:
		idParticipante1=((ObjParticipante)objsParticipante.get(0)).getIdParticipante();
		idParticipante2=((ObjParticipante)objsParticipante.get(1)).getIdParticipante();
		objCuenta=new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(idParticipante1,plan);
		objCuenta2=new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(idParticipante2,plan);
		actualizado=new sis.ejb.AccesoEJB().inicializaEjbMovimientos().asignaMovimientosACuenta(objCuenta2.getIdCuenta(),objCuenta.getIdCuenta());
                new sis.ejb.AccesoEJB().inicializaEjbParticipantes().asignaMenorFechaUnificacion(idParticipante2,idParticipante1);
		if(actualizado){
			new sis.neg.NegUnificar().eliminarInformacionParticipante(objCuenta2.getIdCuenta(), idParticipante2);
		out.print("<p class='lista'>Transacción Exitosa</p>");
		out.print("<p class='lista'>Cerrar Ventana <input  type='image' onClick='window.close()'  src='../imagenes/close.gif' /></p>");
		}else{
		out.print("<p class='lista'>Fállo la transacción</p>");
		}
break;
}

%>
</div>
</body>
</html>
