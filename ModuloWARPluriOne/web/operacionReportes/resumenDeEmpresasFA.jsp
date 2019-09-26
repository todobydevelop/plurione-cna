<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuReportesFA_DoFSCommand(command, args) {
	var menuReportesFAObj = InternetExplorer ? menuReportesFA : document.menuReportesFA;
	if (command == "ventanaHerramienta") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}
function menuReportesPP_DoFSCommand(command, args) {
	var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
	if (command == "ventanaHerramienta") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
	}
	if (command == "cerrar") {
		window.close();
	}
}

// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuReportesFA_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuReportesFA_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');

	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuReportesPP_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuReportesPP_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');
}
//-->
</SCRIPT>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuReportesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "menuReportesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp"%>
<%
long hi=new Date().getTime();
		NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
		DecimalFormat df = (DecimalFormat) nf;
		df.applyPattern("$###,###,###,##0.00");
		double totalSaldoAhorro = 0;
		double totalSaldoPrestamos = 0;
		int totalDePrestamos = 0;
		Vector resultados = new sis.ejb.AccesoEJB().inicializaEjbResumenDeEmpresas().obtieneInformacionGruposFA(Integer.parseInt(plan));
%>

<BR><BR>
<CENTER>
<TABLE width="73%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RESUMEN DE MOVIMIENTOS DE GRUPOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
			<TR>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">idGrupo</TD>
				<TD width="10%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Nombre Grupo</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">#Empleados</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Fecha de Actualizaci&oacute;n</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Saldo Ahorro</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Saldo Pr&eacute;stamos</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">N&uacute;mero de Pr&eacute;stamos</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Ejecutivo de Cuenta</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Periodicidad</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Fecha de Inicio de Fondo</TD>
				<TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Fecha de Fin de Fondo</TD>
				<TD width="10%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Banco</TD>
			</TR>
			<%for (int i=0; i<resultados.size(); i++){
					ObjResumenDeGrupos objResumenDeGrupos = new ObjResumenDeGrupos();
					objResumenDeGrupos = (ObjResumenDeGrupos)resultados.elementAt(i);
			%>
			<TR>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenDeGrupos.getIdGrupo()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenDeGrupos.getNombreGrupo()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenDeGrupos.getNumeroDeParticipantes()%></TD>
				<%
				String fechaDeActualizacion = "";
				String fechaInicioDeFondo = "";
				String fechaFinDeFondo = "";
				if(objResumenDeGrupos.getFechaActualizacion()>0)
				fechaDeActualizacion = HerramientasFecha.fechaDiaMesAnio(new Date(objResumenDeGrupos.getFechaActualizacion()));
				if(objResumenDeGrupos.getFechaInicioFondo()>0)
				fechaInicioDeFondo = HerramientasFecha.fechaDiaMesAnio(new Date(objResumenDeGrupos.getFechaInicioFondo()));
				if(objResumenDeGrupos.getFechaFinFondo()>0)
				fechaFinDeFondo = HerramientasFecha.fechaDiaMesAnio(new Date(objResumenDeGrupos.getFechaFinFondo()));
				totalSaldoAhorro += objResumenDeGrupos.getSaldoAhorro();
				totalSaldoPrestamos += objResumenDeGrupos.getSaldoPrestamo();
				totalDePrestamos += objResumenDeGrupos.getNumeroDePrestamos();
				%>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaDeActualizacion%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=df.format(objResumenDeGrupos.getSaldoAhorro())%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=df.format(objResumenDeGrupos.getSaldoPrestamo())%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenDeGrupos.getNumeroDePrestamos()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenDeGrupos.getEjecutivoDeCuenta()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenDeGrupos.getPeriodicidad()%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaInicioDeFondo%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaFinDeFondo%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenDeGrupos.getBanco()%></TD>
			</TR>
			<%}%>
			<TR>
				<TD></TD>
				<TD></TD>
				<TD></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Total</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=df.format(totalSaldoAhorro)%></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=df.format(totalSaldoPrestamos)%></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=totalDePrestamos%></TD>
			</TR>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 47, 1, 0, hi, plan);
%>
<%@ include file="../operacion/base.jsp" %>
