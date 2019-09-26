<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../participantes/validaSession.jsp"   %>
<%
	String plan = request.getParameter("plan");
	if(plan.equals("1"))request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "../participantes/menuCajadeAhorroParticipante.swf");
	else if(plan.equals("2"))request.setAttribute("swf", "../participantes/menuPlandePensionParticipante.swf");
%>
<%@include file="../participantes/menu.jsp"%>
<%
  int idParticipante = objParticipante.getIdParticipante();

  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
  String mensaje="";

  Vector listaSeguros = new sis.ejb.AccesoEJB().inicializaEjbSeguros().traerSeguros(idCuenta);
%>
<CENTER>
	<BR>
	<BR>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">&nbsp;&nbsp;
				<B>SEGUROS PARTICIPANTE</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
				<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<%if (listaSeguros.size() > 0) {				%>

					<%if (mensaje != null) {					%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%></TD>
						</TR>
					<%}					%>
						<TR BGCOLOR="#0089CF" CLASS="Subseccion">
							<TH>CLAVE DE PAGO</TH>
							<TH>FORMA DE PAGO</TH>
							<TH>MONTO</TH>
							<TH>NUMERO DE POLIZA</TH>
							<TH>ASEGURADORA</TH>
							<TH>MODIFICAR</TH>
							<TH>ELIMINAR</TH>
						</TR>
					<%
					  for (int i = 0; i < listaSeguros.size(); i++) {
					    ObjSeguro objSeguro = (ObjSeguro) listaSeguros.get(i);
					%>
						<TR>
							<TD BGCOLOR="#EAF4FF">
								<%= objSeguro.getMecanica() %>
							</TD>
							<TD BGCOLOR="#EAF4FF">
								<%= objSeguro.getFormaPago() %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<%= objSeguro.getMonto() %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<%= objSeguro.getNumeroPoliza() %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<%= objSeguro.getAseguradora() %>
							</TD>
							<TD BGCOLOR="#EAF4FF" class="lista" align="center">
								<A HREF = "modificarSegurosParticipante.jsp?numeroPoliza=<%= objSeguro.getNumeroPoliza() %>&idParticipante=<%= idParticipante %>">
									Modificar
								</A>
							</TD>
							<TD BGCOLOR="#EAF4FF" class="lista" align="center">
								<A HREF = "eliminarSeguro.jsp?numeroPoliza=<%= objSeguro.getNumeroPoliza() %>&idParticipante=<%= idParticipante %>">
									Eliminar
								</A>
							</TD>
						</TR>
						<%}			%>
						<TR>
							<TD height="40" align="right" colspan="7">

				<%} else { //fin del if		%>
					<TD align="center" class="texto"> ESTE PARTICIPANTE NO TIENE SEGUROS</TD>
					<TR>
						<TD align="center">
				<%}	%>
								<A HREF="agregarSeguro.jsp?idParticipante=<%= idParticipante %>">
									<img src="../imagenes/botonAgregar.gif" border="0"/>
								</A>
						</TD>
						</TR>
					</TABLE>
				</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>

<%@include file="../participantes/base.jsp"%>
