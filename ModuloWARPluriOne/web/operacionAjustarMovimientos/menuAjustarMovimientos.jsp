<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	Vector participantes = new Vector();

	String orden = "idParticipante ASC";

	if((request.getParameter("orden") != null))
	{
		orden = request.getParameter("orden");
		if(request.getParameter("orden").equals(""))orden = "nombreParticipante ASC";
	}

	participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesConPrestamoConOrden(2,objGrupo.getIdGrupo(),plan, orden);
    long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
%>
<script src="../popcalendar.js"></script>
<BR><BR>
<CENTER>
<FORM name="ajustarMovimientos" method="post" action="../operacionAjustarMovimientos/listaParticipantesSeleccionados.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AJUSTAR INTERES DE PRÉSTAMO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
            <TR>
              <TD CLASS="campo" >Fecha Ajuste:</TD>
              <TD>
                <INPUT size="8" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fechaAjuste">
                  <SCRIPT> <!--
                  if (!document.layers) {
                    document.write("	<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, ajustarMovimientos.fechaAjuste,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                  }//-->
                  </SCRIPT>
              </TD>
            </TR>
			<TR>
				<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="menuAjustarMovimientos.jsp?orden=<%=orden.equals("idParticipante ASC")?"idParticipante DESC":"idParticipante ASC" %>">Id<img border="0" src="../imagenes/flecha<%= orden.equals("idParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
				<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="menuAjustarMovimientos.jsp?orden=<%=orden.equals("claveParticipante ASC")?"claveParticipante DESC":"claveParticipante ASC" %>">Clave<img border="0" src="../imagenes/flecha<%= orden.equals("claveParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
					<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="menuAjustarMovimientos.jsp?orden=<%=orden.equals("nombreParticipante ASC")?"nombreParticipante DESC":"nombreParticipante ASC" %>">NombreParticipante<img border="0" src="../imagenes/flecha<%= orden.equals("nombreParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Realizar Ajuste</TD>
			</TR>
			<%	for (int i=0; i<participantes.size(); i++){
                                    ObjParticipanteConPrestamo op = (ObjParticipanteConPrestamo)participantes.get(i);
				    ObjParticipante objParticipante = new ObjParticipante();
					objParticipante = (ObjParticipante)(op.getObjParticipante());
			%>

				<TR>
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objParticipante.getIdParticipante()%></A></TD>
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objParticipante.getClave()%></A></TD>
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objParticipante.getNombre()%></A></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="lista" value="<%=objParticipante.getIdParticipante()%>"></TD>
				</TR>
			<%}%>
			</TABLE>
			<INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">&nbsp;&nbsp;&nbsp;<A HREF="listaParticipantesSeleccionados.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
