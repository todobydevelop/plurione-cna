<%--
    Archivo   : reporteSegmentosDefinidos
    Creado el : 11/03/2013, 11:15:59 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
//ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");

String idGrupo = request.getParameter("idGrupo");
ObjGrupo grupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(idGrupo));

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
<%@ include file="../clientes/menu.jsp"%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTES POR SEGMENTOS DEFINIDOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<%if(objGrupo != null){%>
					<TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="listaReporteSegmentosDefinidos.jsp?idGrupo=<%=idGrupo%>&plan=<%=planB%>&paginado=<%=request.getParameter("paginado")%>&fechaUltimoMovimiento=<%=request.getParameter("fechaUltimoMovimiento")%>">Herramienta de selección</A></TD></TR>
					<TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="reporteSegmentosDefinidosCSV.jsp?idGrupo=<%=idGrupo%>&plan=<%=planB%>&paginado=<%=request.getParameter("paginado")%>&fechaUltimoMovimiento=<%=request.getParameter("fechaUltimoMovimiento")%>">Archivo CSV</A></TD></TR>
				<%}else{%>
					<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No ha escogido un cliente</TD></TR>
				<%}%>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
