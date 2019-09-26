<%--
    Archivo   : listaReporteSegmentosDefinidos
    Creado el : 11/03/2013, 12:31:43 PM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%

String idGrupo = request.getParameter("idGrupo");

ObjGrupo grupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(idGrupo));

Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());
String planB = "";

if(grupo != null){
String parametrosFlash=(String)session.getAttribute("parametrosMenu");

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
<%
	String orden = "idParticipante ASC";
	Vector participantes = new Vector();
	if((request.getParameter("orden") != null))
	{
		orden = request.getParameter("orden");
		if(request.getParameter("orden").equals(""))orden = "nombreParticipante ASC";
	}
	participantes =  new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupoConOrden(objGrupo.getIdGrupo(),plan,orden,(String)session.getAttribute("PatronClasificacion"));

%>
<script>
function ChequearTodos(chkbox)
{
    for (var i=0;i < document.forms["form1"].elements.length;i++)
    {
        var elemento = document.forms[0].elements[i];
        if (elemento.type == "checkbox")
        {
            elemento.checked = chkbox.checked
        }
    }
}
</script>
<BR><BR>
<CENTER>
<FORM name="form1" method="post" action="reporteSegmentosDefinidosMenu.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTES SEGMENTOS DEFINIDOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
				<CENTER>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
						<TR>
                                                        <TD align="left" colspan="1"><input type="checkbox" name="checkbox11" value="checkbox" onClick="ChequearTodos(this);"></TD>
                                                        <TD align="left" colspan="3" class="texto">Seleccionar todos</TD>
                                                </TR>
						<TR>
							<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="listaReporteSegmentosDefinidos.jsp?orden=<%=orden.equals("idParticipante ASC")?"idParticipante DESC":"idParticipante ASC" %>&paginado=<%=request.getParameter("paginado")%>&fechaUltimoMovimiento=<%=request.getParameter("fechaUltimoMovimiento")%>">Id<img border="0" src="../imagenes/flecha<%= orden.equals("idParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
                                                        <TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="listaReporteSegmentosDefinidos.jsp?orden=<%=orden.equals("claveParticipante ASC")?"claveParticipante DESC":"claveParticipante ASC" %>&paginado=<%=request.getParameter("paginado")%>&fechaUltimoMovimiento=<%=request.getParameter("fechaUltimoMovimiento")%>">Clave<img border="0" src="../imagenes/flecha<%= orden.equals("claveParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
							<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="listaReporteSegmentosDefinidos.jsp?orden=<%=orden.equals("nombreParticipante ASC")?"nombreParticipante DESC":"nombreParticipante ASC" %>&paginado=<%=request.getParameter("paginado")%>&fechaUltimoMovimiento=<%=request.getParameter("fechaUltimoMovimiento")%>">NombreParticipante<img border="0" src="../imagenes/flecha<%= orden.equals("nombreParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
							<TD BGCOLOR="#1369A2" CLASS="Subseccion2" align="center">Adjuntar en Reporte</TD>
						</TR>
						<%	for (int i=0; i<participantes.size(); i++){
							ObjListaParticipantes objListaParticipantes = new ObjListaParticipantes();
							objListaParticipantes = (ObjListaParticipantes)(participantes.elementAt(i));
							%>

							<TR>
								<TD BGCOLOR="#C9E0ED" ><A CLASS="lista"><%=objListaParticipantes.getIdParticipante()%></A></TD>
								<TD BGCOLOR="#C9E0ED" ><A CLASS="lista"><%=objListaParticipantes.getClaveParticipante()%></A></TD>
								<TD BGCOLOR="#C9E0ED" ><A CLASS="lista"><%=objListaParticipantes.getNombre()%></A></TD>
								<TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="lista" value="<%=objListaParticipantes.getIdParticipante()%>"></TD>
							</TR>
							<%}%>
					</TABLE>
                                        <input type="hidden" name="plan" value="<%=planB%>">
                                        <input type="hidden" name="idGrupo" value="<%=idGrupo%>">
                                        <input type="hidden" name="paginado" value="<%=request.getParameter("paginado")%>">
                                        <input type="hidden" name="fechaUltimoMovimiento" value="<%=request.getParameter("fechaUltimoMovimiento")%>">
					<INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">
					&nbsp;
					&nbsp;
					&nbsp;
					<A HREF="reporteSegmentosDefinidos.jsp?idGrupo=<%=idGrupo%>&plan=<%=planB%>&paginado=<%=request.getParameter("paginado")%>&fechaUltimoMovimiento=<%=request.getParameter("fechaUltimoMovimiento")%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
				<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>
<%@ include file="../clientes/base.jsp" %>