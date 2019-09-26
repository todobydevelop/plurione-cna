<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String cantidad = request.getParameter("cantidad");
int tipo = Integer.parseInt(request.getParameter("tipo"));
Date fechaAportacion = HerramientasFecha.convierteCadenaADate(request.getParameter("fechaMov"));
boolean inserta = true;

String nombre ="";
if(tipo == 1026){
	nombre = "EJERCICIOS ANTERIORES";
}else{
	nombre = "GOB. FED. 0.25 SN1";
}

int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaIdCuentaPorClave("999999999",objGrupo.getIdGrupo(),"1");

//boolean inserta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().insertarMovimientoCuentaEmpresa(objGrupo.getIdGrupo(),tipoCuentaEmpresa,Double.parseDouble(cantidad),descripcion);
try{
new sis.ejb.AccesoEJB().inicializaEjbMovimientos().insertaMovimiento(fechaAportacion.getTime(),idCuenta,tipo,Double.parseDouble(cantidad),0);
}catch(Exception e){
	inserta = false;
}

new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, (String) session.getAttribute("plan"), objUsuario, session);

if(inserta){
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CUENTA EMPRESA <%=nombre%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">La Cuenta se actualizo correctamente</TD></TR>
				<TR><TD align="center"><a href="../operacionCuentaEmpresa/listaCuentasEmpresa.jsp">Regresar</a></TD></TR>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}else{%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CUENTA EMPRESA</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Error de actualizacion, favor de verificar.</TD></TR>
				<TR><TD align="center"><a href="../operacionCuentaEmpresa/consultaCuentaEmpresa.jsp">Regresar</a></TD></TR>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
