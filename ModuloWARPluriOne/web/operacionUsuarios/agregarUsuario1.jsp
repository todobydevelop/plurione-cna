<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp"%>
<%
	Vector ejecutivosCuenta = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuarios(2);
	ObjUsuario objUsuario2 = null;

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

	if(!login.equals("")){
		objUsuario2 = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuarioMonex(login);
		direccionCorreo = objUsuario2.getDireccionCorreo();
		telefono = objUsuario2.getTelefono();
	}

%>
<script src='/com/monex/comun/bibliotecas/bManejoVentana.js'></script>
<script language="javascript">
<!--
function validaPagina(){
		document.frmAgregarUsuario.method="POST";
		document.frmAgregarUsuario.action="agregarUsuarioConfirmado1.jsp";
		document.frmAgregarUsuario.submit();
}
-->
</script>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR SUPER USUARIO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<FORM NAME = "frmAgregarUsuario" METHOD="POST" ACTION="agregarUsuario1.jsp">
				<CENTER>
				<TABLE>
					<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensaje%></TD>
					</TR>
					<a href="javascript:" onClick="MM_openBrWindow('/com/monex/aplic/admon/catalogo/seguro/Catalogo?Catalogo=58&CveEntidad=MONEX&NomEntidad=MONEX%20GRUPO%20FINANCIERO&IdAplicacion=98&NomAplicacion=FONDO%20DE%20AHORRO%20MONEX&Ventana=Si','usuarios','status=yes,scrollbars=yes,resizable=yes,width=700,height=400')">Buscar Usuario</a>
					<input type="hidden" name="password" value="NO REQUERIDO">
					<TR>
						<TD CLASS="campo">Nombre:</TD>
						<TD><input name="nombre" type="text" size="50" value="<%=nombre%>" readonly="readonly"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Login:</TD>
						<TD><input name="login" type="text" size="50" value="<%=login%>" readonly="readonly"></TD>
					</TR>
					<TR>
                        <TD CLASS="campo" colspan="2"><a href="#" onClick="submit()"><img src="../imagenes/botonActualizar.gif" border="0" /></a></TD>
					</TR>

					<TR>
						<TD CLASS="campo">Correo Electr&oacute;nico:</TD>
						<TD><input name="direccionCorreo" type="text" size="50" value="<%=direccionCorreo%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Tel&eacute;fono:</TD>
						<TD><input name="telefono" type="text" size="20" value="<%=telefono%>"></TD>
					  </TR>
					<TR>
						<TD CLASS="campo">Tipo:</TD>
						<TD>Superusuario<input name="tipo" type="hidden" value="1"></TD>
					 </TR>
                     <TR>
						<TD COLSPAN="2">&nbsp;</TD>
					 </TR>
					<TR>
						<TD colspan="2" ALIGN="center">
                            <a href="#" onClick="validaPagina()"><img src="../imagenes/botonAgregar.gif" border="0" /> </a>
                            &nbsp;&nbsp;
							<A HREF="administracionUsuarios1.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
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

<%@ include file="../operacion/base.jsp" %>

