<%--
    Archivo   : reporteSegmentosDefinidosCSV
    Creado el : 11/03/2013, 11:21:11 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%

String idGrupo = request.getParameter("idGrupo");
ObjGrupo grupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(idGrupo));
//ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");
Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());
String parametrosFlash=(String)session.getAttribute("parametrosMenu");

String planB = "";

if(grupo != null){

        planB = request.getParameter("plan");
	if(planB.equals("1"))
		request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf"+parametrosFlash);
	if(planB.equals("2"))
		request.setAttribute("swf", "../clientes/menuPlandePensionesCliente.swf"+parametrosFlash);
	if(planB.equals("3"))
		request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf"+parametrosFlash);
}
%>
<%@ include file="../clientes/menu.jsp" %>
<BR><BR>
<CENTER>
<form method="POST" action="reporteSegmentosDefinidosCSVConfirmar.jsp?idGrupo=<%=grupo.getIdGrupo()%>&plan=<%=planB%>&paginado=<%=request.getParameter("paginado")%>&fechaUltimoMovimiento=<%=request.getParameter("fechaUltimoMovimiento")%>" enctype="multipart/form-data">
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
                                        <a href="reporteSegmentosDefinidos.jsp?paginado=<%=request.getParameter("paginado")%>&fechaUltimoMovimiento=<%=request.getParameter("fechaUltimoMovimiento")%>&idGrupo=<%=grupo.getIdGrupo()%>&plan=<%=planB%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></TD>
				</TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
