<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%@ include file="../operacion/menu.jsp" %>
<%
	int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
	String idUsuarioString = request.getParameter("idUsuario");
	String mensaje = "";
	ObjUsuario objUsuarioAux = new ObjUsuario();
	//int idUsuarioAux		= Integer.parseInt(request.getParameter("idUsuario"));
	String login 			= request.getParameter("login");
	String password 		= request.getParameter("password");
	String nombre 			= request.getParameter("nombre");
	String direccionCorreo 	= request.getParameter("direccionCorreo");
	String email 			= request.getParameter("email");
	String telefono 		= request.getParameter("telefono");
    String passwordEliminarEmpresa = request.getParameter("passwordEliminarEmpresa");
	int tipo 				= Integer.parseInt(request.getParameter("tipo"));

	String validaciones = new sis.neg.NegValidacion().validaCamposUsuario(nombre,login, password, direccionCorreo, telefono, idUsuarioString);

	if(validaciones.equals("") || validaciones == null){
		objUsuarioAux.setIdUsuario(idUsuario);
		objUsuarioAux.setLogin(login);
		objUsuarioAux.setPassword(password);
		objUsuarioAux.setNombre(nombre);
		objUsuarioAux.setDireccionCorreo(direccionCorreo);
		objUsuarioAux.setTelefono(telefono);
        objUsuarioAux.setPasswordEliminarEmpresa(passwordEliminarEmpresa);
		objUsuarioAux.setTipo(tipo);
		mensaje = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().actualizaUsuario(objUsuarioAux);
		String descripcion="idUsuario:"+idUsuario+", nombre:"+nombre+", direccionCorreo:"+direccionCorreo+", telefono:"+telefono+", login:"+login+", password:***";
		sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),35,1,-999, new Date().getTime(),-999,descripcion, new Date().getTime(), new Date().getTime(),plan);
	}
	if(mensaje == null){
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>USUARIOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF" class="texto">
		<BR>
			<CENTER>
				Usuario Modificado<BR>
				<a href="../operacion/entrada.jsp">Regresar</a>
			</CENTER>
		<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}else{%>
<jsp:forward page="../operacionDatosPersonales/modificarDatosPersonales.jsp">
	<jsp:param name="nombre" value="<%=nombre%>"/>
	<jsp:param name="login" value="<%=login%>"/>
	<jsp:param name="direccionCorreo" value="<%=direccionCorreo%>"/>
	<jsp:param name="telefono" value="<%=telefono%>"/>
	<jsp:param name="mensaje" value="<%=validaciones%>"/>
	<jsp:param name="idUsuario" value="<%=idUsuario%>"/>
	<jsp:param name="bandera" value="1"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
