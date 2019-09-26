<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*, java.util.*,java.text.*"%>
<%@ include file="../operacion/menu.jsp" %>
<%
if(objGrupo != null){
	ObjFondo objFondo;
	Vector fondos = new sis.ejb.AccesoEJB().inicializaEjbFondos().obtenFondos(objGrupo.getIdGrupo(),plan);
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>FONDOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<table border="0" cellpadding="0" cellspacing="0" width="80%">
				<%if(fondos.size()>0){
					for(int i=0;i<fondos.size();i++){
						objFondo = (ObjFondo)fondos.elementAt(i);
				%>
				<tr>
					<td class="texto"><%=objFondo.getDetalleFondo()%></td>
					<td><a href="modificarFondo.jsp?idFondo=<%=objFondo.getIdFondo()+"&detalleFondo="+objFondo.getDetalleFondo()%>"><img src="../imagenes/botonModificar.gif" border="0" /></a></td>
					<td><a href="eliminarFondo.jsp?idFondo=<%=objFondo.getIdFondo()+"&detalleFondo="+objFondo.getDetalleFondo()%>"><img src="../imagenes/botonEliminar.gif" border="0" /></a></td>
				</tr>
				<%}%>
				<tr>
					<td>&nbsp;</td>
					<td><a href="agregarFondo.jsp"><img src="../imagenes/botonAgregar.gif" border="0" /></a></td>
					<td>&nbsp;</td>
				</tr>
				<tr>
					<td><a href="asignarMovimientosAFondo.jsp">Asignar Movimientos</a></td>
					<td>&nbsp;</td>
					<td>&nbsp;</td>
				</tr>
				<%}else{%>
				<tr><td colspan="2" class="texto">No se han dado de alta fondos aún...</td></tr>
				<tr>
					<td>&nbsp;</td>
					<td><center><a href="agregarFondo.jsp"><img src="../imagenes/botonAgregar.gif" border="0"/></a></center></td>
				</tr>
				<%}%>
				</table>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}else{%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>FONDOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No ha escogido un cliente</TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
