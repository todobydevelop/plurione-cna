<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp"%>
<%
        Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

	String validaciones = "";
	int idUsuarioAgregado = 0;
	ObjUsuario objUsuarioAux = new ObjUsuario();       
        String login =request.getParameter("login");
        String password =request.getParameter("password");
        String nombre =request.getParameter("nombre");
        String claveOp =request.getParameter("claveOp");
        String direccionCorreo =request.getParameter("direccionCorreo");
        String telefono =request.getParameter("telefono");
        int tipo = Integer.parseInt(request.getParameter("tipo"));
        int nivel_autorizacion = (request.getParameter("nivelAutorizacion")) != null ? Integer.parseInt(request.getParameter("nivelAutorizacion")) : 0;
	
        String idUsuario = request.getParameter("idUsuario");

	validaciones = new NegValidacion().validaCamposEjecutivoDeCuenta(nombre,login, password, direccionCorreo, telefono, idUsuario);

	if(validaciones.equals("") || validaciones == null){
                
		objUsuarioAux.setLogin(login);
		objUsuarioAux.setPassword(password);
                objUsuarioAux.setNombre(nombre);
		objUsuarioAux.setDireccionCorreo(direccionCorreo);
		objUsuarioAux.setTelefono(telefono);              
		objUsuarioAux.setTipo(tipo); 
                objUsuarioAux.setNivel_autorizacion(nivel_autorizacion);
                idUsuarioAgregado = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().insertaUsuarioConPermisoAGrupoConNivelAut(objUsuarioAux,objGrupo.getIdGrupo(),Integer.valueOf(plan).intValue());

                //Insertando la clave de operación al crear el usuario
                DatInformacionUsuario datInformacionUsuario = new DatInformacionUsuario();
                datInformacionUsuario.setIdUsuario(idUsuarioAgregado);
                datInformacionUsuario.setClaveOperacion(claveOp);
                boolean claveAgregada = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().insertaInformacionUsuario(datInformacionUsuario);

		sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),27,1,objGrupo.getIdGrupo(),new Date().getTime(),-999,"nombre:"+nombre+",direccionCorreo:"+direccionCorreo+",telefono:"+telefono+",tipo:"+tipo+",login:"+login+",password:"+password,-999,-999,plan); //Tipo mov. 27 Usuarios. Creacion de un Cliente tipo A
	}
	if (idUsuarioAgregado>0){%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CLIENTE A AGREGADO</B></TD></TR>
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
					<TD CLASS="campo">Tipo:</TD>
					<TD CLASS="texto"><%=objUsuarioAux.getTipo()%></TD>
				</TR>
                                <%if(((String)parametros.get("254")).equals("Si")){%>
                                <TR>
					<TD CLASS="campo">Nivel de autorización:</TD>
                                        <TD CLASS="campo"><%=objUsuarioAux.getNivel_autorizacion()%></TD>
				</TR>
                                <%}%>
				<TR>
						<TD CLASS="texto"> </TD>
						<TD ALIGN="RIGHT">
							<A HREF="administracionUsuarios3.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></A>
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
<jsp:forward page="../operacionUsuarios/agregarUsuario3.jsp">
		<jsp:param name="nombre" value="<%=nombre%>"/>
		<jsp:param name="login" value="<%=login%>"/>
		<jsp:param name="direccionCorreo" value="<%=direccionCorreo%>"/>
		<jsp:param name="telefono" value="<%=telefono%>"/>
		<jsp:param name="mensaje" value="<%=validaciones%>"/>
	</jsp:forward>
<%}%>

<%@ include file="../operacion/base.jsp" %>
