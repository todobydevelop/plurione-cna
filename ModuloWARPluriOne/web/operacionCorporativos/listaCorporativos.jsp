<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>

<%@ include file="../operacion/menu.jsp" %>
<%
        //int anio = Integer.parseInt((String)request.getParameter("anio"));
	Vector corporativos = new sis.ejb.AccesoEJB().inicializaEjbCorporativos().obtenCorporativos();
%>
<script languaje="javascript">
function ConfirmarBorrado(form, idCorporativo)
{
borrar = window.confirm('Se va a eliminar un corporativo!!!. Esta seguro????');
(borrar)?window.location="eliminarCorporativo.jsp?idCorporativo="+idCorporativo:'return false';
}
</script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CORPORATIVOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="80%" id="AutoNumber1">
                                <!--
                                <form name="listaCorporativos" method="POST" action="listaCorporativos.jsp">
                                <tr>
                                    <td class="texto" colspan="7" align="center"><b>Nombre Corporativo</b></td>
				</tr>
                                </form>
                                -->
                                <tr>
					<td class="texto"><b>Nombre Corporativo</b></td>
                                        <td class="texto" align="center"><b>Grupos</b></td>
                                        <td class="texto" align="center"><b>Login</b></td>
                                        <td class="texto" align="center"><b>Password</b></td>
                                        <td class="texto" align="center" colspan="2"><b>Accesos Clientes - Region y Sucursal-</b></td>
                                        <td>&nbsp;</td>
					<td>&nbsp;</td>
				</tr>
				<%if(corporativos.size()>0){
					for(int i=0;i<corporativos.size();i++){
						ObjCorporativo objCorporativo = (ObjCorporativo)corporativos.elementAt(i);
                                                ObjUsuario objUsuarioT = (ObjUsuario)objCorporativo.getObjUsuario();
				%>
				<tr>
					<td class="texto"><%=objCorporativo.getNombre()%></td>
                                        <td align="center"><a href="modificarMiembrosCorporativo.jsp?idCorporativo=<%=objCorporativo.getIdCorporativo()%>">ver</a></td>
                                        <%if(objUsuarioT!=null){%>
                                        <td class="texto" align="center"><%=objUsuarioT.getLogin()%></td>
                                        <td class="texto" align="center"><%=objUsuarioT.getPassword()%></td>
                                        <%}else{%>
                                        <td class="texto">&nbsp;</td>
                                        <td class="texto">&nbsp;</td>
                                        <%}%>
                                        <td align="center" colspan="2"><a href="listaEmpDeCorporativo.jsp?idCorporativo=<%=objCorporativo.getIdCorporativo()%>">ver</a></td>
					<td><a href="modificarCorporativo.jsp?idCorporativo=<%=objCorporativo.getIdCorporativo()%>"><img src="../imagenes/botonModificar.gif" border="0" alt=""/></a></td>
					<td><a href="#" onClick="ConfirmarBorrado(this.form, <%=objCorporativo.getIdCorporativo()%>)"><img src="../imagenes/botonEliminar.gif" border="0" alt=""/></a></td>
				</tr>
                                <%}%>
                                <tr>
					<td>&nbsp;</td>
					<td>&nbsp;</td>
					<td><a href="agregarCorporativo.jsp"><img src="../imagenes/botonAgregar.gif" border="0" alt=""/></a></td>
				</tr>
				</table>
				<%}else{%>
				<tr><td class="texto">No se han creado corporativos aún...</td></tr>
				<tr>
					<td>&nbsp;</td>
					<td colspan="4"><center><a href="agregarCorporativo.jsp"><img src="../imagenes/botonAgregar.gif" border="0" alt=""/></a></center></td>
				</tr>
				</table>
				<%}%>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
