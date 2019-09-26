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
		Vector resultados = new sis.ejb.AccesoEJB().inicializaEjbFahoAportacionExtr().obtenerFahoAportacionExtrs();
%>

<BR><BR>
<CENTER>
<TABLE width="73%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEPOSITOS EXTRAORDINARIOS</B></TD></TR>
<form id="agregaDepositos" name="form1" method="post" action="agregaDepositosAceptadoFA.jsp">
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
			<TR>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion"> CVE_ENTIDAD</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">ID_TRANSACCION</TD>
				<TD width="10%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">F_OPERACION</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">F_LIQUIDACION</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">TX_REFERENCIA_1</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">TX_REFERENCIA_2</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">B_ENVIA_MONEX</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">B_CANCELA_MONEX</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">FH_ENVIA_MONEX</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">FH_CANCELA_MONEX</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">B_REGISTRA_PLURIONE</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">B_CANCELA_PLURIONE</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">FH_REGISTRA_PLURIONE</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">FH_CANCELA_PLURIONE</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">ID_BANCO</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">ID_CUENTA_BANCO</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">DESC_BANCO</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">IMP_APORTACION</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">TX_NOTA</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">SIT_INVERSION</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">FH_INVERSION</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">TX_COMENTARIO_INVERSION</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">FOLIO_ORDEN</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">ID_REFERENCIA</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">NOM_CAJON</TD>
			</TR>
			<%for (int i=0; i<resultados.size(); i++){
					ObjFahoAportacionExtr objFahoAportacionExtr = new ObjFahoAportacionExtr();
					objFahoAportacionExtr = (ObjFahoAportacionExtr)resultados.elementAt(i);
			%>
			<TR>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getCveEntidad()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getIdTransaccion()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getFOperacion()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getFLiquidacion()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getTxReferencia1()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getTxReferencia2()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getBEnviaMonex()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getBancelaMonex()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getFhEnviaMonex()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getFhCancelaMonex()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getBRegistraPlurione()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getBCancelaPlurione()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getFhRegistraPlurione()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getFhCancelaPlurione()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getIdBanco()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getIdCuentaBanco()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getDescBanco()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getImpAportacion()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getTxNota()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getSitInversion()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getFhInversion()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getTxComentarioInversion()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getFolioOrden()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getIdReferencia()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objFahoAportacionExtr.getNomCajon()%></TD>
			</TR>
			<%//sumaCantidadesDepositadas+=objDepositosExtraordinarios.getCantidaddepositada();
          }%>

			</TABLE>
			<CENTER>
			<div align="center"><BR>

</TD>
	</TR>
	</form>
</TABLE>
</CENTER>
<%
long hf=new Date().getTime();
//sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),47,1,-999, hf,sumaCantidadesDepositadas,"",hi,hi,plan);
%>
<%@ include file="../operacion/base.jsp" %>
