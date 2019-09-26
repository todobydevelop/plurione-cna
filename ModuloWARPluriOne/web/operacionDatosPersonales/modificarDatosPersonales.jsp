<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../operacion/menu.jsp" %>
<%
boolean bandera = false;
String banderaAux = request.getParameter("bandera");

if(banderaAux != null && banderaAux.equals("1")){
	bandera = true;
}
if(!bandera){
	ObjUsuario objUsuarioAux = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(objUsuario.getIdUsuario());
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR DATOS PERSONALES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD=POST ACTION="modificarDatosPersonalesAceptado.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>" name="modificar">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<TR>
					<TD CLASS="campo">nombre:</TD>
					<TD><input name="nombre" type="text" size="50" value="<%=objUsuarioAux.getNombre()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">login:</TD>
					<TD><input name="login" type="text" size="10" value="<%=objUsuarioAux.getLogin()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">password:</TD>
					<TD><input name="password" type="password" size="10" value="<%=objUsuarioAux.getPassword()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">direcci&oacute;n de correo:</TD>
					<TD><input name="direccionCorreo" type="text" size="25" value="<%=objUsuarioAux.getDireccionCorreo()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">tel&eacute;fono:</TD>
					<TD><input name="telefono" type="text" size="25" value="<%=objUsuarioAux.getTelefono()%>"></TD>
				</TR>
                <TR>
					<TD CLASS="campo">password eliminar empresas:</TD>
					<TD><input name="passwordEliminarEmpresa" type="password" size="25" value="<%=objUsuarioAux.getPasswordEliminarEmpresa()%>"></TD>
				</TR>
				<TR>
					<TD><input name="tipo" type="hidden" value="<%=objUsuarioAux.getTipo()%>"></TD>
				</TR>
				<TR>
					<TD colspan="2">&nbsp;</TD>
				</TR>
				<TR>
					<TD ALIGN="CENTER" colspan="2">
						<A HREF="javascript:document.modificar.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></A>
					</TD>
				</TR>
			</TABLE>
			</CENTER>
			</FORM>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}else if(bandera){
	String nombre = request.getParameter("nombre");
	String login = request.getParameter("login");
	String direccionCorreo = request.getParameter("direccionCorreo");
	String telefono = request.getParameter("telefono");
	String mensaje = request.getParameter("mensaje");
    String passwordEliminarEmpresa = request.getParameter("passwordEliminarEmpresa");

	if(nombre == null) nombre="";
	if(login == null) login="";
	if(direccionCorreo == null) direccionCorreo="";
	if(telefono == null) telefono="";
	if(mensaje == null) mensaje="";
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR DATOS PERSONALES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD=POST ACTION="modificarDatosPersonalesAceptado.jsp?idUsuario=<%=objUsuario.getIdUsuario()%>" name="modificar">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensaje%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">nombre:</TD>
					<TD><input name="nombre" type="text" size="50" value="<%=nombre%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">login:</TD>
					<TD><input name="login" type="text" size="10" value="<%=login%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">password:</TD>
					<TD><input name="password" type="password" size="10" value=""></TD>
				</TR>
				<TR>
					<TD CLASS="campo">direcci&oacute;n de correo:</TD>
					<TD><input name="direccionCorreo" type="text" size="25" value="<%=direccionCorreo%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">tel&eacute;fono:</TD>
					<TD><input name="telefono" type="text" size="25" value="<%=telefono%>"></TD>
				</TR>
                <TR>
					<TD CLASS="campo">password eliminar empresas:</TD>
					<TD><input name="passwordEliminarEmpresa" type="password" size="25" value="<%=passwordEliminarEmpresa%>"></TD>
				</TR>
				<TR>
					<TD><input name="tipo" type="hidden" value="<%=objUsuario.getTipo()%>"></TD>
				</TR>
				<TR>
					<TD colspan="2">&nbsp;</TD>
				</TR>
				<TR>
					<TD ALIGN="CENTER" colspan="2">
						<A HREF="javascript:document.modificar.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></A>
					</TD>
				</TR>
			</TABLE>
			</CENTER>
			</FORM>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
