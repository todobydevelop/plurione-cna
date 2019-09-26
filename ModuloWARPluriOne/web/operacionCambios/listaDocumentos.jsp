<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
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
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Documento");
  Vector listaDocumentos = new Vector();
  for (int i = 0; i < listaObjPC.size(); i++) {
	  int idDocumento = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
	  ObjDocumentoParticipante objDocumento = new sis.ejb.AccesoEJB().inicializaEjbDocumentosParticipantes().traerDocumentoParticipante(idDocumento);
	  listaDocumentos.add(objDocumento);
  }
  String mensaje = request.getParameter("mensaje");
%>
<CENTER>
	<BR>
	<BR>
	<TABLE width="80%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>DOCUMENTOS</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
				<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<%if (listaDocumentos.size() > 0) {				%>
					<%if (mensaje != null) {					%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%>							</TD>
						</TR>
					<%}					%>
						<TR BGCOLOR="#0089CF" CLASS="Subseccion">
							<TH>DOCUMENTO</TH>
							<TH>ENTREGADO</TH>
							<TH>ELIMINAR</TH>
						</TR>
					<%
					  for (int i = 0; i < listaDocumentos.size(); i++) {
					    ObjDocumentoParticipante objDocumento = (ObjDocumentoParticipante) listaDocumentos.get(i);
					%>
						<TR>
							<TD BGCOLOR="#EAF4FF"><%= objDocumento.getDescripcion() %>							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<input id="entregado" name="entregado" type="checkbox" <%= objDocumento.getEntregado()==true?"checked=\"cheked\"":"" %> value="<%= objDocumento.getIdDocumento() %>" disabled="disabled">
							</TD>
							<TD BGCOLOR="#EAF4FF" class="lista" align="center">
								<A HREF="eliminarDocumentoParticipante.jsp?idDocumento=<%= objDocumento.getIdDocumento() %>&idParticipante=<%= idParticipante %>">
									Eliminar
								</A>
							</TD>
						</TR>
					<%}					%>
					<TR>
						<table>
							<TR>
								<TD height="40" align="right" colspan="2">
									<A HREF="agregarDocumento.jsp?idParticipante=<%= idParticipante %>">
										<img src="../imagenes/botonAgregar.gif" border="0"/>
									</A>
								</TD>
								<TD height="40" align="left" colspan="2">
									<A HREF="modificarDocumentosParticipante.jsp?idParticipante=<%= idParticipante %>">
										<img src="../imagenes/botonModificar.gif" border="0" alt=""/>
									</A>
								</TD>
								<TD height="40" align="left">
									<A HREF="modificarDatosParticipante.jsp?idParticipante=<%= idParticipante %>">
										<img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
									</A>
								</TD>
							</TR>
						</table>
					</tr>
				<%} else { //fin del if				%>
					Este participante no tiene documentos.
					<TR>
						<table>
							<TR>
								<TD>
									<A HREF="agregarDocumento.jsp?idParticipante=<%= idParticipante %>">
										<img src="../imagenes/botonAgregar.gif" border="0"/>
									</A>
								</TD>
								<TD height="40" align="left">
									<A HREF="modificarDatosParticipante.jsp?idParticipante=<%= idParticipante %>">
										<img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
									</A>
								</TD>
							</TR>
						</table>
					</tr>
				<%}				%>
					</TABLE>
				</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../operacion/base.jsp"%>
