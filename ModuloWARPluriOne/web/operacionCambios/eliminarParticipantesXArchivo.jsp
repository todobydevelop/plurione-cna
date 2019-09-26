<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<form method="POST" action="subirArchivoEliminarParticipantes.jsp" name="eliminarParticipantesXArchivo"  enctype="multipart/form-data">
<TABLE width="60%" bgcolor="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ELIMINAR PARTICIPANTES POR CSV</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                        <TD CLASS="campo"BGCOLOR="#DDDDDD">Archivo de Participantes a Eliminar:</TD>
                        <TD BGCOLOR="#DDDDDD"><INPUT type="file" size="50" value="" name="archivo"></TD>
                </TR>
                <TR>
                        <TD CLASS="campo"BGCOLOR="#DDDDDD">&nbsp;</TD>
                        <TD align="right" BGCOLOR="#DDDDDD"><input type="image" VALUE="Revisar Archivo" src="../imagenes/botonRevisar.gif"></TD>
                </TR>
                <TR>
                    <TD colspan="2" ALIGN="CENTER">
                            <A HREF="eliminarParticipantes.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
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
