<%@page contentType="text/html;charset=utf-8" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<% request.setAttribute("swf", "../operacionUsuarios/menuUsuariosFA.swf"); %>
<%@ include file="../operacion/menu.jsp" %>
<%
	int idUsuario = Integer.parseInt(request.getParameter("idUsuario"));
	ObjUsuario objUsuarioAux = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(idUsuario);
	Hashtable permisosAux = new sis.ejb.AccesoEJB().inicializaEjbPermisos().buscaPermisos(idUsuario);
        Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
%>

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR CLIENTE A</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<FORM METHOD=POST ACTION="modificarPermisosConfirmado3.jsp?idUsuario=<%=idUsuario%>">
			<CENTER>
				<TABLE>
				<TR><TD CLASS="Titulos" colspan="2">Permisos del Usuario: <%=objUsuarioAux.getNombre()%></TD></TR>
				<TR><TD CLASS="Titulos"><input name="108" type="checkbox" id="8" value="1" <%if(permisosAux.get("108") != null){%>checked<%}%>>REPORTES</TD></TR>
                               <TR><TD CLASS="Titulos"><input name="110" type="checkbox" id="10" value="1" <%if(permisosAux.get("110") != null){%>checked<%}%>>REPORTE DE LOGIN Y PASSWORD</TD></TR>
                                <TR><TD CLASS="Titulos"><input name="111" type="checkbox" id="11" value="1" <%if(permisosAux.get("111") != null){%>checked<%}%>>RESUMEN DE ESTADO DE CUENTA</TD></TR>
                                <TR><TD CLASS="Titulos"><input name="112" type="checkbox" id="12" value="1" <%if(permisosAux.get("112") != null){%>checked<%}%>>ESTADO DE CUENTA</TD></TR>
                                <TR><TD CLASS="Titulos"><input name="113" type="checkbox" id="13" value="1" <%if(permisosAux.get("113") != null){%>checked<%}%>>DETALLE DE MOVIMIENTOS</TD></TR>
                                <TR><TD CLASS="Titulos"><input name="114" type="checkbox" id="14" value="1" <%if(permisosAux.get("114") != null){%>checked<%}%>>REPORTE DE SOLICITUDES DE RETIROS</TD></TR>
                                <TR><TD CLASS="Titulos"><input name="115" type="checkbox" id="15" value="1" <%if(permisosAux.get("115") != null){%>checked<%}%>>REPORTE DE PRESTAMOS</TD></TR>
                                <TR><TD CLASS="Titulos"><input name="116" type="checkbox" id="16" value="1" <%if(permisosAux.get("116") != null){%>checked<%}%>>REPORTE DE SOLICITUDES DE PRESTAMOS</TD></TR>
                                <TR><TD CLASS="Titulos"><input name="117" type="checkbox" id="17" value="1" <%if(permisosAux.get("117") != null){%>checked<%}%>>REPORTE DE PRESTAMOS CON ID</TD></TR>
                                <TR><TD CLASS="Titulos"><input name="118" type="checkbox" id="18" value="1" <%if(permisosAux.get("118") != null){%>checked<%}%>>REPORTES INDIVIDUALES</TD></TR>
				<TR><TD CLASS="Titulos"><input name="119" type="checkbox" id="19" value="1" <%if(permisosAux.get("119") != null){%>checked<%}%>>USUARIOS</TD></TR>
				<TR><TD CLASS="Titulos"><input name="106" type="checkbox" id="6" value="1" <%if(permisosAux.get("106") != null){%>checked<%}%>>DATOS PERSONALES</TD></TR>
                                <%--TR><TD CLASS="Titulos"><input name="109" type="checkbox" id="9" value="1" <%if(permisosAux.get("109") != null){%>checked<%}%>>APORTACIÓN</TD></TR--%> 
                                 <TR><TD CLASS="Titulos"><input name="120" type="checkbox" id="20" value="1" <%if(permisosAux.get("120") != null){%>checked<%}%>>APLICAR FILTROS DE CLASIFICACIÓN</TD></TR>
                                  <TR><TD CLASS="Titulos"><input name="121" type="checkbox" id="21" value="1" <%if(permisosAux.get("121") != null){%>checked<%}%>>PROCESO DE DISPERSIÓN</TD></TR>
                                
				<%if (objUsuarioAux.getTipo() == 1){%>
					<TR><TD CLASS="Titulos"><input name="107" type="checkbox" id="7" value="1" <%if(permisosAux.get("107") != null){%>checked<%}%>>BITACORA</TD></TR>
				<%}%>
                                <TR><TD>&nbsp;&nbsp;</TD></TR>
                                <%if(plan.equals("1") || plan.equals("3")){  
                                    if(((String)parametros.get("254")).equals("Si")){
                                %>
                                    <TR><TD CLASS="Titulos" colspan="2">Sección de operación</TD></TR>
                                    <TR><TD CLASS="Titulos"><input name="<%=NegConstantes.SolicitudPrestamos.PRESTAMOS%>" type="checkbox" id="1" value="1" <%if(permisosAux.get("108") != null){%>checked<%}%>>PRÉSTAMOS</TD></TR>
                                    <TR><TD>&nbsp;&nbsp;</TD></TR>
                                <% }
                                } %>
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
