<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    int id = (request.getParameter("id")!=null?Integer.parseInt(request.getParameter("id")):0);
    int idUsuario = (request.getParameter("idUsuario")!=null?Integer.parseInt(request.getParameter("idUsuario")):0);
    int idTipoClasificacion = (request.getParameter("idTipoClasificacion")!=null?Integer.parseInt(request.getParameter("idTipoClasificacion")):0);
%>
<BR><BR>
<CENTER>
<form method="POST" action="eliminarNivelClasificacionConfirmado.jsp" name="eliminarNivelClasificacion">
<TABLE width="60%" bgcolor="#0089CF">
    <input type="hidden" name="id" value="<%=id%>">
    <input type="hidden" name="idUsuario" value="<%=idUsuario%>">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ELIMINAR NIVEL CLASIFICACION</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR><TD colspan="2">
                    <table border="0" width="50%" cellpadding="0" cellspacing="0" align="center">
                    <TR align="center">
                        <TD class="lista">¿Esta seguro de Eliminar la Clasificacion del Nivel: '<%=idTipoClasificacion%>' ? </TD>
                    </TR>
                    <%if(idTipoClasificacion!=6){%>
                    <TR align="center">
                        <TD class="lista">ADVERTENCIA: No solo se eliminara el Nodo seleccionado sino también todos sus Nodos Subsecuentes! </TD>
                    </TR>
                    <%}%>
                    </table>
                </TD></TR>
                <TR><TD>&nbsp;</TD></TR>
                <TR>
                    <TD colspan="2" align="center"><input type="image" src="../imagenes/botonAplicar.gif" value="aplicar"><A HREF="definirClasificacion.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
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
