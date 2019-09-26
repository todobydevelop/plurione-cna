<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<% request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf"); %>
<%@ include file="../clientes/menu.jsp" %>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="estadoDeCuentaEmpresaResumenPensiones.jsp">RESUMEN DE ESTADO DE CUENTA</A></TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="estadoDeCuentaEmpresaPensiones.jsp">ESTADO DE CUENTA</A></TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="reporteDeMovimientosPP.jsp">RESUMEN DE MOVIMIENTOS</A></TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="menuReportesParticipantes.jsp">REPORTES INDIVIDUALES</A></TD>
				</TR>
			</TABLE>

			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
