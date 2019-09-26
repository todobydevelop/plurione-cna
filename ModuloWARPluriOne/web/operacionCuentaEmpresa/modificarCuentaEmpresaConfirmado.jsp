<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String cantidad = request.getParameter("cantidad");
String descripcion = request.getParameter("descripcion");
long fecha = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha"));

int tipoCuentaEmpresa = Integer.parseInt(request.getParameter("idTipoCuenta"));

String nombre ="";
if(tipoCuentaEmpresa == 1)nombre = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(),156);
else if(tipoCuentaEmpresa == 2)nombre = "Intereses por repartir al Final de Fondo";

boolean inserta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().insertarMovimientoCuentaEmpresa(objGrupo.getIdGrupo(),tipoCuentaEmpresa,Double.parseDouble(cantidad),descripcion,fecha);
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
