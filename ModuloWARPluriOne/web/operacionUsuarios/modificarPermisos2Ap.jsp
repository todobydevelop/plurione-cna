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
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR EJECUTIVO DE CUENTA</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<FORM METHOD=POST ACTION="modificarPermisosConfirmado2.jsp?idUsuario=<%=idUsuario%>">
			<CENTER>
				<TABLE>
				<TR><TD CLASS="Titulos" colspan="2">Permisos del Usuario: <%=objUsuarioAux.getNombre()%></TD></TR>
				<TR><TD CLASS="Titulos"><input name="1" type="checkbox" id="1" value="1" <%if(permisosAux.get("1") != null){%>checked<%}%>>EMPRESAS</TD></TR>
				<TR><TD CLASS="Titulos"><input name="2" type="checkbox" id="2" value="1" <%if(permisosAux.get("2") != null){%>checked<%}%>>OPERACION</TD></TR>
				<TR><TD CLASS="Titulos"><input name="3" type="checkbox" id="3" value="1" <%if(permisosAux.get("3") != null){%>checked<%}%>>INDICES</TD></TR>
				<TR><TD CLASS="Titulos"><input name="10" type="checkbox" id="10" value="1" <%if(permisosAux.get("10") != null){%>checked<%}%>>REGLAS</TD></TR>
				<TR><TD CLASS="Titulos"><input name="4" type="checkbox" id="4" value="1" <%if(permisosAux.get("4") != null){%>checked<%}%>>FONDOS</TD></TR>
				<TR><TD CLASS="Titulos"><input name="6" type="checkbox" id="6" value="1" <%if(permisosAux.get("6") != null){%>checked<%}%>>DATOS PERSONALES</TD></TR>
				<TR><TD CLASS="Titulos"><input name="9" type="checkbox" id="9" value="1" <%if(permisosAux.get("9") != null){%>checked<%}%>>REPORTES</TD></TR>
				<TR><TD CLASS="Titulos"><input name="12" type="checkbox" id="12" value="1" <%if(permisosAux.get("12") != null){%>checked<%}%>>USUARIOS</TD></TR>
				<TR><TD><CENTER><input type="image" src="../imagenes/botonModificar.gif" VALUE="Modificar" onclick="submit"/></CENTER></TD></TR>
				</TABLE>
			</CENTER>
			</FORM>
			<BR>

		</TD>
	</TR>
</TABLE>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
