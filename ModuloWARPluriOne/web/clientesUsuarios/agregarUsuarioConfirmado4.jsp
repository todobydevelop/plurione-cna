<%@page import="sis.obj.*,sis.neg.*,java.util.*" session="true" contentType="text/html"%>
<%@include file="../clientes/menu.jsp"%>
<%
String validaciones = "";
int idUsuarioAgregado = 0;


 /*if(permisosPlan.get("1") != null){ plan = "1"; }
  if(permisosPlan.get("2") != null){ plan = "2"; }
 if(permisosPlan.get("3") != null){ plan = "3"; }
*/
        if(plan==null) plan= (String) session.getAttribute("plan");
	ObjUsuario objUsuarioAux = new ObjUsuario();
	String idUsuario = request.getParameter("idUsuario");
	String login = request.getParameter("login");
	String password = request.getParameter("password");
	String nombre = request.getParameter("nombre");
	String direccionCorreo = request.getParameter("direccionCorreo");
	String telefono = request.getParameter("telefono");
	int tipo = Integer.parseInt(request.getParameter("tipo"));
	validaciones = new NegValidacion().validaCamposEjecutivoDeCuenta(nombre,
	login, password, direccionCorreo, telefono, idUsuario);
	if (validaciones.equals("") || validaciones == null) {
		objUsuarioAux.setLogin(login);
		objUsuarioAux.setPassword(password);
		objUsuarioAux.setNombre(nombre);
		objUsuarioAux.setDireccionCorreo(direccionCorreo);
		objUsuarioAux.setTelefono(telefono);
		objUsuarioAux.setTipo(tipo);

    	idUsuarioAgregado = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().insertaUsuarioConPermisoAGrupo(objUsuarioAux, objGrupo.getIdGrupo(),Integer.parseInt(plan));

		sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),31,1,objGrupo.getIdGrupo(),new Date().getTime(),-999,"nombre:"+nombre+",direccionCorreo:"+direccionCorreo+",telefono:"+telefono+",tipo:"+tipo+",login:"+login+",password:"+password,-999,-999,plan); //Tipo mov. 31 Usuarios. Creacion de un Cliente tipo B
	}
%>
<%if (idUsuarioAgregado>0) {%>
<BR>
<BR>
<CENTER>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>CLIENTE B AGREGADO</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<FORM METHOD="POST" ACTION="agregarAdministrador.jsp">
				<CENTER>
					<TABLE width="80%">
						<TR>
							<TD CLASS="campo">Nombre:</TD>
							<TD CLASS="texto"><%=objUsuarioAux.getNombre()%>							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">Login:</TD>
							<TD CLASS="texto"><%=objUsuarioAux.getLogin()%>							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">Password:</TD>
							<TD CLASS="texto"><%=objUsuarioAux.getPassword()%>							</TD>
						</TR>
						<TR>
                                                    <TD CLASS="campo">Correo electr&oacute;nico:</TD>
							<TD CLASS="texto"><%=objUsuarioAux.getDireccionCorreo()%>							</TD>
						</TR>
						<TR>
                                                    <TD CLASS="campo">Tel&eacute;fono</TD>
							<TD CLASS="texto"><%=objUsuarioAux.getTelefono()%>							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">Tipo</TD>
							<TD CLASS="texto">Cliente B							</TD>
						</TR>
						<TR>
							<TD CLASS="texto">							</TD>
							<TD ALIGN="RIGHT">
								<A HREF="administracionUsuarios4.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
							</TD>
						</TR>
					</TABLE>


	</TABLE>
</CENTER>
</FORM><BR>
</TD></TR></TABLE></CENTER><%} else {%>
<jsp:forward page="../clientesUsuarios/agregarUsuario4.jsp">
	<jsp:param name="nombre" value="<%=nombre%>"/>
	<jsp:param name="login" value="<%=login%>"/>
	<jsp:param name="direccionCorreo" value="<%=direccionCorreo%>"/>
	<jsp:param name="telefono" value="<%=telefono%>"/>
	<jsp:param name="mensaje" value="<%=validaciones%>"/>
</jsp:forward>
<%}%>
<%@include file="../clientes/base.jsp"%>
