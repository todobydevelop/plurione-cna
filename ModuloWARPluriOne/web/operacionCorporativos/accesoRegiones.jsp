<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>
<%
int idGrupoT = Integer.parseInt(request.getParameter("idGrupoT"));
int planT = new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtenerPlanDeUnGrupo(idGrupoT);

Hashtable resultado = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().obtenerUsuariosPorRegion(idGrupoT);

Set set = resultado.keySet();
Iterator itr = set.iterator();
%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Accesos Region y Sucursal</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="80%" id="AutoNumber1">
                <%
                String key = "";
                if(!set.isEmpty()){
                %>
                <tr>
                    <td class="texto"><b>Nombre Regiones</b></td>
                    <td class="texto"><b>Login</b></td>
                    <td class="texto"><b>Password</b></td>
                </tr>
                <tr><td class="texto">&nbsp;</td></tr>
                <%
                while (itr.hasNext()){
                    key = (String)itr.next();
                    ObjClasificacion oc = (ObjClasificacion)resultado.get(key) ;
                %>
                <tr>
                    <td class="texto"><%=key%></td>
                    <td class="texto"><%if(oc.getLogin()!=null){%><%=oc.getLogin()%><%}else{%>Aun sin generar<%}%></td>
                    <td class="texto"><%if(oc.getPassword()!=null){%><%=oc.getPassword()%><%}else{%>Aun sin generar<%}%></td>
                </tr>
                <%}%>
                <tr><td class="texto">&nbsp;</td></tr>
                <tr>
                    <td colspan="3"><center><a href="crearUsuarios.jsp?idGrupoT=<%=idGrupoT%>&planT=<%=planT%>"><img src="../imagenes/botonAgregar.gif" border="0" alt=""/></a> En caso de nuevas Regiones-Sucursal</center></td>
		</tr>
                <%}else{%>
                <tr><td class="texto">No se han creado los accesos aún...</td></tr>
		<tr>
                    <td>&nbsp;</td>
                    <td colspan="4"><center><a href="crearUsuarios.jsp?idGrupoT=<%=idGrupoT%>&planT=<%=planT%>"><img src="../imagenes/botonAgregar.gif" border="0" alt=""/></a></center></td>
		</tr>
                <%}%>
            </table>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>