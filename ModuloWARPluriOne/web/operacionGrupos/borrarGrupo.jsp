<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objUsuario != null){
	String idGrupo = request.getParameter("idGrupo");
	ObjGrupo grupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(idGrupo));
    String mensaje = request.getParameter("mensaje");
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CONFIRMACION ELIMINAR GRUPO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<P class="texto">Grupo a eliminar: <%=grupo.getNombre()%></P>
			<TABLE>
                <FORM method="POST" action="borrarGrupoConfirmado.jsp?idGrupo=<%=idGrupo%>">
                    <%if(mensaje!=null) {%>
                    <TR>
                      <TD colspan="2" class="texto" bgcolor="#FF0000" align="center"><font color="white"><strong><%=mensaje%></strong></font></TD>
                    </TR>
                    <%}%>
                    <TR>
                       <TD class="texto">Password: </TD>
                       <TD><INPUT type="password" name="pswborrado"/></TD>
                    </TR>
	  			    <TR>
						<TD><INPUT type="image"  src="../imagenes/botonEliminar.gif" name="eliminar" onclick="submit"></TD>
						<TD><A HREF="../operacionGrupos/listaGrupos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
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
