<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objUsuario != null){
	String idPrestamo = request.getParameter("idPrestamo");
	String nombre = request.getParameter("nombre");

%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CONFIRMACION ELIMINAR PRESTAMO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE>
				<FORM method="POST" action="eliminarPrestamoConfirmado.jsp?idPrestamo=<%=idPrestamo%>">
					<TR>
						<TD colspan="2" class="texto" bgcolor="#FF0000" align="center"><font color="white"><strong>Está seguro que desea eliminar el préstamo de: <%=nombre%></strong></font></TD>
					</TR>
					<TR>
						<TD><INPUT type="image"  src="../imagenes/botonEliminar.gif" name="eliminar" onclick="submit"></TD>
							<TD><A HREF="../operacionPrestamos/solicitudesPaticipantes.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
					</TR>
				</FORM>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
<%}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%}%>
