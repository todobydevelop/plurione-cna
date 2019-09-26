<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().participantesBaseDePrestamos(objGrupo.getIdGrupo(),plan);
    Vector participantesConPrestamos = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesDeUnGrupo(objGrupo.getIdGrupo(),plan);
    int participantesAUnificar = 0;
%>
<script src="../popcalendar.js" ></script>

<BR><BR>
<CENTER>
<FORM name="form1" method="post" action="../operacionCambios/unificarParticipantesPrestamosConfirmado.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>UNIFICAR INFORMACION DE PARTICIPANTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<TR>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" ALIGN="center"><B>Nombre Base</B></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" ALIGN="center"><B>A unificar</B></TD>
            </TR>
            <%
            for (int i=0; i<participantes.size(); i++){
				ObjParticipante objParticipante = (ObjParticipante)(participantes.elementAt(i));

			%>
			<TR>
				<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista">
                    <%
                    for(int j=0; j<participantesConPrestamos.size(); j++){
                        ObjParticipante objParticipante2 = (ObjParticipante)(participantesConPrestamos.elementAt(j));
                        if(sis.neg.HerramientasStrings.contains(objParticipante2.getNombre(),objParticipante.getNombre())){

                            if(!(objParticipante.getLogin().equals(objParticipante2.getLogin()))){
                                participantesAUnificar ++;
                %>
                <%=objParticipante2.getNombre()%>
                <input type="hidden" name="idParicipante" value="<%=objParticipante2.getIdParticipante()%>">
                <input type="hidden" name="login" value="<%=objParticipante.getLogin()%>">
                <input type="hidden" name="password" value="<%=objParticipante.getPassword()%>">
                <BR>
                    <%}}}%>
                    <input type="hidden" name="cambioEstatus" value="<%=objParticipante.getIdParticipante()%>">
                </TD>
			</TR>
			<%}%>
			</TABLE>
            <%if(participantesAUnificar>=0){%>
                <INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">
			<%}%>
            </CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>

<%@ include file="../operacion/base.jsp" %>