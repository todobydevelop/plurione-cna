<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true" errorPage="error.html" %>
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
/*
	if(permisosPlan.get("1") != null)		plan = "1";
	else if(permisosPlan.get("2") != null)	plan = "2";
        if(permisosPlan.get("3") != null){ plan = "3"; }*/

	String cantidad = request.getParameter("cantidad");
	String correo= request.getParameter("correo");
	String telefono= request.getParameter("telefono");
	String numeroPagos= request.getParameter("numeroPagos");
	String formaDeposito = request.getParameter("formaDeposito");
    String opcionesDePago = request.getParameter("opcionesDePago");
    String mensaje = "";
    double cantidadAVerificar = 0.0;

    try{
        cantidadAVerificar = Double.parseDouble(cantidad);
    }catch(Exception e){
         mensaje = "La cantidad debe ser numérica.";
         %>
    <jsp:forward page="../participantesPrestamo/solicitarPrestamo.jsp">
	<jsp:param name="cantidad" value="<%=cantidad%>"/>
	<jsp:param name="correo" value="<%=correo%>"/>
	<jsp:param name="telefono" value="<%=telefono%>"/>
	<jsp:param name="numeroPagos" value="<%=numeroPagos%>"/>
	<jsp:param name="formaDeposito" value="<%=formaDeposito%>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
    </jsp:forward>
         <%
    }
    if(cantidadAVerificar <= 0 ){
        mensaje = "La cantidad debe ser mayor a 0, verificar.";
%>
    <jsp:forward page="../participantesPrestamo/solicitarPrestamo.jsp">
	<jsp:param name="cantidad" value="<%=cantidadAVerificar%>"/>
	<jsp:param name="correo" value="<%=correo%>"/>
	<jsp:param name="telefono" value="<%=telefono%>"/>
	<jsp:param name="numeroPagos" value="<%=numeroPagos%>"/>
	<jsp:param name="formaDeposito" value="<%=formaDeposito%>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
    </jsp:forward>
  <%
  }
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");


	double saldoDisponible = 0;
	saldoDisponible = (new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipanteFA(objParticipante.getIdParticipante(),objParticipante.getIdGrupo())).getSaldoConLiquidacion();

	NegPrestamosConLog negPrestamosConLog = new NegPrestamosConLog();
	NegPrestamosConLog.VerificaPosibilidadPrestamo verifica = negPrestamosConLog.new VerificaPosibilidadPrestamo();
	double maximoAPrestar = verifica.maximoAPrestar(objParticipante.getIdGrupo(),saldoDisponible,objParticipante,new java.util.Date());

        double maximoAPrestarValidado  = 0;

        if(((String)parametrosB.get("162")).equals("Si")){
            maximoAPrestarValidado  = maximoAPrestar - 0.01;
        }else{
            maximoAPrestarValidado = (int)maximoAPrestar;
        }

%>
<BR>
<BR>
<FORM name="form1" method="post" action="../participantesPrestamo/enviaSolicitudPrestamo.jsp?insertaPrestamo=true" onSubmit="return checkSubmit();" >
<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
	<TD align="center">
	<table width="351" border="0" bordercolor="#FFFFFF">
	<input type="hidden" name="plan" value="<%=plan%>">
	<input type="hidden" name="maximoAPrestar" value="<%=maximoAPrestarValidado%>">
		<b><span class="TextGral">Confirmación de Información</span></b>
			<tr>
				<td width="250" align="left"><b><span class="TextGral">Saldo Disponible:</span></b></td>
				<td width="50" align="left">&nbsp;</td>
				<td width="200" align="left"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral"><%=df.format(saldoDisponible)%></span></font></td>
			</tr>
			<tr>
				<td width="271"><div align="left"><span class="TextGral"><b>M&aacute;ximo a prestar:</b></span></div></td>
				<td width="21">&nbsp;</td>
				<td width="281"><div align="left"><span class="TextGral"><%=df.format(maximoAPrestarValidado)%></span></div></td>
			</tr>
			<tr>
				<td width="250"  align="left" valign="top"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">¿Qu&eacute; cantidad de dinero desea pedir prestada?</span></font></b></td>
				<td width="50"  align="left">&nbsp;</td>
				<td width="200"  align="left" valign="top"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral"><%=cantidad%></span> <input type="hidden" size="25" name="cantidad" value="<%=cantidad%>" ></font><br>
				</td>
			</tr>
                        <tr>
				<td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Tipo de N&oacute;mina:</span></font></b></td>
				<td width="50" align="left">&nbsp;</td>
                <td width="200" align="left"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral"><%=sis.neg.NegConstantes.TIPO_DE_NOMINA[Integer.parseInt(formaDeposito)]%></span><input type="hidden" size="25" name="formaDeposito" value="<%=formaDeposito%>" ></font></td>
			</tr>
                        <tr>
				<td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Opciones de pago:</span></font></b></td>
				<td width="50" align="left">&nbsp;</td>
				<td width="200" align="left"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral"><%=opcionesDePago%></span><input type="hidden" size="25" name="opcionesDePago" value="<%=opcionesDePago%>" ></font></td>
			</tr>
                        <%if( sis.neg.HerramientasStrings.contains(opcionesDePago,"Descuento vía")){%>
			<tr>
				<td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral"><% if(((String)parametrosB.get("40")).equals("11") & ((String)(parametrosB.get("41"))).equals("Si")){%>N&uacute;mero de meses:<%}else{%>N&uacute;mero de pagos:<%}%></span></font></b></td>
				<td width="50" align="left">&nbsp;</td>
				<td width="200" align="left"><span class="TextGral"><%=numeroPagos%></span> <input type="hidden" size="25" name="numeroPagos" value="<%=numeroPagos%>" ></td>
			</tr>
                        <%}%>
			<tr>
				<td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Correo Electr&oacute;nico:</span></font></b></td>
				<td width="50" align="left">&nbsp;</td>
				<td width="200" align="left"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral"><%=correo%></span><input type="hidden" size="25" name="correo" value="<%=correo%>" ></font></td>
			</tr>
			<tr>
				<td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Número telef&oacute;nico:</span></font></b></td>
				<td width="50" align="left">&nbsp;</td>
				<td width="200" align="left"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral"><%=telefono%></span><input type="hidden" size="25" name="telefono" value="<%=telefono%>" ></font></td>
			</tr>
            
	</table>
	<%
	if(cantidadAVerificar <= maximoAPrestarValidado){%>
			<TR>
                            <TD align="center"><div id="idBoton"><input type="submit" id="btsubmit" value="Solicitar" /></div></TD>
			</TR>
	<%}else{
		mensaje = "No se puede solicitar el préstamo, el monto máximo permitido es de : " + df.format(maximoAPrestarValidado);
		%>
<jsp:forward page="../participantesPrestamo/solicitarPrestamo.jsp">
	<jsp:param name="cantidad" value="<%=cantidadAVerificar%>"/>
	<jsp:param name="correo" value="<%=correo%>"/>
	<jsp:param name="telefono" value="<%=telefono%>"/>
	<jsp:param name="numeroPagos" value="<%=numeroPagos%>"/>
	<jsp:param name="formaDeposito" value="<%=formaDeposito%>"/>
	<jsp:param name="mensaje" value="<%=mensaje%>"/>
</jsp:forward>
	<%
}%>
</TABLE>
</FORM>
<%}else{%>
<jsp:forward page="../participantes/index.jsp" />
<%}%>
<%@ include file="../participantes/base.jsp" %>
