<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp" %>
<%
	Vector ejecutivosCuenta = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios(2);
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Ejecutivo de Cuenta</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
		<%if(ejecutivosCuenta.size()>0){%>
		<thead>
			<TD CLASS="Titulos" BGCOLOR="#C9E0ED">Nombre</TD>
			<TD CLASS="Titulos" BGCOLOR="#C9E0ED">Usuario</TD>
			<TD CLASS="Titulos" BGCOLOR="#C9E0ED">Direcci&oacute;n de Correo</TD>
			<TD CLASS="Titulos" BGCOLOR="#C9E0ED"> </TD>
			<TD CLASS="Titulos" BGCOLOR="#C9E0ED"> </TD>
		</thead>
		<%}else{%>
			<TR><TD CLASS="instruccion"><center>No se han creado ejecutivos de cuenta...</center></TD></TR>
		<%}%>
				<%for (int i = 0; i < ejecutivosCuenta.size(); i++){
					ObjUsuario objUsuarioAux = (ObjUsuario)ejecutivosCuenta.elementAt(i);
				%>
				<TR>
					<TD BGCOLOR="#FFFFFF"><A CLASS="lista" HREF="modificarUsuario2.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><%=objUsuarioAux.getNombre()%></A></TD>
					<TD BGCOLOR="#FFFFFF"><A CLASS="lista" HREF="modificarUsuario2.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><%=objUsuarioAux.getLogin()%></A></TD>
					<TD BGCOLOR="#FFFFFF"><A CLASS="lista" HREF="modificarUsuario2.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><%=objUsuarioAux.getDireccionCorreo()%></A></TD>
					<TD BGCOLOR="#FFFFFF"><A href="modificarPermisos2.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>">PERMISOS</A></TD>
					<TD BGCOLOR="#FFFFFF"><A href="borrarUsuarioConfirmado2.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><img src="../imagenes/botonEliminar.gif" border="0" /></A></TD>
				</TR>
				<%}%>
			
			<tr><td COLSPAN="4"></td>
				<td><a href="agregarUsuario2.jsp"><img src="../imagenes/botonAgregar.gif" border="0" /></a></td>
			</tr>

			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
