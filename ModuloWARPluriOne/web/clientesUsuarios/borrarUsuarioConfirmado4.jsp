<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../clientes/menu.jsp"%>
<%
	int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
	ObjUsuario objUsuarioAux = new ObjUsuario();
	objUsuarioAux = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(idUsuario);
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CONFIRMACION DE ELIMINAR USUARIO </B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD="POST" ACTION="borrarUsuario4.jsp">
				<CENTER>
					<TABLE width="80%">
					<TR>
						<TD CLASS="instruccion" colspan="2">&iquest;Está seguro de eliminar a este usuario?</TD>
					</TR>
					<TR>
						<TD CLASS="campo">nombre:</TD>
						<TD CLASS="texto"><%=objUsuarioAux.getNombre()%></TD>
					</TR>
					<TR>
						<TD CLASS="campo">login:</TD>
						<TD CLASS="texto"><%=objUsuarioAux.getLogin()%></TD>
					</TR>
					<TR>
						<TD CLASS="campo">password:</TD>
						<TD CLASS="texto"><%=objUsuarioAux.getPassword()%></TD>
					</TR>
					<TR>
						<TD CLASS="campo">correo electronico:</TD>
						<TD CLASS="texto"><%=objUsuarioAux.getDireccionCorreo()%></TD>
					</TR>
					<TR>
						<TD CLASS="campo">telefono</TD>
						<TD CLASS="texto"><%=objUsuarioAux.getTelefono()%></TD>
					</TR>
					<TR>
						<TD CLASS="campo">tipo</TD>
						<TD CLASS="texto"><%=objUsuarioAux.getTipo()%></TD>
						<input name="idUsuario" type="hidden" value="<%=idUsuario%>">
					</TR>
					<TR>
						<TD CLASS="campo"> </TD>
						<TD colspan="2"><input type="submit" name="Submit" value="Borrar"></TD>
					</TR>
					<TR>
						<TD CLASS="texto"> </TD>
						<TD ALIGN="RIGHT">
							<A HREF="administracionUsuarios4.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
						</TD>
					</TR>
					</TABLE>
				</CENTER>
			</FORM>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>
