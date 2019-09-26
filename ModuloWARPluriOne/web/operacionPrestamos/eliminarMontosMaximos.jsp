<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String eliminarInformacion = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().eliminarMontosMaximos(objGrupo.getIdGrupo());

%>
<BR><BR>
<CENTER>
<form name="eliminarMontosMaximos" action="../operacion/menuOperacion.jsp" method="POST">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DESHACER MOVIMIENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<%if(eliminarInformacion.equals("")){%>
				<TR>
					<TD bgcolor="#FFFFFF" class="campo" align="center">La información fué eliminada satisfactoriamente.</TD>
				</TR>
			<%}else{%>
				<TR>
					<TD bgcolor="#FFFFFF" class="campo" align="center">Hubo un error al eliminar la información.</TD>
				</TR>
			<%}%>
				<TR>
					<TD colspan="3">&nbsp;</TD>
				</TR>
				<TR>
					<TD colspan="3" align="center"><input type="image" src="../imagenes/botonRegresar.gif" value="Deshacer Movimientos" name=""></TD>
				</TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%@ include file="../operacion/base.jsp" %>