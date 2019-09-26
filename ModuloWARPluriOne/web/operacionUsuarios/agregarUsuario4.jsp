<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp"%>
<%
	Vector ejecutivosCuenta = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios(2);
	String nombre = request.getParameter("nombre");
	String login = request.getParameter("login");
	String direccionCorreo = request.getParameter("direccionCorreo");
	String telefono = request.getParameter("telefono");
	String mensaje = request.getParameter("mensaje");
	if(nombre == null) nombre="";
	if(login == null) login="";
	if(direccionCorreo == null) direccionCorreo="";
	if(telefono == null) telefono="";
	if(mensaje == null) mensaje="";
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR CLIENTE B</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<FORM METHOD="POST" ACTION="agregarUsuarioConfirmado4.jsp">
				<CENTER>
				<TABLE>
					<TR>
						<TD colspan="2"><p align="center"><strong><font color="#FFFFFF" size="6" face="'Trebuchet MS', Arial, Helvetica, sans-serif">Agregar Administrador</font></strong><p align="center"></TD>
					</TR>
					<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensaje%></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Nombre:</TD>
						<TD><input name="nombre" type="text" size="50" value="<%=nombre%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Login:</TD>
						<TD><input name="login" type="text" size="8" value="<%=login%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Password:</TD>
						<TD><input name="password" type="password" size="8"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Correo Elect&oacute;anico:</TD>
						<TD><input name="direccionCorreo" type="text" size="50" value="<%=direccionCorreo%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Tel&eacute;fono:</TD>
						<TD><input name="telefono" type="text" size="20" value="<%=telefono%>"></TD>
					  </TR>
					<TR>
						<TD CLASS="campo">Tipo:</TD>
						<TD CLASS="Titulos">Cliente B<input name="tipo" type="hidden" value="4"></TD>
					 </TR>
                     <TR>
						<TD COLSPAN="2">&nbsp;</TD>
					 </TR>
					<TR>
						<TD colspan="2" ALIGN="center">
                            <a href="#" onClick="submit()"><img src="../imagenes/botonAgregar.gif" border="0" /></a>
                            &nbsp;&nbsp;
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

<%@ include file="../operacion/base.jsp" %>
