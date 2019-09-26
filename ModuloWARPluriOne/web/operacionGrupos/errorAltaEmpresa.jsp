<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.neg.*,java.util.*,java.io.*,com.oreilly.servlet.*" session="true" %>
<%@ include file="../operacion/menu.jsp" %>
<%
String idGrupo = (String)request.getParameter("idGrupo");
%>

<BR><BR>
<CENTER>
<table bgcolor="#0089cf" width="60%">
    <TR>
        <TD class="Subseccion">&nbsp;&nbsp;<b>ERROR EN LOS DATOS INGRESADOS</b></TD>
    </TR>
    <tr>
        <td bgcolor="#ffffff" class="texto">
        <%= request.getParameter("error") %>
        </td>
    </tr>
    <tr>
        <td bgcolor="#ffffff" align="right">
            <a href="../operacionGrupos/modificarGrupo.jsp?idGrupo=<%=idGrupo%>">
                <img src="../imagenes/botonRegresar.gif" alt="" border="0">
            </a>
        </td>
    </tr>
</table>
</CENTER>
<%@ include file="../operacion/base.jsp" %>