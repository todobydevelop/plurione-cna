<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String tipo = request.getParameter("tipo");
int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaIdCuentaPorClave("999999999",objGrupo.getIdGrupo(),"1");
double monto = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoCuentaPorTipo(idCuenta,Integer.parseInt(tipo));
String texto = "";

if(tipo.equals("1026")){
	texto = "EJERCICIOS ANTERIORES";
}else{
	texto = "GOB. FED. 0.25 SN1";
}

%>
<BR><BR>
<CENTER>
<form name="consultaPartEmpr" action="modificaPartEmpr.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>FONDO CAPITALIZABLE</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" align="center" bordercolor="#111111" width="80%">
					<tr>
						<td class="texto" align="center"><a href="modificaPartEmpr.jsp?tipo=<%=tipo%>"><%=texto%></a></td>
						<input type="hidden" name="tipo" value="<%=tipo%>">
 					</tr>
					<tr>
						<td class="texto" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(monto)%></td>
					</tr>
					<tr>
						<td align="center"><BR><input type="image" src="../imagenes/botonModificar.gif" onclick="submit()"><A HREF="consultaFondoCapitalizable.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></td>
					</tr>
				</table>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
