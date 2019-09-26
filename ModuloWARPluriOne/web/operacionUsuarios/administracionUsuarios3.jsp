<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,sis.dat.*" session="true" %>
<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@include file="../operacion/menu.jsp" %>
<%
	Vector clientesA = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo(3,objGrupo.getIdGrupo());
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Cientes A</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<thead>
					<TD CLASS="Titulos" BGCOLOR="#C9E0ED">Nombre</TD>
					<TD CLASS="Titulos" BGCOLOR="#C9E0ED">Usuario</TD>
					<TD CLASS="Titulos" BGCOLOR="#C9E0ED">Password</TD>
                    <TD CLASS="Titulos" BGCOLOR="#C9E0ED">Password Operacion</TD>
					<TD CLASS="Titulos" BGCOLOR="#C9E0ED">Direcci&oacute;n de Correo</TD>
					<TD CLASS="Titulos" BGCOLOR="#C9E0ED"> </TD>
					<TD CLASS="Titulos" BGCOLOR="#C9E0ED"> </TD>
				</thead>
				<%for (int i = 0; i < clientesA.size(); i++){
					ObjUsuario objUsuarioAux = (ObjUsuario)clientesA.elementAt(i);
                    DatInformacionUsuario dif = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerInformacionUsuario(objUsuarioAux.getIdUsuario());
				%>
				<TR>
					<TD BGCOLOR="#FFFFFF"><A CLASS="lista" HREF="modificarUsuario3.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><%=objUsuarioAux.getNombre()%></A></TD>
					<TD BGCOLOR="#FFFFFF"><A CLASS="lista" HREF="modificarUsuario3.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><%=objUsuarioAux.getLogin()%></A></TD>
					<TD BGCOLOR="#FFFFFF"><A CLASS="lista" HREF="modificarUsuario3.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><%=objUsuarioAux.getPassword()%></A></TD>
                    <TD BGCOLOR="#FFFFFF"><A CLASS="lista" HREF="modificarUsuario3.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><%=dif.getClaveOperacion()%></A></TD>
					<TD BGCOLOR="#FFFFFF"><A CLASS="lista" HREF="modificarUsuario3.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><%=objUsuarioAux.getDireccionCorreo()%></A></TD>
					<TD BGCOLOR="#FFFFFF"><A href="modificarPermisos3.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>">PERMISOS</A></TD>
					<TD BGCOLOR="#FFFFFF"><A href="borrarUsuarioConfirmado3.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>"><img src="../imagenes/botonEliminar.gif" border="0" /></A></TD>
				</TR>
				<%}%>
					  <TR><TD COLSPAN="5"></TD>
					    <TD><A HREF="agregarUsuario3.jsp"><img src="../imagenes/botonAgregar.gif" border="0" /></A></TD>
				</TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
