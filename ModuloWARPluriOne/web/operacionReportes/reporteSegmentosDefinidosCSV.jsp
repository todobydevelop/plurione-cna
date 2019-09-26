<%-- 
    Archivo   : reporteSegmentosDefinidosCSV
    Creado el : 11/03/2013, 11:21:11 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");
Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());

if(grupo != null){

    if(((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuReportesFA.swf?tasa="+(String)parametros.get("8")+"&solicitante="+((ObjUsuario) session.getAttribute("ObjUsuario")).getNombre()+"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametros.get("2")))+"&verIndividuales="+(String) session.getAttribute("tipoUsuario"));}
    if(((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "menuReportesPP.swf");}
}
%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<form method="POST" action="reporteSegmentosDefinidosCSVConfirmar.jsp?paginado=<%=request.getParameter("paginado")%>&fechaUltimoMovimiento=<%=request.getParameter("fechaUltimoMovimiento")%>" enctype="multipart/form-data">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTES POR SEGMENTOS DEFINIDOS CSV</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<%
				String mensajeArchivo = request.getParameter("mensajeArchivo");
				if(mensajeArchivo!=null){%>
					<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensajeArchivo%></TD>
					</TR>
					<%}%>
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo CSV:</TD>
					<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED" colspan="3" align="center"><input type="image" src="../imagenes/botonRevisar.gif" VALUE="Revisar Archivo" name="revisar">
                                        <a href="reporteSegmentosDefinidos.jsp?paginado=<%=request.getParameter("paginado")%>&fechaUltimoMovimiento=<%=request.getParameter("fechaUltimoMovimiento")%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></TD>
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
