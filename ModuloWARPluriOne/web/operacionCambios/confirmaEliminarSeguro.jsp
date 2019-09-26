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
  String aseguradora = request.getParameter("aseguradora");
%>

<CENTER>
	<BR>
	<BR>
	<form name="eliminarSeguro" action="eliminarSeguro.jsp">
	<TABLE width="80%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>SEGUROS PARTICIPANTE</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
				<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<input type="hidden" name="idParticipante" value="<%=idParticipante%>">
				<input type="hidden" name="numeroPoliza" value="<%=numeroPoliza%>">
                                <input type="hidden" name="aseguradora" value="<%=aseguradora%>">
					<TR>
						<TD COLSPAN="2" CLASS="mensaje" align="center">¿Está seguro que desea eliminar el seguro con la poliza <b><%=numeroPoliza%></b>?</TD>
					</TR>
					<TR>
						<TD COLSPAN="2" CLASS="mensaje">&nbsp;</TD>
					</TR>
					<TR>
						<TD colspan="2" ALIGN="CENTER">
								<A HREF="javascript:document.eliminarSeguro.submit();">
									<img src="../imagenes/botonEliminar.gif" border="0" alt=""/>
								</A>
								&nbsp;&nbsp;&nbsp;&nbsp;
								<A HREF="listaSeguros.jsp?idParticipante=<%=idParticipante%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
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
