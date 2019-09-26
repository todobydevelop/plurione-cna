<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
		Vector participantesARecuperar = (Vector)session.getAttribute("participantesARecuperar");
                int tamParticipantes = participantesARecuperar.size();
                
                new sis.ejb.AccesoEJB().inicializaEjbParticipantes().recuperarParticipantesEliminados(participantesARecuperar, objGrupo.getIdGrupo());

		session.removeAttribute("participantesARecuperar");
%>
<BR><BR>
<CENTER>
<TABLE width="60%" bgcolor="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RECUPERACION DE PARTICIPANTES ELIMINADOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#DDDDDD">Se Recuperaron <%=tamParticipantes%> Participante(s).</TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp"%>
