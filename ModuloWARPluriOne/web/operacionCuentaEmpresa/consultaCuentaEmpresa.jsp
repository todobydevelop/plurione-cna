<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
int tipoCuentaEmpresa = Integer.parseInt(request.getParameter("idTipoCuenta"));
double monto = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(),tipoCuentaEmpresa);

String nombre ="";
if(tipoCuentaEmpresa == 1)nombre = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(),156);
else if(tipoCuentaEmpresa == 2)nombre = "Intereses por repartir al Final de Fondo";
else if(tipoCuentaEmpresa == 5)nombre = "Premio al Ahorro";
%>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
<%if(tipoCuentaEmpresa==5){%>
<form name="consultaCuentaEmpresa" action="repartirPremioAlAhorro.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CUENTA EMPRESA - <%=nombre%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<input type="hidden" name="idTipoCuenta" value="<%=tipoCuentaEmpresa%>">
				<input type="hidden" name="monto" value="<%=monto%>">
				<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" align="center" bordercolor="#111111" width="80%">
					<tr>
						<td align="center" colspan="2">
							<INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date())%>" name="fecha">
								<SCRIPT type=""> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, consultaCuentaEmpresa.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</SCRIPT>
						</td>
					</tr>
					<tr>
						<td class="texto" align="center"> Actualmente : <%=HerramientasFormato.formatoNumero(monto)%></td>
						<TD align="left"><a href="#" onclick="submit()">Repartir</a></TD>
					</tr>
					<tr>
						<td align="center" colspan="2"><BR><input type="image" src="../imagenes/botonModificar.gif" onclick="submit()">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<A HREF="listaCuentasEmpresa.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></td>
					</tr>
				</table>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%}else{%>
<form name="consultaCuentaEmpresa" action="modificarCuentaEmpresa.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CUENTA EMPRESA - <%=nombre%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
				<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" align="center" bordercolor="#111111" width="80%">
				<tr>
					<td class="texto" align="center"> Actualmente : <%=HerramientasFormato.formatoNumero(monto)%></td>
					<input type="hidden" name="idTipoCuenta" value="<%=tipoCuentaEmpresa%>">
				</tr>
				<tr>
					<td align="center"><BR><input type="image" src="../imagenes/botonModificar.gif" onclick="submit()"><A HREF="listaCuentasEmpresa.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></td>
				</tr>
				</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
<%}%>
<%@ include file="../operacion/base.jsp" %>
