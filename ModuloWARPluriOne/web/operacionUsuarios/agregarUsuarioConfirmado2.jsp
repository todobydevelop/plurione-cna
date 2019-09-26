<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp"%>
<%
	boolean exito = false;
	ObjUsuario objUsuarioAux = new ObjUsuario();
	String idUsuario = request.getParameter("idUsuario");
	String login =request.getParameter("login");
	String password =request.getParameter("password");
	String nombre =request.getParameter("nombre");
	String direccionCorreo =((String)request.getParameter("direccionCorreo")).trim();
	String telefono =request.getParameter("telefono");
	int tipo = Integer.parseInt(request.getParameter("tipo"));

	String validaciones = new NegValidacion().validaCamposEjecutivoDeCuenta(nombre,login, password, direccionCorreo, telefono, idUsuario);
	if(validaciones.equals("") || validaciones == null){
		objUsuarioAux.setLogin(login);
		objUsuarioAux.setPassword(password);
		objUsuarioAux.setNombre(nombre);
		objUsuarioAux.setDireccionCorreo(direccionCorreo);
		objUsuarioAux.setTelefono(telefono);
		objUsuarioAux.setTipo(tipo);
		exito = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().insertaUsuario(objUsuarioAux);

		sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),23,1,-999,new Date().getTime(),-999,"nombre:"+nombre+",direccionCorreo:"+direccionCorreo+",telefono:"+telefono+",tipo:"+tipo+",login:"+login+",password:"+password,-999,-999,plan); //Tipo mov. 23 Usuarios. Creacion de un Ejecutivo de Cuenta
	}
	if (exito){%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>EJECUTIVO DE CUENTA AGREGADO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD="POST" ACTION="agregarAdministrador.jsp">
				<CENTER>
				<TABLE width="80%">
				<TR>
					<TD CLASS="campo">Nombre:</TD>
					<TD CLASS="texto"><%=objUsuarioAux.getNombre()%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Login:</TD>
					<TD CLASS="texto"><%=objUsuarioAux.getLogin()%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Correo Electr&oacute;nico:</TD>
					<TD CLASS="texto"><%=objUsuarioAux.getDireccionCorreo()%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Tel&eacute;fono:</TD>
					<TD CLASS="texto"><%=objUsuarioAux.getTelefono()%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Tipo:</TD>
					<TD CLASS="texto"><%=objUsuarioAux.getTipo()%></TD>
				</TR>
				<TR>
					<TD CLASS="texto"> </TD>
					<TD ALIGN="RIGHT">
						<A HREF="administracionUsuarios2.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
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

<%}else{%>
	<jsp:forward page="../operacionUsuarios/agregarUsuario2.jsp">
		<jsp:param name="nombre" value="<%=nombre%>"/>
		<jsp:param name="login" value="<%=login%>"/>
		<jsp:param name="direccionCorreo" value="<%=direccionCorreo%>"/>
		<jsp:param name="telefono" value="<%=telefono%>"/>
		<jsp:param name="mensaje" value="<%=validaciones%>"/>
	</jsp:forward>
<%}%>

<%@ include file="../operacion/base.jsp" %>
