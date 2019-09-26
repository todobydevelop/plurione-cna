<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupo(objGrupo.getIdGrupo(), (String) session.getAttribute("plan"));%>
<BR><BR>
<form method="POST" action="actualizaParticipanteInfonavit.jsp" enctype="multipart/form-data">
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR>
            <TD CLASS="Subseccion">
                <B>Actualiza Participantes Infonavit</B>
            </TD>
	</TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
                <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR>
                        <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">IdParticipante</TD>
                        <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Clave</TD>
                        <TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Datos Participante</TD>
                    </TR>
                <%
                  for (int i = 0; i < participantes.size(); i++) {
                    ObjParticipante objParticipante = new ObjParticipante();
                    objParticipante = (ObjParticipante) (participantes.elementAt(i));
                %>
                    <TR>
                        <TD BGCOLOR="#EAF4FF">
                            <A CLASS="lista" HREF="actualizaParticipanteInfonavit.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>"><%=objParticipante.getIdParticipante()%></A>
                        </TD>
                        <TD BGCOLOR="#EAF4FF">
                            <A CLASS="lista" HREF="actualizaParticipanteInfonavit.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>"><%=objParticipante.getClave()%></A>
                        </TD>
                        <TD BGCOLOR="#EAF4FF">
                            <A CLASS="lista" HREF="actualizaParticipanteInfonavit.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>"><%=objParticipante.getNombre()%></A>
                        </TD>
                    </TR>
                <%}%>
                    <TR><TD>&nbsp;</TD></TR>
                    <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="3"><a href="../operacionInfonavit/menuInfonavit.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></TD></TR>
                </TABLE>
                </CENTER>
                <BR>
            </TD>
	</TR>
    </TABLE>
</CENTER>
</form>
<%@include file="../operacion/base.jsp"%>
