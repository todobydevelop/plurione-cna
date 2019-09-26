<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>

<%
if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
	request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
}
if (((String) session.getAttribute("plan")).equals("2")) {
	request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
}
%>
<%@include file="../operacion/menu.jsp"%>
<%
  String numeroPoliza = request.getParameter("numeroPoliza");
  String idParticipante = request.getParameter("idParticipante");
  String nombre = request.getParameter("nombre");
%>

<CENTER>
	<BR>
	<BR>
	<form name="confirmaEliminarBeneficiarioAportaciones" action="eliminarBeneficiarioAportaciones.jsp">
	<TABLE width="80%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>Beneficiario de Aportaciones</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
				<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<input type="hidden" name="idParticipante" value="<%=idParticipante%>">
				<input type="hidden" name="nombre" value="<%=nombre%>">
					<TR>
						<TD COLSPAN="2" CLASS="mensaje" align="center">¿Está seguro que desea eliminar al beneficiario: <b><%=nombre%></b>?</TD>
					</TR>
					<TR>
						<TD COLSPAN="2" CLASS="mensaje">&nbsp;</TD>
					</TR>
					<TR>
						<TD colspan="2" ALIGN="CENTER">
								<A HREF="javascript:document.confirmaEliminarBeneficiarioAportaciones.submit();">
									<img src="../imagenes/botonEliminar.gif" border="0" alt=""/>
								</A>
								&nbsp;&nbsp;&nbsp;&nbsp;
								<A HREF="listaBeneficiariosAportaciones.jsp?idParticipante=<%=idParticipante%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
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
<%@include file="../operacion/base.jsp"%>
