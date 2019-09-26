<%-- 
    Archivo   : agregarUsuario2Ap
    Creado el : 9/09/2013, 01:53:36 PM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp"%>
<%
	ObjUsuario objUsuario2 = null;

	String nombre = request.getParameter("nombre");
	String login = request.getParameter("login");
	String direccionCorreo = request.getParameter("direccionCorreo");
	String telefono = request.getParameter("telefono");
	String mensaje = request.getParameter("mensaje");
        String claveA = request.getParameter("claveA")==null?"":request.getParameter("claveA");
	if(nombre == null) nombre="";
	if(login == null) login="";
	if(direccionCorreo == null) direccionCorreo="";
	if(telefono == null) telefono="";
	if(mensaje == null) mensaje="";

%>
<script src='/com/monex/comun/bibliotecas/bManejoVentana.js'></script>
<script language="javascript">
<!--
function validaPagina(){
		document.frmAgregarUsuarioAp.method="POST";
		document.frmAgregarUsuarioAp.action="agregarUsuarioConfirmado2Ap.jsp";
		document.frmAgregarUsuarioAp.submit();
}
-->
</script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR EJECUTIVO DE CUENTA AP</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<FORM NAME = "frmAgregarUsuarioAp" METHOD="POST" ACTION="agregarUsuario2Ap.jsp">
				<CENTER>
				<TABLE>
					<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensaje%></TD>
					</TR>
					<input type="hidden" name="password" value="NO REQUERIDO">
					<TR>
						<TD CLASS="campo">Nombre:</TD>
						<TD><input name="nombre" type="text" size="50" value="<%=nombre%>" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.NOMBRE%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Login:</TD>
						<TD><input name="login" type="text" size="50" value="<%=login%>" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.USUARIO%>"></TD>
					</TR>
					<TR>
					</TR>
					<TR>
						<TD CLASS="campo">Correo Electr&oacute;nico:</TD>
						<TD><input name="direccionCorreo" type="text" size="50" value="<%=direccionCorreo%>" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.CONTRASENIA%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Tel&eacute;fono</TD>
						<TD><input name="telefono" type="text" size="20" value="<%=telefono%>" maxlength="<%=sis.neg.NegConstantes.LongitudesCampos.TELEFONO%>"></TD>
					  </TR>
                                        <TR>
                                            <TD CLASS="campo">Clave Aprobación:</TD>
                                            <TD><input name="claveA" type="text" size="25" value=""></TD>
                                        </TR>
					<TR>
						<TD CLASS="campo">Tipo</TD>
						<TD CLASS="instruccion">Ejecutivo de Cuenta AP<input name="tipo" type="hidden" value="<%=sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA_AP%>"></TD>
					 </TR>
					 <TR>
						<TD COLSPAN="2">&nbsp;</TD>
					 </TR>
					<TR>
						<TD colspan="2" ALIGN="center">
                            <a href="#" onClick="validaPagina()"><img src="../imagenes/botonAgregar.gif" border="0" /></a>
							&nbsp;&nbsp;
                            <A HREF="administracionUsuarios2Ap.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A>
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