<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
  if (objGrupo != null) {
    Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupo(objGrupo.getIdGrupo(), plan);
    Vector empresasDelMismoCorporativo = new sis.ejb.AccesoEJB().inicializaEjbCorporativos().traerTodosLosGruposDelMismoCorporativoExceptoEste(objGrupo.getIdGrupo());
    if (empresasDelMismoCorporativo.size() > 0) {
%>
<BR>
<BR>
<CENTER>
	<FORM name="form1" method="post" action="../operacionCambios/cambiarParticipantesPideConfirmacion.jsp">
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">&nbsp;&nbsp;
				<B>CAMBIOS ENTRE EMPRESAS</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
						<TR>
							<TD BGCOLOR="#EAF4FF">
								<center>
								<select name="idGrupoNuevo">
								<%
								  for (int i = 0; i < empresasDelMismoCorporativo.size(); i++) {
								    ObjGrupo objGrupoAux = (ObjGrupo) empresasDelMismoCorporativo.elementAt(i);
								%>
									<option value="<%=objGrupoAux.getIdGrupo()%>"><%=objGrupoAux.getNombre()%>									</option>
								<%}								%>
								</select></center>
							</TD>
						</TR>
					</TABLE>
					<a href="#" onClick="submit()">
						<img src="../imagenes/botonCambiar.gif" border="0" alt=""/>
					</a>
				</CENTER>
				<CENTER>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
						<TR>
							<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Cambiar datos Participante</TD>
							<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Rfc</TD>
							<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Cambio en corporativo</TD>
						</TR>
					<%
					  for (int i = 0; i < participantes.size(); i++) {
					    ObjParticipante objParticipante = (ObjParticipante) (participantes.elementAt(i));
					%>
						<TR>
							<TD BGCOLOR="#EAF4FF">
								<A CLASS="lista" HREF="modificarDatosParticipante.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>"><%=objParticipante.getNombre()%>								</A>
							</TD>
							<TD BGCOLOR="#EAF4FF">
								<A CLASS="lista" HREF="modificarDatosParticipante.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>"><%=objParticipante.getRfc()%>								</A>
							</TD>
							<TD BGCOLOR="#EAF4FF" align="center">
								<input type="checkbox" name="lista" value="<%=objParticipante.getIdParticipante()%>">
							</TD>
						</TR>
					<%}					%>
					</TABLE>
					<a href="#" onClick="submit()">
						<img src="../imagenes/botonCambiar.gif" border="0" alt=""/>
					</a>
				</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
	</FORM>
</CENTER>
<%} else {%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CAMBIOS ENTRE EMPRESAS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Esta empresas no pertenece a un Corporativo</TD></TR>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%
  }
      }
%>
<%@include file="../operacion/base.jsp"%>
