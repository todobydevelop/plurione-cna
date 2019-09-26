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
        Vector resultados = new sis.ejb.AccesoEJB().inicializaEjbResumenDeControlEmpresas().obtieneInformacionGruposConMovimientos(Integer.parseInt(plan));
        Vector resultados1 = new sis.ejb.AccesoEJB().inicializaEjbResumenDeControlEmpresas().obtieneInformacionGruposSinMovimientos(Integer.parseInt(plan));
%>

<BR><BR>
<CENTER>
<TABLE width="73%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RESUMEN DE CONTROL DE EMPRESAS CON MOVIMIENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
			<TR>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Analista</TD>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Promotor</TD>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Sucursal</TD>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Contrato Monex</TD>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Nombre de la Empresa</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Contacto Empresa</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Email</TD>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Tel&eacute;fono</TD>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Carta Compromiso</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Carta Recursos</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Carta ISR</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Estatutos</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Layout Inicial</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Liquidado 2004</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Renovado o Nuevo 05</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Inicio Fondo</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Fin Fondo</TD>
			</TR>
			<%if(resultados.size() > 0){
                             for (int i=0; i<resultados.size(); i++){
                             String fechaInicioFondo = "";
                             String fechaFinFondo = "";
                             ObjResumenControlEmpresas objResumenControlEmpresas = new ObjResumenControlEmpresas();
                             objResumenControlEmpresas = (ObjResumenControlEmpresas)resultados.elementAt(i);
                             if(objResumenControlEmpresas.getFechaInicioFondo()>0){
                               fechaInicioFondo = HerramientasFecha.fechaDiaMesAnio(new Date(objResumenControlEmpresas.getFechaInicioFondo()));
                             }
                             if(objResumenControlEmpresas.getFechaFinFondo()>0){
                               fechaFinFondo = HerramientasFecha.fechaDiaMesAnio(new Date(objResumenControlEmpresas.getFechaFinFondo()));
                             }
                             %>
                             <TR>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getAnalista()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getPromotor()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getSucursal()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getContratoMonex()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getNombreEmpresa()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getContactoDeEmpresa()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getCorreoElectronico()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getTelefono()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getCartaCompromiso()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getCartaRecursos()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getCartaISR()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getEstatutos()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getLayout()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getLiquidado()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getRenovado()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaInicioFondo%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaFinFondo%></TD>
                             </TR>
                            <%}%>
                         <%}%>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
<BR />
<BR />
<BR />
<BR />
<TABLE width="73%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RESUMEN DE CONTROL DE EMPRESAS SIN MOVIMIENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
			<TR>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Analista</TD>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Promotor</TD>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Sucursal</TD>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Contrato Monex</TD>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Nombre de la Empresa</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Contacto Empresa</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Email</TD>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Tel&eacute;fono</TD>
				<TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Carta Compromiso</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Carta Recursos</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Carta ISR</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Estatutos</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Layout Inicial</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Liquidado 2004</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Renovado o Nuevo 05</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Inicio Fondo</TD>
                                <TD align="center" BGCOLOR="#1369A2" CLASS="Subseccion">Fin Fondo</TD>
			</TR>
			<%if(resultados1.size() > 0){
                             for (int i=0; i<resultados1.size(); i++){
                             String fechaInicioFondo = "";
                             String fechaFinFondo = "";
                             ObjResumenControlEmpresas objResumenControlEmpresas = new ObjResumenControlEmpresas();
                             objResumenControlEmpresas = (ObjResumenControlEmpresas)resultados1.elementAt(i);
                             if(objResumenControlEmpresas.getFechaInicioFondo()>0){
                               fechaInicioFondo = HerramientasFecha.fechaDiaMesAnio(new Date(objResumenControlEmpresas.getFechaInicioFondo()));
                             }
                             if(objResumenControlEmpresas.getFechaFinFondo()>0){
                               fechaFinFondo = HerramientasFecha.fechaDiaMesAnio(new Date(objResumenControlEmpresas.getFechaFinFondo()));
                             }
                             %>
                             <TR>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getAnalista()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getPromotor()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getSucursal()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getContratoMonex()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getNombreEmpresa()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getContactoDeEmpresa()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getCorreoElectronico()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getTelefono()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getCartaCompromiso()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getCartaRecursos()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getCartaISR()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getEstatutos()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getLayout()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getLiquidado()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objResumenControlEmpresas.getRenovado()%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaInicioFondo%></TD>
                               <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaFinFondo%></TD>
                             </TR>
                             <%}%>
			<%}%>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 49, 1, 0, hi, plan);
%>

<%@ include file="../operacion/base.jsp" %>
