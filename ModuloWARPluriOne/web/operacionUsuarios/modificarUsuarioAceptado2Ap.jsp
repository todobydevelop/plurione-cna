<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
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
	String nombre 			= request.getParameter("nombre");
	String direccionCorreo 	= request.getParameter("direccionCorreo");
	String email 			= request.getParameter("email");
	String telefono 		= request.getParameter("telefono");
	String claveA                   = request.getParameter("claveA")==null?"":request.getParameter("claveA");
	String ap                       = request.getParameter("ap")==null?"":request.getParameter("ap");
	int tipo 				= Integer.parseInt(request.getParameter("tipo"));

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
                objUsuarioAux.setPasswordEliminarEmpresa(claveA);
		mensaje = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().actualizaUsuario(objUsuarioAux);
		String descripcion="idUsuario:"+idUsuarioAux+", nombre:"+nombre+", direccionCorreo:"+direccionCorreo+", telefono:"+telefono+", login:"+login+", password:***";
		sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),24,1,-999, new Date().getTime(),-999,descripcion, new Date().getTime(), new Date().getTime(),plan);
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
				<a href="administracionUsuarios2Ap<%=ap%>.jsp">Regresar</a>
			</CENTER>
		<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>


<%}else{%>

<jsp:forward page="../operacionUsuarios/modificarUsuario2.jsp">
	<jsp:param name="nombre" value="<%=nombre%>"/>
	<jsp:param name="login" value="<%=login%>"/>
	<jsp:param name="direccionCorreo" value="<%=direccionCorreo%>"/>
	<jsp:param name="telefono" value="<%=telefono%>"/>
	<jsp:param name="mensaje" value="<%=validaciones%>"/>
        <jsp:param name="claveA" value="<%=claveA%>"/>
        <jsp:param name="ap" value="<%=ap%>"/>
	<jsp:param name="idUsuario" value="<%=idUsuario%>"/>
	<jsp:param name="bandera" value="1"/>
</jsp:forward>

<%}%>

<%@ include file="../operacion/base.jsp" %>
