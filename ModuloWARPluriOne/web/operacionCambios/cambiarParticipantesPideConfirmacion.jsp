<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
  if (objGrupo != null) {
    String idGrupoNuevo = request.getParameter("idGrupoNuevo");
    String lista[] = request.getParameterValues("lista");
    Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantes(lista);
    ObjGrupo objGrupoAux = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(idGrupoNuevo));
%>
<BR>
<BR>
<CENTER>
	<FORM name="form1" method="post" action="../operacionCambios/cambiarParticipantesConfirmado.jsp">
	<input type="hidden" name="idGrupoNuevo" value="<%=idGrupoNuevo%>"/>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>CAMBIOS</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
						<TR>
							<TD BGCOLOR="#EAF4FF" CLASS="instruccion">
								<CENTER>									Estos participantes serán tranferidos a la empresa:
<%=objGrupoAux.getNombre()%>									.
									<BR>
									Esta seguro?
								</CENTER>
							</TD>
						</TR>
					</TABLE>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
						<TR>
							<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Cambiar datos Participante</TD>
							<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Rfc</TD>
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
								<input type="hidden" name="lista" value="<%=objParticipante.getIdParticipante()%>"/>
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
<%}%>
<%@include file="../operacion/base.jsp"%>
