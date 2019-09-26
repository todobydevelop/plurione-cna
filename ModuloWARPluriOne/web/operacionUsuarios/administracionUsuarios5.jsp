<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp" %>
<%
	Vector superUsuarios 	= new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios(5);
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Usuarios de Call Center</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<thead>
					<TD CLASS="Titulos" BGCOLOR="#C9E0ED">Nombre</TD>
					<TD CLASS="Titulos" BGCOLOR="#C9E0ED">Usuario</TD>
					<TD CLASS="Titulos" BGCOLOR="#C9E0ED">Direcci&oacute;n de Correo</TD>
					<TD CLASS="Titulos" BGCOLOR="#C9E0ED"> </TD>
				</thead>
				<%for (int i = 0; i < superUsuarios.size(); i++){
					ObjUsuario objUsuarioAux = (ObjUsuario)superUsuarios.elementAt(i);
				%>
				<TR>
					<TD BGCOLOR="#FFFFFF"><A CLASS="lista" HREF="modificarUsuario5.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><%=objUsuarioAux.getNombre()%></A></TD>
					<TD BGCOLOR="#FFFFFF"><A CLASS="lista" HREF="modificarUsuario5.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><%=objUsuarioAux.getLogin()%></A></TD>
					<TD BGCOLOR="#FFFFFF"><A CLASS="lista" HREF="modificarUsuario5.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><%=objUsuarioAux.getDireccionCorreo()%></A></TD>
					<TD BGCOLOR="#FFFFFF"><A href="borrarUsuarioConfirmado5.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><img src="../imagenes/botonEliminar.gif" border="0" /></A></TD>
				</TR>
				<%}%>
<TR>
					  <TD></TD>
					  <TD></TD>
					  <TD></TD>
					<TD><A HREF="agregarUsuario5.jsp"><img src="../imagenes/botonAgregar.gif" border="0" /></A></TD>
				</TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
