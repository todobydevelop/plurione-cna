<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<BR>
<BR>
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR>
            <TD CLASS="Subseccion">
                <B>MENU INFONAVIT</B>
            </TD>
	</TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
            <BR>
            <table>
                <tr>
                    <td class="lista"><a href="actualizaInfonavit.jsp">Actualiza Participantes Infonavit</a></td>
                </tr>
                <tr>
                    <td class="lista"><a href="actualizaInfonavitCSV.jsp">Actualiza Participantes Infonavit por CSV</a></td>
                </tr>
            </table>
            <BR>
            </TD>
        </TR>
    </TABLE>
</CENTER>

<%@include file="../operacion/base.jsp"%>
