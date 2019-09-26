<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp" %>
<%
	int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
	boolean bandera = false;
	String banderaAux = request.getParameter("bandera");
        
	if(banderaAux != null && banderaAux.equals("1")){
		bandera = true;
	}
	if(!bandera){
		ObjUsuario objUsuarioAux = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(idUsuario);
                String ap = "";
                if(objUsuarioAux.getTipo()==11) {
                    ap = "Ap";
                }
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR EJECUTIVO DE CUENTA <%=ap.toUpperCase()%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD=POST ACTION="modificarUsuarioAceptado2Ap.jsp?idUsuario=<%=idUsuario%>" name="modificar">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<TR>
					<TD CLASS="campo">Nombre:</TD>
					<TD><input name="nombre" type="text" size="50" value="<%=objUsuarioAux.getNombre()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Login:</TD>
					<TD><input name="login" type="text" size="10" value="<%=objUsuarioAux.getLogin()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Password:</TD>
					<TD><input name="password" type="password" size="10" value="<%=objUsuarioAux.getPassword()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Correo Electr&oacute;nico:</TD>
					<TD><input name="direccionCorreo" type="text" size="25" value="<%=objUsuarioAux.getDireccionCorreo()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Tel&eacute;fono:</TD>
					<TD><input name="telefono" type="text" size="25" value="<%=objUsuarioAux.getTelefono()%>"></TD>
				</TR>
                                <%if(objUsuarioAux.getTipo()==10) {%>
                                <TR>
					<TD CLASS="campo">Clave de Aprobación:</TD>
					<TD><input name="claveA" type="text" size="25" value="<%=objUsuarioAux.getPasswordEliminarEmpresa()%>"></TD>
                                        <input type="hidden" name="ap" value="<%=ap%>">
				</TR>
                                <%}%>
				<TR>
					<TD CLASS="campo">Tipo:</TD>
                                        <%if(objUsuarioAux.getTipo()== sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA_AP) {%>
                                            <TD>Ejecutivo de Cuenta AP<input name="tipo" type="hidden" value="11"></TD>
                                        <%} else {%>
                                            <TD>Ejecutivo de Cuenta<input name="tipo" type="hidden" value="2"></TD>
                                        <%}%>
				</TR>
				<TR>
					<TD CLASS="texto"> </TD>
					<TD ALIGN="RIGHT">
						<A HREF="javascript:document.modificar.submit();"><img src="../imagenes/botonModificar.gif" border="0" /></A>&nbsp;&nbsp;&nbsp;&nbsp;
						<A HREF="administracionUsuarios2Ap<%=ap%>.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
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
	ObjUsuario objUsuarioAux = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(idUsuario);
	String nombre = request.getParameter("nombre");
	String login = request.getParameter("login");
	String direccionCorreo = request.getParameter("direccionCorreo");
	String telefono = request.getParameter("telefono");
	String mensaje = request.getParameter("mensaje");
        String claveA = request.getParameter("claveA")==null?"":request.getParameter("claveA");
	String ap = request.getParameter("ap")==null?"":request.getParameter("ap");

	if(nombre == null) nombre="";
	if(login == null) login="";
	if(direccionCorreo == null) direccionCorreo="";
	if(telefono == null) telefono="";
	if(mensaje == null) mensaje="";

%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR EJECUTIVO DE CUENTA <%=ap.toUpperCase()%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD=POST ACTION="modificarUsuarioAceptado2.jsp?idUsuario=<%=idUsuario%>" name="modificar">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensaje%></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Nombre:</TD>
					<TD><input name="nombre" type="text" size="50" value="<%=nombre%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Login:</TD>
					<TD><input name="login" type="text" size="10" value="<%=login%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Password:</TD>
					<TD><input name="password" type="password" size="10" value=""></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Correo Electr&oacute;nico:</TD>
					<TD><input name="direccionCorreo" type="text" size="25" value="<%=direccionCorreo%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">tel&eacute;fono:</TD>
					<TD><input name="telefono" type="text" size="25" value="<%=telefono%>"></TD>
				</TR>
                                <%if(objUsuarioAux.getTipo()==10) {%>
                                <TR>
					<TD CLASS="campo">Clave de Aprobación:</TD>
					<TD><input name="claveA" type="text" size="25" value="<%=claveA%>"></TD>
                                        <input type="hidden" name="ap" value="<%=ap%>">
				</TR>
                                <%}%>
                                        <%if(objUsuarioAux.getTipo()==10) {%>
                                            <TD>Ejecutivo de Cuenta AP<input name="tipo" type="hidden" value="10"></TD>
                                        <%} else {%>
                                            <TD>Ejecutivo de Cuenta<input name="tipo" type="hidden" value="2"></TD>
                                        <%}%>
				<TR>
					<TD CLASS="texto"> </TD>
					<TD ALIGN="RIGHT">
						<A HREF="javascript:document.modificar.submit();"><img src="../imagenes/botonModificar.gif" border="0" /></A>&nbsp;&nbsp;&nbsp;&nbsp;
						<A HREF="administracionUsuarios2<%=ap%>.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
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
<%@ include file="../operacion/base.jsp" %>
