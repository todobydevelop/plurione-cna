<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp" %>
<%
	int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
	ObjUsuario objUsuarioAux = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(idUsuario);
	Hashtable permisosAux = new sis.ejb.AccesoEJB().inicializaEjbPermisos().buscaPermisos(idUsuario);
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR CLIENTE B</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<FORM METHOD=POST ACTION="modificarPermisosConfirmado4.jsp?idUsuario=<%=idUsuario%>">
			<CENTER>
				<TABLE>
				<TR><TD CLASS="Titulos" colspan="2">Permisos del Usuario: <%=objUsuarioAux.getNombre()%></TD></TR>
				<TR><TD CLASS="Titulos"><input name="101" type="checkbox" id="1" value="1" <%if(permisosAux.get("101") != null){%>checked<%}%>>REPORTES</TD></TR>
				<TR><TD CLASS="Titulos"><input name="106" type="checkbox" id="6" value="1" <%if(permisosAux.get("106") != null){%>checked<%}%>>DATOS PERSONALES</TD></TR>
				<TR><TD CLASS="Titulos"><CENTER><input type="image" src="../imagenes/botonModificar.gif" VALUE="Modificar" onclick="submit"/></CENTER></TD></TR>
				</TABLE>
			</CENTER>
			</FORM>
			<BR>

		</TD>
	</TR>
</TABLE>
</CENTER>


<%@ include file="../operacion/base.jsp" %>
