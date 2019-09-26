<%-- 
    Archivo   : agregarUsuarioConfirmado2Ap
    Creado el : 9/09/2013, 01:57:48 PM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp"%>
<%
	ObjUsuario objUsuarioAux = new ObjUsuario();
	boolean exito = false;
	String login =request.getParameter("login");
	String password =request.getParameter("password");
	String nombre =request.getParameter("nombre");
	String idUsuario = request.getParameter("idUsuario");
	String direccionCorreo =((String)request.getParameter("direccionCorreo")).trim();
	String telefono =request.getParameter("telefono");
	String claveA =request.getParameter("claveA");
	int tipo = Integer.parseInt(request.getParameter("tipo"));

	String validaciones = new NegValidacion().validaCamposSuperUsuario(nombre,
	login, password, direccionCorreo, telefono, idUsuario);

	if(validaciones.equals("") || validaciones == null){
		objUsuarioAux.setLogin(login);
		objUsuarioAux.setPassword(password);
		objUsuarioAux.setNombre(nombre);
		objUsuarioAux.setDireccionCorreo(direccionCorreo);
		objUsuarioAux.setTelefono(telefono);
		objUsuarioAux.setPasswordEliminarEmpresa(claveA);
		objUsuarioAux.setTipo(tipo);
		exito = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().insertaUsuario(objUsuarioAux);

		sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),20,1,-999,new Date().getTime(),-999,"nombre:"+nombre+",direccionCorreo:"+direccionCorreo+",telefono:"+telefono+",tipo:"+tipo+",login:"+login+",password:"+password,-999,-999,plan); //Tipo movimiento 20: Usuarios. Creacion de un Superusuario
	}

%>


<%if (exito){%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>EJECUTIVO DE CUENTA AP AGREGADO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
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
					<TD CLASS="campo">Password:</TD>
					<TD CLASS="texto"><%=objUsuarioAux.getPassword()%></TD>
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
					<TD CLASS="campo">Clave de Aprobación:</TD>
					<TD CLASS="texto"><%=objUsuarioAux.getPasswordEliminarEmpresa()%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Tipo:</TD>
					<TD CLASS="texto"><%=objUsuarioAux.getTipo()%></TD>
				</TR>
				<TR>
					<TD CLASS="texto"> </TD>
					<TD ALIGN="RIGHT">
						<A HREF="administracionUsuarios2Ap.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
					</TD>
				</TR>
				</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>

<%}else{%>


<jsp:forward page="../operacionUsuarios/agregarUsuario2Ap.jsp">
	<jsp:param name="nombre" value="<%=nombre%>"/>
	<jsp:param name="login" value="<%=login%>"/>
	<jsp:param name="direccionCorreo" value="<%=direccionCorreo%>"/>
	<jsp:param name="telefono" value="<%=telefono%>"/>
	<jsp:param name="claveA" value="<%=claveA%>"/>
	<jsp:param name="mensaje" value="<%=validaciones%>"/>
</jsp:forward>

<%}%>

<%@ include file="../operacion/base.jsp" %>