<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.ejb.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"  %>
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

function menuFondodeAhorroParticipante_DoFSCommand(command, args) {
	var menuFondodeAhorroParticipanteObj = InternetExplorer ? menuFondodeAhorroParticipante : document.menuFondodeAhorroParticipante;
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

if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuFondodeAhorroParticipante_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuFondodeAhorroParticipante_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');


}

    function enviaSolicitud(){
        document.getElementById('idBoton').style.visibility='hidden';
        document.form1.submit;
    }

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
    function checkSubmit(){
	document.getElementById("btsubmit").value = "Enviando...";
	document.getElementById("btsubmit").disabled = true;
	return true;
    }
</SCRIPT>

<%
	String plan = request.getParameter("plan");

	Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
	
        int botMulti = 0;
	int botPres  = 0;
        int botRetiro  = 0;
        int botDescuento  = 0;
        int botDescuentoCuota  = 0;
        int reportePrestamos = 0;
        
        int bflex1 = 0;
        int bflex2 = 0;
        int bflex3 = 0;
        int bflex4 = 0;
        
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
	if(plan.equals("1"))request.setAttribute("swf", "menuFondodeAhorroParticipante.swf?requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&idUsuario=1");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo);
%>
<%@ include file="../participantes/menu.jsp" %>
<%
    if(objParticipante!=null){

        NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");
        
        String porNominaVal = request.getParameter("porNomina");
        String porLiquidacionVal = request.getParameter("porLiquidacion");
        String fechaSolicitudPrueba = request.getParameter("fechaSolicitudPrueba");
        double porNomina = 0, porLiquidacion = 0;
        
        
        if(null == fechaSolicitudPrueba | fechaSolicitudPrueba.equals("") ){
            fechaSolicitudPrueba = sis.neg.HerramientasFecha.convierteLongACadenaCorta(new Date().getTime());
        }
           
        
        if(porNominaVal.equals("undefined")){
            porNomina = 0;
        }else{
            porNomina = Double.parseDouble(porNominaVal);
        }
        if(porLiquidacionVal.equals("undefined")){
            porLiquidacion = 0;
        }else{
            porLiquidacion = Double.parseDouble(porLiquidacionVal);
        }
    
        int quincenas = 0;
        Date hoy = new java.util.Date(sis.neg.HerramientasFecha.convierteCadenaCortaALong(fechaSolicitudPrueba));
        
        EjbParametrosRemote ejbParametros = new sis.ejb.AccesoEJB().inicializaEjbParametros();
        
        long finFondo = Long.parseLong((String)parametrosB.get("2"));
        //quincenas = HerramientasFecha.getQuincenas(hoy, HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(finFondo))).size();
        
        //Obteniendo las fechas de Mancera de los parámetros
        String fechaInicialMancera = (String)parametrosB.get("268");
        String fechasQuincenalesMancera = (String)parametrosB.get("269");
        ObjFechasMancera objFechasMancera = new ObjFechasMancera();
        objFechasMancera.setFechas(fechaInicialMancera, fechasQuincenalesMancera);
                
        quincenas = HerramientasFecha.getQuincenasEY(hoy, HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(finFondo)),objFechasMancera);
        
        int numeroDePagosQuincenales = Integer.parseInt((String)request.getParameter("numPagosQuincenales"));
%>
<BR>
<BR>
<FORM name="form1" method="post" action="../participantesPrestamo/enviaSolicitudPrestamoEY.jsp?insertaPrestamo=true" onSubmit="return checkSubmit();">
	<input type="hidden" name="plan" value="<%=plan%>">
        <input type="hidden" name="porNomina" value="<%=porNomina%>">
        <input type="hidden" name="porLiquidacion" value="<%=porLiquidacion%>">
        <input type="hidden" name="numeroDePagos" value="<%=quincenas%>">
        <input type="hidden" name="numeroDePagosQuincenales" value="<%=numeroDePagosQuincenales%>">
        <input type="hidden" name="fechaSolicitudPrueba" value="<%=fechaSolicitudPrueba%>">
<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
	<TD align="center">
	<table width="351" border="0" bordercolor="#FFFFFF">

		<b><span class="TextGral">Confirmación de Información</span></b>
                        <tr><td colspan="3">&nbsp;</td></tr>        
			<tr>
				<td width="271"><div align="left"><span class="TextGral"><b>Nombre:</b></span></div></td>
				<td width="21">&nbsp;</td>
				<td width="281"><div align="right"><span class="TextGral"><%=objParticipante.getNombre()%></span></div></td>
			</tr>
                        <tr>
				<td width="271"><div align="left"><span class="TextGral"><b>Identificador:</b></span></div></td>
				<td width="21">&nbsp;</td>
				<td width="281"><div align="right"><span class="TextGral"><%=objParticipante.getClave()%></span></div></td>
			</tr>
                        <tr>
				<td width="271"><div align="left"><span class="TextGral"><b>Monto solicitado:</b></span></div></td>
				<td width="21">&nbsp;</td>
				<td width="281"><div align="right"><span class="TextGral"><%=df.format(porNomina+porLiquidacion)%></span></div></td>
			</tr>
			<tr>
				<td width="250"  align="left" valign="top"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Por nómina:</span></font></b></td>
				<td width="50"  align="left">&nbsp;</td>
				<td width="200"  align="right" valign="top"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral"><%=df.format(porNomina)%></span> </font>
				</td>
			</tr>
                        <tr>
				<td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Por liquidación:</span></font></b></td>
				<td width="50" align="left">&nbsp;</td>
                <td width="200" align="right"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral"><%=df.format(porLiquidacion)%></span></font></td>
			</tr>
                        <tr>
				<td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Número de pagos por nómina:</span></font></b></td>
				<td width="50" align="left">&nbsp;</td>
				<td width="200" align="right"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral"><%=numeroDePagosQuincenales%></span></font></td>
			</tr>        
                        <tr><td colspan="3">&nbsp;</td></tr>       
                        <TR>
                            <TD align="center" colspan="3">
                                <!-- <input type="submit" id="btsubmit" value="Enviar" /> -->
                                <!--<A id="btsubmit" CLASS="lista" HREF="#" onClick="this.disabled=true;submit"><input id="btsubmit" type="image"src="../imagenes/imagenesMonex/boton_solicitar_prestamo.gif"></A>-->
                                <input type="submit" id="btsubmit" value="Solicitar" />
                            </TD>
                        </TR>
	</table>

</TABLE>
</FORM>
<%}else{%>
<jsp:forward page="../participantes/index.jsp" />
<%}%>
<%@ include file="../participantes/base.jsp" %>
