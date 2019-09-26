<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
long fechaABorrar = Long.parseLong(request.getParameter("fechaABorrar"));
%>
<BR><BR>
<CENTER>
<form name="deshacerMovimientosConfirmado" action="eliminarMovimientosR.jsp" method="POST">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DESHACER MOVIMIENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD bgcolor="#FFFFFF" class="campo" align="center">¿Est&aacute; seguro que desea eliminar los movimientos a partir de esta fecha?:</TD>
				</TR>
				<TR>
					<TD bgcolor="#FFFFFF" class="campo" align="center"><%=HerramientasFecha.convierteLongACadenaMedia(fechaABorrar)%></TD>
				</TR>
				<input type="hidden" name="fechaABorrar" value="<%=fechaABorrar%>">
				<TR>
					<TD colspan="3">&nbsp;</TD>
				</TR>
				<TR>
					<TD ALIGN="CENTER" colspan="2">
						<A HREF="javascript:document.deshacerMovimientosConfirmado.submit();"><img src="../imagenes/botonAplicar.gif" border="0" alt =""/></A>&nbsp;&nbsp;
						<A HREF="deshacerMovimientos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
					</TD>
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
