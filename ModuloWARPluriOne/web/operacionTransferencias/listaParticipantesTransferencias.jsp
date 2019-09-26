<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String orden = "idParticipante ASC";
	if((request.getParameter("orden") != null)) {
		orden = request.getParameter("orden");
		if(request.getParameter("orden").equals(""))orden = "nombreParticipante ASC";
	}
	Vector participantes = new Vector();
	participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupoConOrden(objGrupo.getIdGrupo(),plan,orden,null);
%>
<BR><BR>
<CENTER>
<FORM name="form1" method="post" action="../operacionTransferencias/procesamientoTransferencias.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>LIQUIDACIONES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<TR>
				<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="listaParticipantesTransferencias.jsp?orden=<%=orden.equals("idParticipante ASC")?"idParticipante DESC":"idParticipante ASC" %>">Id<img border="0" src="../imagenes/flecha<%= orden.equals("idParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
				<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="listaParticipantesTransferencias.jsp?orden=<%=orden.equals("nombreParticipante ASC")?"nombreParticipante DESC":"nombreParticipante ASC" %>">NombreParticipante<img border="0" src="../imagenes/flecha<%= orden.equals("nombreParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Selección Participante</TD>
			</TR>
			<%	for (int i=0; i<participantes.size(); i++){
				ObjListaParticipantes objListaParticipantes = new ObjListaParticipantes();
				objListaParticipantes = (ObjListaParticipantes)(participantes.elementAt(i));
			%>
				<TR>
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objListaParticipantes.getIdParticipante()%></A></TD>
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objListaParticipantes.getNombre()%></A></TD>
					<TD BGCOLOR="#C9E0ED" align="center">
						<input type="radio" name="lista" value="<%=objListaParticipantes.getIdParticipante()%>">
					</TD>
				</TR>
			<%}%>
			</TABLE>
			<a href="#" onClick="submit()"><img src="../imagenes/botonAplicar.gif" border="0" alt=""/></a>
					&nbsp;
					&nbsp;
					&nbsp;
					<A HREF="menuLiquidaciones.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
