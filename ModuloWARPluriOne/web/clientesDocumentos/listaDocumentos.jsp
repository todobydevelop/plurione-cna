<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
String plan = request.getParameter("plan");
if (plan.equals("1")) {request.setAttribute("swf", "../clientes/menuFondoDeAhorroCliente.swf");}
else if (plan.equals("3")||plan.equals("4")) {request.setAttribute("swf", "../clientes/menuCajaDeAhorroCliente.swf");}
else if (plan.equals("2")) {request.setAttribute("swf", "../clientes/menuReportesPP.swf");}
%>
<%@ include file="../clientes/menu.jsp"%>
<%
		ResourceBundle texto            = ResourceBundle.getBundle("sis.pro.rutas");
		String rutaDocumentosCliente 	= texto.getString("rutaDocumentosCliente");
	Vector documentos = new sis.ejb.AccesoEJB().inicializaEjbDocumentos().obtieneDocumentosCliente(objGrupo.getIdGrupo(),Integer.parseInt(plan));
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DOCUMENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<TABLE border="0" width="70%">
					<TR>
						<TD align="center" class="texto" colspan="2">Documentos en el Sitio:</TD>
					</TR>
					<%if(documentos.size()>0){
						for(int i=0;i<documentos.size();i++){
							ObjDocumento objDocumento = new ObjDocumento();
							objDocumento = (ObjDocumento)documentos.elementAt(i);
						%>
						<TR>
							<TD class="texto"><a href="<%=rutaDocumentosCliente + objDocumento.getNombreArchivo()%>" title="<%=objDocumento.getDescripcion()%>"><%=objDocumento.getNombreArchivo()%></a></TD>
							<TD align="center"><a href="eliminarDocumento.jsp?idDocumento=<%=objDocumento.getIdDocumento()+"&nombre="+objDocumento.getNombreArchivo()+"&plan="+plan%>"><img src="../imagenes/botonEliminar.gif" border="0" alt=""/></a></TD>
						</TR>
						<%}}%>
						<TR>
							<TD>&nbsp;</TD>
							<TD align="center"><a href="agregarDocumento.jsp?plan=<%=plan%>"><img src="../imagenes/botonAgregar.gif" border="0" alt="Agregar Documento"/></a></TD>
						</TR>
				</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
