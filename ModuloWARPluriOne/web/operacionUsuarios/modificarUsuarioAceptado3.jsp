<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp" %>
<%
	int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
	String idUsuarioString = request.getParameter("idUsuario");
	String mensaje = "";
	ObjUsuario objUsuarioAux = new ObjUsuario();
	int idUsuarioAux		= Integer.parseInt(request.getParameter("idUsuario"));
	String login 			= request.getParameter("login");
	String password 		= request.getParameter("password");
	String claveOp =request.getParameter("claveOp");
	String nombre 			= request.getParameter("nombre");
	String direccionCorreo 	= request.getParameter("direccionCorreo");
	String email 			= request.getParameter("email");
	String telefono 		= request.getParameter("telefono");
        int tipo 			= Integer.parseInt(request.getParameter("tipo"));
        int nivel_autorizacion = (request.getParameter("nivelAutorizacion")) != null ? Integer.parseInt(request.getParameter("nivelAutorizacion")) : 0;

	String validaciones = new NegValidacion().validaCamposSuperUsuario(nombre,
	login, password, direccionCorreo, telefono, idUsuarioString);

	if(validaciones.equals("") || validaciones == null){
		objUsuarioAux.setIdUsuario(idUsuarioAux);
		objUsuarioAux.setLogin(login);
		objUsuarioAux.setPassword(password);
		objUsuarioAux.setNombre(nombre);
		objUsuarioAux.setDireccionCorreo(direccionCorreo);
		objUsuarioAux.setTelefono(telefono);
		objUsuarioAux.setTipo(tipo);
                objUsuarioAux.setNivel_autorizacion(nivel_autorizacion);
		mensaje = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().actualizaUsuario(objUsuarioAux);

                //Actualizando la clave de operación al actualizar el usuario
                DatInformacionUsuario datInformacionUsuario = new DatInformacionUsuario();
                datInformacionUsuario.setIdUsuario(idUsuarioAux);
                datInformacionUsuario.setClaveOperacion(claveOp);
                boolean claveAgregada = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().actualizaInformacionUsuario(datInformacionUsuario);

		String descripcion="idUsuario:"+idUsuarioAux+", nombre:"+nombre+", direccionCorreo:"+direccionCorreo+", telefono:"+telefono+", login:"+login+", password:***";
		sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),28,1,-999, new Date().getTime(),-999,descripcion, new Date().getTime(), new Date().getTime(),plan);
	}

	if(mensaje == null){%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>USUARIOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
		<BR>
			<CENTER>
				Usuario Modificado<BR>
				<a href="administracionUsuarios3.jsp">Regresar</a>
			</CENTER>
		<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>


<%}else{%>

<jsp:forward page="../operacionUsuarios/modificarUsuario3.jsp">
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
