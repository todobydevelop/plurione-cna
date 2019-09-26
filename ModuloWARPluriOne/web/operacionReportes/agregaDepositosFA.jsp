<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReportes/menuReportesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReportes/menuReportesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp"%>
<%
long hi=new Date().getTime();
		NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
		DecimalFormat df = (DecimalFormat) nf;
		df.applyPattern("$###,###,###,##0.00");
		double sumaCantidadesDepositadas = 0;
		Vector resultados = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenDepositosNoAplicadosFA();
%>

<BR><BR>
<CENTER>
<TABLE width="73%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEPOSITOS EXTRAORDINARIOS QUE NO HAN SIDO AGREGADOS</B></TD></TR>
<form id="agregaDepositos" name="form1" method="post" action="agregaDepositosAceptadoFA.jsp">
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
			<TR>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Seleccionar</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Participante</TD>
				<TD width="10%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Cantidad depositada</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Banco</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Tipo de depósito</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Fecha de dep&oacute;sito</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Fecha de operaci&oacute;n</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Nombre del caj&oacute;n</TD>
			</TR>
			<%for (int i=0; i<resultados.size(); i++){
					ObjDepositosExtraordinarios objDepositosExtraordinarios = new ObjDepositosExtraordinarios();
					objDepositosExtraordinarios = (ObjDepositosExtraordinarios)resultados.elementAt(i);
                    ObjParticipante participante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante((int)objDepositosExtraordinarios.getIdparticipante());
			%>
			<TR>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center">
				  <label>
				    <input type="checkbox" name="check" value="<%=i%>" />
				    </label>
				</TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=participante.getNombre()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objDepositosExtraordinarios.getCantidaddepositada()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objDepositosExtraordinarios.getBanco()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objDepositosExtraordinarios.getTipodeposito()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objDepositosExtraordinarios.getFechadeposito()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objDepositosExtraordinarios.getFechaoperacion()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objDepositosExtraordinarios.getNombrecajon()%></TD>
			</TR>
			<%sumaCantidadesDepositadas+=objDepositosExtraordinarios.getCantidaddepositada();
          }%>
			<TR>
				<TD></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Total</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=df.format(sumaCantidadesDepositadas)%></TD>
				<TD></TD>
				<TD></TD>
				<TD></TD>
				<TD></TD>
				<TD></TD>
			</TR>
			</TABLE>
			<CENTER>
			<div align="center"><BR>
			  <A HREF="javascript:document.agregaDepositos.submit();"><img src="../imagenes/botonAgregar.gif" alt="agregar" width="100" height="15" border="0"/></A></div></TD>
	</TR>
	</form>
</TABLE>
</CENTER>
<%
long hf=new Date().getTime();
//sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),47,1,-999, hf,sumaCantidadesDepositadas,"",hi,hi,plan);
%>
<%@ include file="../operacion/base.jsp" %>
