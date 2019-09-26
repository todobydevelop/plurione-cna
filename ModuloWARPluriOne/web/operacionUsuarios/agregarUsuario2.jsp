<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<%@ include file="../operacion/menu.jsp"%>
<%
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

%>
<script language="javascript">
<!--
function validaPagina(){
		document.frmAgregarUsuario.method="POST";
		document.frmAgregarUsuario.action="agregarUsuarioConfirmado2.jsp";
		document.frmAgregarUsuario.submit();
}
-->
</script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR EJECUTIVO DE CUENTA</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<FORM NAME = "frmAgregarUsuario" METHOD="POST" ACTION="agregarUsuario2.jsp">
				<CENTER>
				<TABLE>
					<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensaje%></TD>
					</TR>
					<input type="hidden" name="password" value="NO REQUERIDO">
					<TR>
						<TD CLASS="campo">Nombre:</TD>
						<TD><input name="nombre" type="text" size="50" value="" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Login:</TD>
						<TD><input name="login" type="text" size="50" value="" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.USUARIO%>"></TD>
					</TR>		
					<TR>
						<TD CLASS="campo">Correo Electr&oacute;nico:</TD>
						<TD><input name="direccionCorreo" type="text" size="50" value="" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CORREO_ELECTRONICO%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Tel&eacute;fono</TD>
						<TD><input name="telefono" type="text" size="20" value="" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.TELEFONO%>"></TD>
					  </TR>
					<TR>
						<TD CLASS="campo">Tipo</TD>
						<TD CLASS="instruccion">Ejecutivo de Cuenta<input name="tipo" type="hidden" value="2"></TD>
					 </TR>
					 <TR>
						<TD COLSPAN="2">&nbsp;</TD>
					 </TR>
					<TR>
						<TD colspan="2" ALIGN="center">
                            <a href="#" onClick="validaPagina()"><img src="../imagenes/botonAgregar.gif" border="0" /></a>
							&nbsp;&nbsp;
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

<%@ include file="../operacion/base.jsp" %>
