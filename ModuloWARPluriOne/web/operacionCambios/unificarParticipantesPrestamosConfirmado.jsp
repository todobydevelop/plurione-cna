<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String infoIdParticipante[] = request.getParameterValues("idParicipante");
String infoLogin[] = request.getParameterValues("login");
String infoPassword[] = request.getParameterValues("password");
String cambioEstatus[] = request.getParameterValues("cambioEstatus");

boolean actualizar = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().actualizaAccesoParticipantes(objGrupo.getIdGrupo(),infoIdParticipante,infoLogin,infoPassword,cambioEstatus);

%>
<script src="../popcalendar.js" ></script>

<BR><BR>
<CENTER>
<FORM name="form1" method="post" action="../operacionCambios/unificarParticipantesPrestamosConfirmado.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>UNIFICAR INFORMACION DE PARTICIPANTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF" CLASS="texto">Información actualizada correctamente.</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>
<%@ include file="../operacion/base.jsp" %>