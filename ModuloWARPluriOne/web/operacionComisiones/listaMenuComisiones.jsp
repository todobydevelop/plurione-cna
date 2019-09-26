<%-- 
    Archivo   : listaMenuComisiones
    Creado el : 13/05/2014, 11:03:33 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SELECCIONE COMISIONES A COBRAR</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                            <TR align="left">
                                <td><li><a href="listaComisiones.jsp?com=1&ran=<%=Math.random()%>"><%=((String)parametrosA.get("206"))%></a></li></td>
                            </TR>
                            <TR align="left">
                                <td><li><a href="listaComisiones.jsp?com=2&ran=<%=Math.random()%>"><%=((String)parametrosA.get("207"))%></a></li></td>
                            </TR>
                            <TR align="left">
                                <td><li><a href="listaComisiones.jsp?com=3&ran=<%=Math.random()%>"><%=((String)parametrosA.get("208"))%></a></li></td>
                            </TR>
                            <TR align="left">
                                <td><li><a href="listaComisiones.jsp?com=4&ran=<%=Math.random()%>"><%=((String)parametrosA.get("209"))%></a></li></td>
                            </TR>
                            <TR align="left">
                                <td><li><a href="listaComisiones.jsp?com=5&ran=<%=Math.random()%>"><%=((String)parametrosA.get("210"))%></a></li></td>
                            </TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
