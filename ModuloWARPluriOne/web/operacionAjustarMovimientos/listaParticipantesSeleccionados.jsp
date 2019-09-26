<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String lista[] = request.getParameterValues("lista");

	if(lista!=null){

		Vector idPartcicipantes = new Vector();
		Vector partcicipantes = new Vector();

		for (int i=0; i<lista.length; i++){
			idPartcicipantes.addElement(lista[i]);
		}
		partcicipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesPorIdConInfMov(idPartcicipantes,objGrupo.getIdGrupo(),1008);

        String fechaAjuste = request.getParameter("fechaAjuste");

%>

<BR><BR>
<CENTER>
<form name="listaParticipantesSeleccionados" method="post" action="../operacionAjustarMovimientos/listaParticipantesSeleccionadosConfirmado.jsp">
<TABLE width="90%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Ajustes de Intereses de Préstamos</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
			<TR>
				<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="8">Participantes Seleccionados</TD>
			</TR>
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Interes de Préstamo Actual</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Interes de Préstamo Final</TD>
				<input type="hidden" name="numeroParticipantes" value="<%=partcicipantes.size()%>">
                <input type="hidden" name="fechaAjuste" value="<%=fechaAjuste%>">
			</TR>
			<%	for (int i=0; i<partcicipantes.size(); i++){
					ObjListaParticipantesInfMov objListPartInfMov = (ObjListaParticipantesInfMov)partcicipantes.elementAt(i);
					ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)objListPartInfMov.getOsmfa();
			%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objListPartInfMov.getNombre()%></TD>
					<input type="hidden" name="idCuenta<%=i%>" value="<%=osmfa.getIdCuenta()%>">
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></TD>
					<input type="hidden" name="montoIntPresActual<%=i%>" value="<%=osmfa.intPrestamo%>">
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><input type="text" name="montoIntPresNuevo<%=i%>"></TD>
				</TR>
				<%}%>
			</TABLE>
			<INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">&nbsp;&nbsp;&nbsp;<A HREF="listaParticipantesSeleccionados.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>


<%}else{%>
<jsp:forward page="../operacionAjustarMovimientos/menuAjustarMovimientos.jsp"></jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
