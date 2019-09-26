<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuCajadeAhorroParticipante_DoFSCommand(command, args) {
	var menuCajadeAhorroParticipanteObj = InternetExplorer ? menuCajadeAhorroParticipante : document.menuCajadeAhorroParticipante;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}
function menuReportesPP_DoFSCommand(command, args) {
	var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
	}
	if (command == "cerrar") {
		window.close();
	}
}

// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuCajadeAhorroParticipante_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuCajadeAhorroParticipante_DoFSCommand(command, args)\n');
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
	String plan = request.getParameter("plan");

	Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
	int botMulti = 0;
	int botPres  = 0;
        int botRetiro  = 0;
        int botDescuento  = 0;
        int botDescuentoCuota  = 0;
        
        int bflex1 = 0;
        int bflex2 = 0;
        int bflex3 = 0;
        int bflex4 = 0;
        
        int reportePrestamos = 0;
	if(((String)parametrosB.get("59")).equals("3")){ //Si es la Caja de Ahorro Multiplan
		botMulti = 1;
	}
	if(((String)parametrosB.get("10")).equals("Si") & ((String)parametrosB.get("190")).equals("Si")){ //Se admiten préstamos
		botPres = 1;
	}
        if(((String)parametrosB.get("217")).equals("Si")){
            botRetiro = 1;
        }
        if(((String)parametrosB.get("212")).equals("Si")){//Empresa tipo Jabil
            botDescuento = 1;
        }
        if(((String)parametrosB.get("248")).equals("Si") | ((String)parametrosB.get("212")).equals("Si")){//Empresa admite descuentos
            botDescuentoCuota = 1;
        }
        if(((String)parametrosB.get("168")).equals("Si")){
            reportePrestamos = 4;
        }
        
        if(((String)parametrosB.get("240")).equals("Si")){
            bflex1 = 1;
        }
        if(((String)parametrosB.get("241")).equals("Si")){
            bflex2 = 1;
        }
        if(((String)parametrosB.get("242")).equals("Si")){
            bflex3 = 1;
        }
        if(((String)parametrosB.get("243")).equals("Si")){
            bflex4 = 1;
        }
        
    String requestTituloFondo=(String)parametrosB.get("99");
	if(plan.equals("1"))request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&botRepPres="+reportePrestamos+"&plan="+plan+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
%>
<%@ include file="../participantes/menu.jsp" %>
<%
int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(objParticipante.getIdParticipante(), plan);
String mensaje="";

	Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");

Vector listaSeguros = new sis.ejb.AccesoEJB().inicializaEjbSeguros().traerSeguros(idCuenta);

%>
<CENTER>
	<BR>
	<BR>
	<TABLE width="80%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>ASEGURADORA</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
				<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<%if (listaSeguros.size() > 0) {				%>

					<%if (mensaje != null) {					%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%></TD>
						</TR>
					<%}					%>
						<TR BGCOLOR="#0089CF" CLASS="Subseccion">
							<TH>DESCRIPCION</TH>
							<TH>FORMA DE PAGO</TH>
							<TH>MONTO</TH>
							<TH>NUMERO DE POLIZA</TH>
							<TH>ASEGURADORA</TH>
							<TH>INICIO VIGENCIA</TH>
							<TH>FIN VIGENCIA</TH>
						</TR>
					<%
					  for (int i = 0; i < listaSeguros.size(); i++) {
					    ObjSeguro objSeguro = (ObjSeguro) listaSeguros.get(i);
					%>
						<TR>
							<TD BGCOLOR="#EAF4FF" class="campoReporte">
								<%= objSeguro.getMecanica() %>
							</TD>
							<TD BGCOLOR="#EAF4FF" class="campoReporte">
							<% String formaDePago = "";
								if(objSeguro.getFormaPago()!=null){
									if((objSeguro.getFormaPago()).equals("1")){
										formaDePago = "Mensual";
									}else if((objSeguro.getFormaPago()).equals("2")){
										formaDePago = "Anual";
									}
								}
							%>
								<%=formaDePago%>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                            <%= sis.neg.HerramientasFormato.formatoNumero(objSeguro.getMonto())%>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%= objSeguro.getNumeroPoliza() %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%= objSeguro.getAseguradora() %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
							<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(objSeguro.getInicioVigencia())%>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
							<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(objSeguro.getFinVigemcia())%>
							</TD>
						</TR>
						<%}			%>
						<TR>
							<TD height="40" align="center" colspan="7">

				<%} else { //fin del if		%>
					No se han dado de alta aseguradoras.
				<%}	%>
					</TABLE>
				</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@ include file="../participantes/base.jsp" %>
