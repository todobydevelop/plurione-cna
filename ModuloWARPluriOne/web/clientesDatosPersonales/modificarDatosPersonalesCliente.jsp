<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../clientes/menu.jsp" %>
<%
	boolean bandera = false;
	String banderaAux = request.getParameter("bandera");
	if(banderaAux != null && banderaAux.equals("1")){	bandera = true; }
	if(!bandera){
            ObjUsuario objUsuarioAux = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(objUsuario.getIdUsuario());
            DatInformacionUsuario datInformacionUsuario = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerInformacionUsuario(objUsuario.getIdUsuario());
            %>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR DATOS PERSONALES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD=POST ACTION="modificarDatosPersonalesClienteAceptado.jsp?idUsuario=<%=objUsuarioAux.getIdUsuario()%>" name="modificar">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<TR>
					<TD CLASS="campo">Nombre:</TD>
					<TD><input name="nombre" type="text" size="50" value="<%=objUsuarioAux.getNombre()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Login:</TD>
                                        <TD><input name="loginPub" type="text" size="10" value="<%=objUsuarioAux.getLogin()%>" disabled><input type="hidden"name="login" value="<%=objUsuarioAux.getLogin()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Password:</TD>
					<TD><input name="password" type="password" size="10" value="<%=objUsuarioAux.getPassword()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Confirma Password:</TD>
					<TD><input name="passwordC" type="password" size="10" value="<%=objUsuarioAux.getPassword()%>"></TD>
				</TR>
				<TR>
                                    <TD CLASS="campo">Clave de operaci&oacute;n:</TD>
					<TD><input name="claveOp" type="password" size="10" value="<%=datInformacionUsuario.getClaveOperacion()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Confirma Clave de operaci&oacute;n</TD>
					<TD><input name="claveOpC" type="password" size="10" value="<%=datInformacionUsuario.getClaveOperacion()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Direcci&oacute;n de correo:</TD>
					<TD><input name="direccionCorreo" type="text" size="25" value="<%=objUsuarioAux.getDireccionCorreo()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Tel&eacute;fono:</TD>
					<TD><input name="telefono" type="text" size="25" value="<%=objUsuarioAux.getTelefono()%>"></TD>
				</TR>
				<TR>
					<TD><input name="tipo" type="hidden" value="<%=objUsuarioAux.getTipo()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="texto"> </TD>
					<TD ALIGN="RIGHT">
						<A HREF="javascript:document.modificar.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></A>&nbsp;&nbsp;&nbsp;&nbsp;
						<A HREF="../clientes/entrada.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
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
<%}else if(bandera){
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
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR DATOS PERSONALES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD=POST ACTION="modificarDatosPersonalesClienteAceptado.jsp?idUsuario=<%=objUsuario.getIdUsuario()%>" name="modificar">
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
					<TD><input name="login" type="text" size="10" value="<%=login%>" disabled></TD>
				</TR>
				<TR>
					<TD CLASS="campo">password:</TD>
					<TD><input name="password" type="password" size="10" value=""></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Confirma Password:</TD>
					<TD><input name="passwordC" type="password" size="10" value=""></TD>
				</TR>
				<TR>
                                    <TD CLASS="campo">Clave de operaci&oacute;n:</TD>
					<TD><input name="claveOp" type="password" size="10" value=""></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Confirma Clave de operaci&oacute;n</TD>
					<TD><input name="claveOpC" type="password" size="10" value=""></TD>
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
					<TD><input name="tipo" type="hidden" value="<%=objUsuario.getTipo()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="texto"> </TD>
					<TD ALIGN="RIGHT">
						<A HREF="javascript:document.modificar.submit();"><img src="../imagenes/botonModificar.gif" border="0" alt="" /></A>&nbsp;&nbsp;&nbsp;&nbsp;
						<A HREF="../clientes/entrada.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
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
<%}%>
<%@ include file="../clientes/base.jsp" %>
