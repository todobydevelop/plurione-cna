<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
	String plan = request.getParameter("plan");
	if(plan.equals("1"))request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "../participantes/menuCajadeAhorroParticipante.swf");
%>
<%@ include file="../participantes/menu.jsp" %>
<%
	if(objParticipante!=null){
	double montoAhorrado = (new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipanteFA(objParticipante.getIdParticipante(),objParticipante.getIdGrupo())).getSaldo();
	boolean entro = false;
	Hashtable resultados = null;

	double salarioBruto = 0.0, salarioNeto = 0.0, prestamoSolicitado = 0.0;

	if(request.getParameter("entro")!=null){
		entro = true;
		if(request.getParameter("salarioBruto")!=null)salarioBruto=Double.parseDouble(request.getParameter("salarioBruto"));
		if(request.getParameter("salarioNeto")!=null)salarioNeto=Double.parseDouble(request.getParameter("salarioNeto"));
		if(request.getParameter("prestamoSolicitado")!=null)prestamoSolicitado=Double.parseDouble(request.getParameter("prestamoSolicitado"));
		resultados = new NegCalculadora().obtenInfoPrestamo(salarioBruto,salarioNeto,montoAhorrado,prestamoSolicitado,objParticipante.getIdGrupo(),plan);
	}
%>
<form action="calculadoraFA.jsp" name="calculadoraFA">
<table width="400" border="1" align="center">
	<tr>
		<input type="hidden" name="entro" value="true"/>
		<input type="hidden" name="plan" value="<%=plan%>"/>
		<td width="200">&nbsp;</td>
		<td width="200" class="texto">$ Cantidad</td>
	</tr>
	<tr>
		<td class="texto">Monto Ahorrado</td>
		<td><input type="text" name="montoAhorrado" value="<%=montoAhorrado%>"/></td>
	</tr>
	<tr>
		<td class="texto">Salario Semanal Neto</td>
		<td><input type="text" name="salarioNeto"/></td>
	</tr>
	<tr>
		<td class="texto">Ingreso Semanal Bruto</td>
		<td><input type="text" name="salarioBruto"/></td>
	</tr>
	<tr>
		<td class="texto">Prestamo Solicitado</td>
		<td><input type="text" name="prestamoSolicitado"/></td>
	</tr>
	<tr>
		<TD ALIGN="CENTER" colspan="2">
			<A HREF="javascript:document.calculadoraFA.submit();"><img src="../imagenes/botonRevisar.gif" border="0" alt=""/></A>
		</TD>
	</tr>
</table>
</form>
<%if(entro){%>
<table width="400" border="1" align="center">
	<tr>
		<td width="200" class="texto">Prestamo:</td>
		<td width="200" class="texto"><%=Double.parseDouble((String)resultados.get("maximoPermitido"))%></td>
	</tr>
	<tr>
		<td width="200" class="texto">N&uacute;mero de pagos</td>
		<td width="200" class="texto"><%=Double.parseDouble((String)resultados.get("numeroPagos"))%></td>
	</tr>
	<tr>
		<td width="200" class="texto">Monto por pago</td>
		<td width="200" class="texto"><%=Double.parseDouble((String)resultados.get("pagosDe"))%></td>
	</tr>
</table>
<%}}else{
	response.sendRedirect("../clientes/entradaUsuario.jsp");
	%>
<%}%>
<%@ include file="../participantes/base.jsp" %>
