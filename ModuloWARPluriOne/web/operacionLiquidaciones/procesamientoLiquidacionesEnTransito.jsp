<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*, java.text.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	Date fecha = new Date();
	HerramientasFecha herramientasFecha = new HerramientasFecha();
	String lista[] = request.getParameterValues("lista");
	if(lista==null){
%>
<jsp:forward page="../operacionLiquidaciones/liquidacion.jsp"></jsp:forward>
<%}else{%>
  
<BR><BR>
<CENTER>
<form name="listaMovimientos" method="post" action="../operacionLiquidaciones/confirmaListaParticipantesLiquidacionesEnTransito.jsp">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MOVIMIENTOS EN TRANSITO (Confirmación de Movimientos)</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
			</TR>
                      
			<%
			for (int i=0; i<lista.length; i++){
			%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=request.getParameter("clave"+lista[i])%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=request.getParameter("nombre"+lista[i])%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=request.getParameter("fecha"+lista[i])%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><b><%=request.getParameter("monto"+lista[i])%></b></TD>
					<input type="hidden" name="numeroParticipantes" value="<%=lista.length%>">
					<input type="hidden" name="idCuenta<%=i%>" value="<%=request.getParameter("idCuenta"+lista[i])%>">
					<input type="hidden" name="nombreParticipante<%=i%>" value="<%=request.getParameter("nombre"+lista[i])%>">
				</TR>
			<%}%>
				<TR><TD colspan="5" align="right">&nbsp;</TD></TR>

			</TABLE>
			<input type="image" src="../imagenes/botonAplicar.gif" border="0" alt="" />
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
