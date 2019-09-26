<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
if(((String)parametros.get("135")).equals("Si")){%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<BR>
			<CENTER>
			<%if(objGrupo == null){%>
			No se ha seleccionado empresa aun...
			<%}else{%>
			<table border="0" cellpadding="0" cellspacing="0" width="60%">
				<tr><td><a href="empresa.jsp">Empresa</a></td></tr>
				<tr><td><a href="empleado.jsp">Empleado</a></td></tr>
                <tr><td><a href="empleado.jsp">Voluntaria</a></td></tr>
                <tr><td><a href="empleado.jsp">Extraordinaria</a></td></tr>
			</table>
			<%}%>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
