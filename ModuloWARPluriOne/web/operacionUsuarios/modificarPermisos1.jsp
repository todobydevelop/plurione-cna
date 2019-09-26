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
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR SUPERUSUARIO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<FORM METHOD=POST ACTION="modificarPermisosConfirmado1.jsp?idUsuario=<%=idUsuario%>">
			<CENTER>
				<TABLE>
				<TR><TD colspan="2">Permisos del Usuario: <%=objUsuarioAux.getNombre()%></TD></TR>
				<TR><TD><input name="1" type="checkbox" id="1" value="1" <%if(permisosAux.get("1") != null){%>checked<%}%>>EMPRESAS</TD></TR>
				<TR><TD><input name="2" type="checkbox" id="2" value="1" <%if(permisosAux.get("2") != null){%>checked<%}%>>OPERACION</TD></TR>
				<TR><TD><input name="3" type="checkbox" id="3" value="1" <%if(permisosAux.get("3") != null){%>checked<%}%>>REGLAS</TD></TR>
				<TR><TD><input name="4" type="checkbox" id="4" value="1" <%if(permisosAux.get("4") != null){%>checked<%}%>>FONDOS</TD></TR>
				<TR><TD><input name="5" type="checkbox" id="5" value="1" <%if(permisosAux.get("5") != null){%>checked<%}%>>USUARIOS</TD></TR>
				<TR><TD><input name="6" type="checkbox" id="6" value="1" <%if(permisosAux.get("6") != null){%>checked<%}%>>DATOS PERSONALES</TD></TR>
				<TR><TD><input name="7" type="checkbox" id="7" value="1" <%if(permisosAux.get("7") != null){%>checked<%}%>>BITACORA</TD></TR>
				<TR><TD><CENTER><input type="submit" VALUE="Modificar"/></CENTER></TD></TR>
				</TABLE>
			</CENTER>
			</FORM>
			<BR>

		</TD>
	</TR>
</TABLE>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
