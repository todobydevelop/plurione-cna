<%@page contentType="text/html" import="sis.dat.*, sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp" %>
<%
Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
boolean bandera = false;
String banderaAux = request.getParameter("bandera");
if(banderaAux != null && banderaAux.equals("1")){
	bandera = true;
}
if(!bandera){
	ObjUsuario objUsuarioAux = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(idUsuario);
        DatInformacionUsuario datInformacionUsuario = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerInformacionUsuario(idUsuario);
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR CLIENTE A</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD=POST ACTION="modificarUsuarioAceptado3.jsp?idUsuario=<%=idUsuario%>" name="modificar">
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
					<TD CLASS="campo">Clave de Operaci&oacute;n:</TD>
					<TD><input name="claveOp" type="password" size="10" value="<%=datInformacionUsuario.getClaveOperacion()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Correo Electr&oacute;nico:</TD>
					<TD><input name="direccionCorreo" type="text" size="25" value="<%=objUsuarioAux.getDireccionCorreo()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Tel&eacute;fono:</TD>
					<TD><input name="telefono" type="text" size="25" value="<%=objUsuarioAux.getTelefono()%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Tipo:</TD>
					<TD>Cliente A<input name="tipo" type="hidden" value="3"></TD>
				</TR>
                                <%  
                                    if(((String)parametros.get("254")).equals("Si")){
                                %>
                                <TR>
						<TD CLASS="campo">Nivel de autorización:</TD>
                                                <TD>
                                                    <SELECT name="nivelAutorizacion">
                                                        <%for(int i=0; i<NegConstantes.TIPO_DE_AUTORIZACION.length; i++ ){ %>
                                                        <OPTION value="<%=NegConstantes.TIPO_DE_AUTORIZACION[i]%>" <%if (NegConstantes.TIPO_DE_AUTORIZACION[i]== objUsuarioAux.getNivel_autorizacion()) {%> selected <%}%>><%=NegConstantes.TIPO_DE_AUTORIZACION[i]%></OPTION>
                                                        <%}%>
                                                    </SELECT>
                                                </TD>
				</TR>
                                <%}%>
				<TR>
					<TD CLASS="texto"> </TD>
					<TD ALIGN="RIGHT">
						<A HREF="javascript:document.modificar.submit();"><img src="../imagenes/botonModificar.gif" border="0" /></A>&nbsp;&nbsp;&nbsp;&nbsp;
						<A HREF="administracionUsuarios3.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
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

	if(nombre == null) nombre="";
	if(login == null) login="";
	if(direccionCorreo == null) direccionCorreo="";
	if(telefono == null) telefono="";
	if(mensaje == null) mensaje="";

%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR CLIENTE A</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD=POST ACTION="modificarUsuarioAceptado3.jsp?idUsuario=<%=idUsuario%>" name="modificar">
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
					<TD CLASS="campo">Tel&eacute;fono:</TD>
					<TD><input name="telefono" type="text" size="25" value="<%=telefono%>"></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Tipo:</TD>
					<TD>Superusuario<input name="tipo" type="hidden" value="3"></TD>
				</TR>
				<TR>
					<TD CLASS="texto"> </TD>
					<TD ALIGN="RIGHT">
						<A HREF="javascript:document.modificar.submit();"><img src="../imagenes/botonModificar.gif" border="0" /></A>&nbsp;&nbsp;&nbsp;&nbsp;
						<A HREF="administracionUsuarios3.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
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
