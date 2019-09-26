<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%if(objGrupo!=null){

	String mensajeParametros = "";
	mensajeParametros = new NegParametros().modificaGrupoSeccionLiquidacionesDelFondo(objGrupo.getIdGrupo(),request.getParameter("descontarComision"),request.getParameter("mecanicaLiquidacion"),request.getParameter("comisionLiquidaciones"),request.getParameter("reingresos"),request.getParameter("cobrarInteresesAntesFinFondo"),request.getParameter("cobrarInteresesDespuesFinFondo"),request.getParameter("montoComision"),request.getParameter("sobranteLiquidacion"));
	%>
<%if(mensajeParametros == null){
String descripcion="descontarComision:"+request.getParameter("descontarComision")+", mecanicaLiquidacion:"+request.getParameter("mecanicaLiquidacion")+", comisionLiquidaciones:"+request.getParameter("comisionLiquidaciones")+request.getParameter("reingresos")+request.getParameter("cobrarInteresesAntesFinFondo")+request.getParameter("cobrarInteresesDespuesFinFondo");
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),79,1,-999, new Date().getTime(),-999,descripcion, new Date().getTime(), new Date().getTime(),plan); //Tipo de mov. 79 Reglas. Modificación de Reglas de las Liquidaciones

	%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARAMETROS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Valores Modificados Correctamente</TD></TR>
				<TR><TD align="center"><a href="../operacionReglas/menuReglas.jsp">Regresar</a></TD></TR>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
<%}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%} %>
