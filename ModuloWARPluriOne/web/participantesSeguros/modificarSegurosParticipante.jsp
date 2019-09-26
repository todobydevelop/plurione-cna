<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../participantes/validaSession.jsp"   %>
<%
  if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
    request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
  }
  if (((String) session.getAttribute("plan")).equals("2")) {
    request.setAttribute("swf", "../participantes/menuPlandePensionParticipante.swf");
  }
%>
<%@include file="../participantes/menu.jsp"%>
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  String plan = (String) session.getAttribute("plan");
  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
  int numeroPoliza = Integer.parseInt(request.getParameter("numeroPoliza"));

  String mensaje = request.getParameter("mensaje") == null? "":request.getParameter("mensaje");

  ObjSeguro objSeguro = new sis.ejb.AccesoEJB().inicializaEjbSeguros().traerSeguro(numeroPoliza);
%>
<CENTER>
	<BR>
	<BR>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>SEGUROS PARTICIPANTE</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<FORM METHOD=POST ACTION="modificarSegurosParticipanteConfirmado.jsp?idParticipante=<%=idParticipante%>" name="modificar">
				<CENTER>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
					<%if (mensaje != null) {					%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%>							</TD>
						</TR>
					<%}					%>
						<TR BGCOLOR="#0089CF" CLASS="Subseccion">
							<TH>CLAVE DE PAGO</TH>
							<TH>FORMA DE PAGO</TH>
							<TH>MONTO</TH>
							<TH>NUMERO DE POLIZA</TH>
							<TH>ASEGURADORA</TH>
						</TR>
						<TR>
							<TD BGCOLOR="#EAF4FF">
								<input type="text" name="mecanica" size="20" value="<%= objSeguro.getMecanica() %>"/>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<input type="text" name="formaPago" size="10" value="<%= objSeguro.getFormaPago() %>"/>
							</TD>
							<TD BGCOLOR="#EAF4FF">
								<input type="text" name="monto" size="10" value="<%= objSeguro.getMonto() %>"/>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<input type="text" name="numeroPoliza" size="10" value="<%= objSeguro.getNumeroPoliza() %>" readonly="readonly"/>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<input type="text" name="aseguradora" size="20" value="<%= objSeguro.getAseguradora() %>"/>
							</TD>
						</TR>
						<TR>
							<TD height="40" align="right" colspan="5">
								<A HREF="javascript:document.modificar.submit();">
									<img src="../imagenes/botonModificar.gif" border="0" alt=""/>
								</A>
							</TD>
						</TR>
					</TABLE>
				</CENTER>
				</FORM>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../participantes/base.jsp"%>
