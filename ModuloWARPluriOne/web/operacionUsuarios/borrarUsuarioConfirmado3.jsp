<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp"%>
<%
	String idUsuario = request.getParameter("idUsuario");
    ObjUsuario objUsuarioAux = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(Integer.valueOf(idUsuario).intValue());
%>
<SCRIPT type="text/javascript">
    function enviarForm(){
        document.eliminar.submit();
    }
</script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CONFIRMACION DE ELIMINAR USUARIO </B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
                        <FORM METHOD="POST" ACTION="borrarUsuario3.jsp" name="eliminar">
				<CENTER>
					<TABLE width="80%">
					<TR>
						<TD CLASS="instruccion" colspan="2">&iquest;Está seguro de eliminar a este usuario?</TD>
					</TR>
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
						<input name="idUsuario" type="hidden" value="<%=idUsuario%>">
					</TR>
					<BR>
					<TR>
						<TD ALIGN="CENTER" colspan="2">
                                                    <a href="#" onClick="javascript:enviarForm();"><img src="../imagenes/botonEliminar.gif" border="0"/>&nbsp;&nbsp;
							<A HREF="administracionUsuarios3.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
						</TD>
					</TR>
					</TABLE>
				</CENTER>
			</FORM>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>

