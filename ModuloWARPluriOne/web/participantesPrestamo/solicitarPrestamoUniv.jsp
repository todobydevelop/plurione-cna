<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuCajadeAhorroParticipante_DoFSCommand(command, args){
    var menuCajadeAhorroParticipanteObj = InternetExplorer ? menuCajadeAhorroParticipante : document.menuCajadeAhorroParticipante;
    if(command == "ventanaHerramienta"){
        window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
    }
    if(command == "cerrar"){
        window.close();
    }
}

function menuFondodeAhorroParticipante_DoFSCommand(command, args){
    var menuFondodeAhorroParticipanteObj = InternetExplorer ? menuFondodeAhorroParticipante : document.menuFondodeAhorroParticipante;
    if(command == "ventanaHerramienta"){
        window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
    }
    if(command == "cerrar"){
        window.close();
    }
}

function menuReportesPP_DoFSCommand(command, args){
    var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
    if(command == "ventanaHerramienta"){
        window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
    }
    if(command == "cerrar"){
        window.close();
    }
}

// Hook for Internet Explorer
if(navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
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

if(navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuFondodeAhorroParticipante_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuFondodeAhorroParticipante_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');
}
//-->
</SCRIPT>
<%
    String plan = request.getParameter("plan");
    String tipoNomina = request.getParameter("tipoNomina");

    String infoPeriodo = request.getParameter("infoPeriodo");
    String infoPayments = request.getParameter("infoPayments");
    String infoDescuento = request.getParameter("infoDescuento");
    String infoAguinaldo = request.getParameter("infoAguinaldo");
    String infoFondoAhorro = request.getParameter("infoFondoAhorro");
    String idGrupo = request.getParameter("idGrupo");
    String idParticipante = request.getParameter("idParticipante");

    String vPinfoDescuento = request.getParameter("vPinfoDescuento");
    String vPinfoAguinaldo = request.getParameter("vPinfoAguinaldo");
    String vPinfoFondoAhorro = request.getParameter("vPinfoFondoAhorro");
    String numeroDePagos = request.getParameter("numeroDePagos");


    /*
    System.out.println("infoPeriodo : " + infoPeriodo);
    System.out.println("infoPayments : " + infoPayments);
    System.out.println("infoDescuento : " + infoDescuento);
    System.out.println("infoAguinaldo : " + infoAguinaldo);
    System.out.println("infoFondoAhorro : " + infoFondoAhorro);
    */

    Hashtable parametrosB = null;

    if(((ObjParticipante)session.getAttribute("ObjParticipante"))!=null){
        parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());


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
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
	}
%>
<%@ include file="../participantes/menu.jsp" %>
<%
    if(objParticipante!=null){

    if(permisosPlan.get("1") != null)		plan = "1";
        else if(permisosPlan.get("2") != null)	plan = "2";
    if(permisosPlan.get("3") != null){ plan = "3"; }
        String correo = "";
	if(request.getParameter("correo") != null) correo = request.getParameter("correo");

	String telefono = "";
	if(request.getParameter("telefono") != null) telefono = request.getParameter("telefono");

	String cantidad = "0";
	if(request.getParameter("cantidad") != null) cantidad = request.getParameter("cantidad");

	String numeroPagos = "1";
	if(request.getParameter("numeroPagos") != null) numeroPagos = request.getParameter("numeroPagos");

	String mensaje = request.getParameter("mensaje");

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");


	double saldoDisponible = 0;
	saldoDisponible = (new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipanteFA(objParticipante.getIdParticipante(),objParticipante.getIdGrupo())).getSaldoConLiquidacion();
	NegPrestamosConLog negPrestamosConLog = new NegPrestamosConLog();
	NegPrestamosConLog.VerificaPosibilidadPrestamo verifica = negPrestamosConLog.new VerificaPosibilidadPrestamo();

	String revision = negPrestamosConLog.validaPrestamo(objParticipante,plan,new java.util.Date().getTime(),false,0);

        int periodosRestantesParaPago = sis.neg.HerramientasFecha.obtenNumeroDeAportacionesRestantes(new Date(),new Date(Long.parseLong((String)parametrosA.get("134"))),(String)parametrosA.get("5"));
        if(periodosRestantesParaPago==0)periodosRestantesParaPago = 1;
%>
<script language="javascript">
<!--
function LP_data(){
    var key=window.event.keyCode;//codigo de tecla.
    if (key < 46 || key > 57){//si no es numero
        window.event.keyCode=0;//anula la entrada de texto.
    }
}

function enviaCronograma(monto, numeroPagos, formaDeposito){
    cad="../participantesPrestamo/cronogramasConLogP.jsp?plan=<%=plan%>&monto="+monto.value+"&numeroPagos="+numeroPagos.value+"&formaDeDeposito=CHEQUE&formaDeposito="+formaDeposito.value;
    window.open(cad,'_blank','width=800,height=800,resizable=yes,scrollbars=yes,menubar=yes, scrollbars=yes, resizable=yes');
}

function mostrarForma() {
    if(document.getElementById('opcionesDePago').value.match('Descuento vía')!=null){
        document.getElementById('defNumeroPagos').style.visibility="visible";
        document.getElementById('cronograma').style.visibility="visible";
    }else{
        document.getElementById('defNumeroPagos').style.visibility="hidden";
        document.getElementById('cronograma').style.visibility="hidden";
    }
}


-->
</script>
<BR>
<BR>
<body onLoad="mostrarForma()">
<FORM name="form1" method="post" action="../participantesPrestamo/solicitarPrestamoUnivConfirmado.jsp">

<input type="hidden" name="infoPeriodo" value="<%=infoPeriodo%>">
<input type="hidden" name="infoPayments" value="<%=infoPayments%>">
<input type="hidden" name="infoDescuento" value="<%=infoDescuento%>">
<input type="hidden" name="infoAguinaldo" value="<%=infoAguinaldo%>">
<input type="hidden" name="infoFondoAhorro" value="<%=infoFondoAhorro%>">
<input type="hidden" name="idGrupo" value="<%=idGrupo%>">
<input type="hidden" name="idParticipante" value="<%=idParticipante%>">
<input type="hidden" name="vPinfoDescuento" value="<%=vPinfoDescuento%>">
<input type="hidden" name="vPinfoAguinaldo" value="<%=vPinfoAguinaldo%>">
<input type="hidden" name="vPinfoFondoAhorro" value="<%=vPinfoFondoAhorro%>">
<input type="hidden" name="numeroDePagos" value="<%=numeroDePagos%>">

<%
if(revision.equals("")){
    double maximoAPrestar = verifica.maximoAPrestar(objParticipante.getIdGrupo(),saldoDisponible,objParticipante,new java.util.Date());
    double maximoAPrestarValidado  = 0;

    if(((String)parametrosB.get("162")).equals("Si")){
        maximoAPrestarValidado  = maximoAPrestar - 0.01;
    }else{
        maximoAPrestarValidado = (int)maximoAPrestar;
    }
%>
<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
    <TD align="center">
    <table width="600" border="0" bordercolor="#FFFFFF">
    <%if(mensaje != null){%>
    <tr>
        <td align="center" colspan="3"><b><span class="TextGral"><%=mensaje%></span></b></td>
    </tr>
    <tr><td align="center" colspan="3">&nbsp;</td></tr>
    <%}%>
    <tr>
        <td width="250" align="left"><b><span class="TextGral">Saldo Disponible:</span></b></td>
	<td width="50" align="left">&nbsp;</td>
	<td width="200" align="left"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral"><%=df.format(saldoDisponible)%></span></font></td>
	<input type="hidden" name="saldoDisponible" value="<%=df.format(saldoDisponible)%>">
	<input type="hidden" name="plan" value="<%=plan%>">
    </tr>
    <tr>
        <td width="250" height="55" align="left" ><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Préstamo solicitado</span></font></b></td>
	<td width="50" height="55" align="left">&nbsp;</td>
        <td width="200" height="55" align="left" ><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"> <input type="text" size="25" name="cantidad" id="cantidad" value="<%=cantidad%>" onKeypress="LP_data()" readonly></font></b></td>
    </tr>
    <tr>
        <td width="250" height="55" align="left" ><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Tipo de Nómina</span></font></b></td>
	<td width="50" height="55" align="left">&nbsp;</td>
        <td width="200" height="55" align="left" ><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"> <input type="text" size="25" name="formaDeposito" value="<%=tipoNomina%>" onKeypress="LP_data()" readonly></font></b></td>
    </tr>
    <input type="hidden" name="opcionesDePago" value="Definido por Calculadora Universal"/>
    <tr>
        <td width="250" height="55" align="left" ><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Número de pagos</span></font></b></td>
	<td width="50" height="55" align="left">&nbsp;</td>
        <td width="200" height="55" align="left" ><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"> <input type="text" size="25" name="numeroPagos" value="<%=numeroPagos%>" onKeypress="LP_data()" readonly></font></b></td>
    </tr>
    <tr>
        <td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Correo Electr&oacute;nico:</span></font></b></td>
	<td width="50" align="left">&nbsp;</td>
	<td width="200" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><input size="25" name="correo" value="<%=correo %>"></font></b></td>
    </tr>
    <tr>
        <td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">N&uacute;mero telef&oacute;nico:</span></font></b></td>
        <td width="50" align="left">&nbsp;</td>
	<td width="200" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><input size="25" name="telefono" value="<%=telefono %>"></font></b></td>
    </tr>
</table>
<TR>
    <TD align="center"><input type="image"src="../imagenes/imagenesMonex/boton_solicitar_prestamo.gif"  value="Enter"></TD>
</TR>
</TABLE>
<%@ include file="../participantesPrestamo/mensajePrestamos.jsp" %>
<%}else{%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED"><%=revision %></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
</FORM>
</body>
<%}else{%>
<jsp:forward page="../participantes/index.jsp" />
<%}%>
<%@ include file="../participantes/base.jsp" %>