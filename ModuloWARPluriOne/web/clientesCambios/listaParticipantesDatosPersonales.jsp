<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
String parametrosFlash=(String)session.getAttribute("parametrosMenu");
String numPlan = request.getParameter("plan");
if(numPlan.equals("1")){
request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf?"+parametrosFlash);
}else if(numPlan.equals("3") | numPlan.equals("4")){
request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf?"+parametrosFlash);
}
%>
<%@ include file="../clientes/menu.jsp" %>
<BR>
<BR>
<CENTER>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">&nbsp;&nbsp;
				<B>DATOS PARTICIPANTES</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
				<table>
						<tr>
                            <td class="lista"><a href="cambiarClabeYBanco.jsp?plan=<%=numPlan%>">Cambiar CLABE y Banco por Herramienta</a></td>
						</tr>
						<tr>
							<td class="lista"><a href="cambiarClabeYBancoXArchivo.jsp?plan=<%=numPlan%>">Cambiar CLABE y Banco por Archivo</a></td>
						</tr>
				</table>
				</CENTER>
			<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>