<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%

%>
<BR><BR>
<CENTER>
<form name="consultaCuentaEmpresa" action="repartirPremioAlAhorro.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>FONDO CAPITALIZABLE</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" align="center" bordercolor="#111111" width="80%">
					<tr>
						<td class="texto" align="center"><a href="consultaPartEmpr.jsp?tipo=1026">EJERCICIOS ANTERIORES</a></td>
					</tr>
					<tr>
						<td class="texto" align="center"><a href="consultaPartEmpr.jsp?tipo=1020">GOB. FED. 0.25 SN1</a></td>
					</tr>
					<tr>
						<td align="center"><BR><A HREF="listaCuentasEmpresa.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></td>
					</tr>
				</table>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
