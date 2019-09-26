<%@page contentType="text/html; charset=iso-8859-1" import="sis.obj.*,sis.neg.*,sis.dat.*,java.util.*,java.text.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String lista[] = request.getParameterValues("lista");

    Vector idPartcicipantes = new Vector();
    Vector partcicipantes = new Vector();
	if(lista!=null){

    for (int i=0; i<lista.length; i++){
		idPartcicipantes.addElement(lista[i]);
	}
	partcicipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesSeleccionadaPorId(idPartcicipantes,objGrupo.getIdGrupo());

    sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    Hashtable informacionParticipantes =  epr.traeInformacionParticipantePorGrupo(objGrupo.getIdGrupo());

	if(lista==null){
	%>
	<jsp:forward page="../operacionPrestamos/maximoAPrestarHerramienta.jsp"></jsp:forward>
	<%}else{%>
<script src="../resources/general.js" type="text/javascript"></script>
<script src="../resources/validaciones.js" type="text/javascript"></script>
<BR><BR>
<CENTER>
<form name="listaPrestamos" method="post" action="../operacionPrestamos/listaParticipantesMaximoAPrestarConfirmado.jsp">
<TABLE width="400" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS (Máximo a prestar)</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="400">
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
			</TR>
            <input type="hidden" name="numParticipantes" value="<%=partcicipantes.size()%>">
			<%	for (int i=0; i<partcicipantes.size(); i++){
            ObjParticipante objParticipante = (ObjParticipante)partcicipantes.elementAt(i);
            DatInformacionParticipante dip = new DatInformacionParticipante();
            dip = (DatInformacionParticipante)informacionParticipantes.get("" + objParticipante.getIdParticipante());
			%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
					<input type="hidden" name="idParticipante<%=i%>" value="<%=objParticipante.getIdParticipante()%>">
                    <input type="hidden" name="claveParticipante<%=i%>" value="<%=objParticipante.getClave()%>">
                   <%if(dip!=null){%>
                        <TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="monto<%=i%>" value="<%=dip.getMaximoAPrestar()%>" size="12" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
                    <%}else{%>
                        <TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="monto<%=i%>" value="0" size="12" onKeypress="LP_data()" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CANTIDAD_NUMERICA%>"></TD>
                    <%}%>

				</TR>
			<%}%>
            </TABLE>
			<input type="image" src="../imagenes/botonEnviar.gif" onclick="submit"/>
			<A HREF="../operacionPrestamos/maximoAPrestarHerramienta.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
			</CENTER>
			</BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%}}%>
<%@ include file="../operacion/base.jsp" %>