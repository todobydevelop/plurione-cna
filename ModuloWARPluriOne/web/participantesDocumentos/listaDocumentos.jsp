<%@page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%@ include file="../participantes/validaSession.jsp"   %>
<%
	String plan = request.getParameter("plan");
	if(plan.equals("1"))request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "../participantes/menuCajadeAhorroParticipante.swf");
%>
<%@ include file="../participantes/menu.jsp"%>
<%
Vector documentos = new sis.ejb.AccesoEJB().inicializaEjbDocumentos().obtieneDocumentosCliente(objParticipante.getIdGrupo(),Integer.parseInt(plan));
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DOCUMENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<TABLE border="0" width="80%">
					<%if(documentos.size()>0){%>
					<TR>
						<TD align="center" class="texto" >Documentos:</TD>
					</TR>
					<%}else{%>
					<TR>
						<TD align="center" class="texto" >No hay documentos anexos </TD>
					</TR>
					<%}if(documentos.size()>0){
						for(int i=0;i<documentos.size();i++){
							ObjDocumento objDocumento = new ObjDocumento();
							objDocumento = (ObjDocumento)documentos.elementAt(i);
						%>
						<TR>
							<TD class="texto" title="<%=objDocumento.getDescripcion()%>"><%=objDocumento.getNombreArchivo()%></TD>
							<TD><a href="../documentosCliente/<%=objDocumento.getNombreArchivo()%>">DESCARGAR</a></TD>
						</TR>
						<%}}%>
				</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../participantes/base.jsp" %>
