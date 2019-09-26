<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
double monto = Double.parseDouble((String)request.getParameter("monto"));
long fecha = Long.parseLong((String)request.getParameter("fecha"));
new sis.ejb.AccesoEJB().inicializaEjbMovimientos().repartePremioAlAhorro(fecha,objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),monto);
boolean inserta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().insertarMovimientoCuentaEmpresa(objGrupo.getIdGrupo(),5,-monto,"Reparto de Premio al Ahorro",fecha);
new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, (String) session.getAttribute("plan"), objUsuario, session);

%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CONFIRMACION REPARTIR PREMIO AL AHORRO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<P class="texto">El premio al Ahorro se ha repartido correctamente</P>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
