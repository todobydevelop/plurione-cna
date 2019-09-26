<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp" %>

<!--
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>USUARIOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="administracionUsuarios1.jsp">Superusuarios</A></TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="administracionUsuarios2.jsp">Ejecutivos de Cuenta</A></TD>
				</TR>
				<%if(objGrupo != null){%>
				<TR>
					<TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="administracionUsuarios3.jsp">Clientes A</A></TD>
				</TR>
				<TR>
					<TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="administracionUsuarios4.jsp">Clientes B</A></TD>
				</TR>
				<%}%>
			</TABLE>

			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
-->
<%@ include file="../operacion/base.jsp" %>
