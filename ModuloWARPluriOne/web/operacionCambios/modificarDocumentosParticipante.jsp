<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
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
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>DOCUMENTOS DEL PARTICIPANTE</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<FORM METHOD=POST ACTION="modificarDocumentosParticipanteConfirmado.jsp?idParticipante=<%=idParticipante%>" name="modificar">
				<CENTER>
				<%if (listaDocumentos.size() > 0) {				%>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
					<%if (mensaje != null) {					%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%>							</TD>
						</TR>
					<%}					%>
						<TR BGCOLOR="#0089CF" CLASS="Subseccion">
							<TH>DOCUMENTO</TH>
							<TH>ENTREGADO</TH>
						</TR>
					<%
					  for (int i = 0; i < listaDocumentos.size(); i++) {
					    ObjDocumentoParticipante objDocumento = (ObjDocumentoParticipante) listaDocumentos.get(i);
					%>
						<input type="hidden" name="idDocumento" value="<%= objDocumento.getIdDocumento() %>"/>
						<TR>
							<TD BGCOLOR="#EAF4FF">
								<input name="documento" type="text" size="58" value="<%= objDocumento.getDescripcion() %>">
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<input id="entregado" name="entregado" type="checkbox" <%= objDocumento.getEntregado()==true?"checked=\"cheked\"":"" %> value="<%= objDocumento.getIdDocumento() %>">
							</TD>
						</TR>
					<%}%>
					<tr>
					<table>
						<TR>
							<TD height="40" align="center">
								<A HREF="javascript:document.modificar.submit();">
									<img src="../imagenes/botonModificar.gif" border="0" alt=""/>
								</A>
							</TD>
							<TD height="40" align="center">
								<A HREF="listaDocumentos.jsp?idParticipante=<%= idParticipante %>">
									<img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
								</A>
							</TD>
						</TR>
					</table>
					</tr>
					</TABLE>
				<%} else { //fin del if				%>
					ESTE PARTICIPANTE NO TIENE DOCUMENTOS
				<%}				%>
				</CENTER>
				</FORM>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../operacion/base.jsp"%>
