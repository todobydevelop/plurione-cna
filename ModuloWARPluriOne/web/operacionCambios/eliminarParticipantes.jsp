<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<form method="POST" action="subirArchivoDatosParticipantes.jsp" name="eliminarParticipantes">
<TABLE width="60%" bgcolor="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ELIMINAR PARTICIPANTES</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD colspan="2" class="lista">
                            <A HREF="eliminarParticipantesXArchivo.jsp">•	Eliminar Participantes por CSV</A>
                    </TD>
                </TR>
                <TR>
                    <TD colspan="2" class="lista">
                            <A HREF="recuperarParticipantesEliminados.jsp">•	Recuperar Participantes Eliminados</A>
                    </TD>
                </TR>
                <TR>
                    <TD colspan="2" ALIGN="CENTER">
                            <A HREF="listaParticipantesDatosPersonales.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
                    </TD>
                </TR>
            </TABLE>
            </CENTER>
            <BR>
        </TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
