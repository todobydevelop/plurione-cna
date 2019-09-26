<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*,sis.dat.*" session="true"%>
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
    Hashtable parametrosB = null;
    sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();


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
    String verificar = "false";
    String mensajeError = "";

    if(objParticipante!=null){
        //System.out.println("ooooooo1");
    if(permisosPlan.get("1") != null)		plan = "1";
        else if(permisosPlan.get("2") != null)	plan = "2";
    if(permisosPlan.get("3") != null){ plan = "3"; }
        String correo = "";
	if(request.getParameter("correo") != null) correo = request.getParameter("correo");

	String telefono = "";
	if(request.getParameter("telefono") != null) telefono = request.getParameter("telefono");

	String cantidadSolicitada = "0";
	if(request.getParameter("cantidadSolicitada") != null) cantidadSolicitada = request.getParameter("cantidadSolicitada");

	String numeroPagos = "1";
	if(request.getParameter("numeroPagos") != null) numeroPagos = request.getParameter("numeroPagos");

	String mensaje = request.getParameter("mensaje");

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");




        DatValCalculadoraUniversal datValCalculadoraUniversal = epr.obtenerValoresCalculadoraUniversal(objParticipante.getIdParticipante());

        if(datValCalculadoraUniversal!=null){
        String periodo = "12";
        String periodoTexto = "Quincenas";

        if(datValCalculadoraUniversal.getPeriodicidad().equals("Mensual")){
            periodo = "6";
            periodoTexto = "Meses";
        }

        sis.ejb.EjbInteresesRemote eir = new sis.ejb.AccesoEJB().inicializaEjbIntereses();

        double tasa = Double.parseDouble((String)parametrosB.get("8"));
        double tasaParaAplicar = 0;
        double diasDePrestamo = 0;
        int totalPeriodos = 0;
        int diasPorAnio = Integer.parseInt((String)parametrosB.get("181"));

        if(datValCalculadoraUniversal.getPeriodicidad().equals("Mensual")){
            tasaParaAplicar = Double.parseDouble((String)parametrosB.get("8"));
            diasDePrestamo = 30;
            totalPeriodos = 6;
        }else{
            tasaParaAplicar = (Double.parseDouble((String)parametrosB.get("8"))/2);
            diasDePrestamo = 15;
            totalPeriodos = 12;
        }
        double montoSolicitado = 0;

        if(request.getParameter("verificar") != null){
            verificar = (String)request.getParameter("verificar");
        }

        if(verificar.equals("true")){
            try{
                Double.parseDouble((String)request.getParameter("cantidadSolicitada")) ;
                montoSolicitado = Double.parseDouble((String)request.getParameter("cantidadSolicitada"));
            }catch(Exception e){
                mensajeError = "La cantidad ingresada no es un número válido, verificar.";
            }
        }

        double montoQuincenaTemp = 0, montoAguinaldoTemp = 0, montoFondoTemp = 0;
        double montoAguinaldo = 0, montoFondo = 0;

        double tasaDiaria = eir.obtenerTasaDiaria(datValCalculadoraUniversal.getPeriodicidad(),tasaParaAplicar,Double.parseDouble((String)parametrosB.get("181")));

        //DESCUENTO QUINCENA////////////////////////////////////////////////////
        double valorPresenteQuincena = datValCalculadoraUniversal.getTopeMaximoPrestar()*-1*0.5;
        int numeroDias = eir.numeroDias(datValCalculadoraUniversal.getPeriodicidad(),diasPorAnio);

        if(montoSolicitado<(-valorPresenteQuincena)){
            montoQuincenaTemp = -montoSolicitado;
        }else{
            montoQuincenaTemp = valorPresenteQuincena;
        }

        Hashtable infoPagos = (Hashtable)new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(-montoQuincenaTemp, totalPeriodos, tasaDiaria, diasPorAnio,numeroDias,0);
        double pagoFijo = ((Double)infoPagos.get("pagoFijo")).doubleValue();
        int periodosRestantes = (sis.neg.HerramientasFecha.obtenNumeroDeAportacionesRestantes(new java.util.Date(),new java.util.Date(Long.parseLong((String)parametrosB.get("2"))),"Mensual"))+1;
        ////////////////////////////////////////////////////////////////////////
        //AGUINALDO/////////////////////////////////////////////////////////////
        montoAguinaldo = datValCalculadoraUniversal.getAguinaldo();

        if(-montoSolicitado-montoQuincenaTemp > -montoAguinaldo){
            montoAguinaldoTemp = -montoSolicitado-montoQuincenaTemp;
        }else{
            montoAguinaldoTemp = -montoAguinaldo;
        }

        int diferenciaDeDias = sis.neg.HerramientasFecha.calculaDiferenciaDeFechas(new java.util.Date(), new java.util.Date(Long.parseLong((String)parametrosB.get("2"))));
        Hashtable infoPagosAguinaldo = (Hashtable)new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(-montoAguinaldoTemp, 1, tasaDiaria, diasPorAnio,diferenciaDeDias,0);
        double pagoAguinaldo = ((Double)infoPagosAguinaldo.get("pagoFijo")).doubleValue();

        ////////////////////////////////////////////////////////////////////////
        //FONDO DE AHORRO///////////////////////////////////////////////////////
        if((montoSolicitado+montoQuincenaTemp+montoAguinaldoTemp) != 0){
            montoFondo = -montoSolicitado-montoQuincenaTemp-montoAguinaldoTemp;
        }
        //System.out.println("montoFondo: " + montoFondo);

        if(montoFondo>(-datValCalculadoraUniversal.getFondoDeAhorro())){
            montoFondoTemp = montoFondo;
        }else{
            montoFondoTemp = -datValCalculadoraUniversal.getFondoDeAhorro();
        }
        //System.out.println("montoFondoTemp: " + montoFondoTemp);

        Hashtable infoPagosFondo = (Hashtable)new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(-montoFondoTemp, 1, tasaDiaria, diasPorAnio,diferenciaDeDias,0);
        double pagoFondo = ((Double)infoPagosFondo.get("pagoFijo")).doubleValue();

        int idGrupoTemp = 0;
        int idParticipanteTemp = 0;
        idGrupoTemp = objParticipante.getIdGrupo();
        idParticipanteTemp = objParticipante.getIdParticipante();

%>
<script language="javascript">
<!--
function LP_data(){
    var key=window.event.keyCode;//codigo de tecla.
    if (key < 46 || key > 57){//si no es numero
        window.event.keyCode=0;//anula la entrada de texto.
    }
}

function comprobar(){
    document.form1.method="POST";
    document.form1.action="calcPagosUniversal.jsp";
    document.form1.submit();
}

function comprobar2(){
    document.form1.method="POST";
    document.form1.action="solicitarPrestamoUniv.jsp";
    document.form1.submit();
}

function generaDoc(url){
	window.open(url,'_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=100,top=100');
}
-->
</script>
<BR>
<FORM name="form1">
<input type="hidden" name="verificar" value="true">
<input type="hidden" name="plan" value="<%=plan%>">
<input type="hidden" name="formaDeposito" value="0">
<input type="hidden" name="opcionesDePago" value="0">
<input type="hidden" name="tipoNomina" value="<%=datValCalculadoraUniversal.getPeriodicidad()%>">
<input type="hidden" name="numeroPagos" value="<%=periodo%>">
<input type="hidden" name="numeroDePagos" value="<%=periodosRestantes%>">
<input type="hidden" name="cantidad" value="<%=((montoQuincenaTemp+montoAguinaldoTemp+montoFondoTemp)*-1)%>">

<input type="hidden" name="infoPeriodo" value="<%=( periodo + " " + periodoTexto)%>">
<input type="hidden" name="infoPayments" value="<%=pagoFijo%>">
<input type="hidden" name="infoDescuento" value="<%=(pagoFijo*Integer.parseInt(periodo))%>">
<input type="hidden" name="infoAguinaldo" value="<%=pagoAguinaldo%>">
<input type="hidden" name="infoFondoAhorro" value="<%=pagoFondo%>">
<input type="hidden" name="idGrupo" value="<%=idGrupoTemp%>">
<input type="hidden" name="idParticipante" value="<%=idParticipanteTemp%>">
<input type="hidden" name="vPinfoDescuento" value="<%=montoQuincenaTemp%>">
<input type="hidden" name="vPinfoAguinaldo" value="<%=montoAguinaldoTemp%>">
<input type="hidden" name="vPinfoFondoAhorro" value="<%=montoFondoTemp%>">

<TABLE width="80%" border="0" cellspacing="0">
    <%if(!mensajeError.equals("")){%>
    <tr>
        <td colspan="5" align="center" class="textoError"><%=mensajeError%></td>
    </tr>
    <%}%>
    <tr>
        <td width="100">&nbsp;</td>
        <td BGCOLOR="#1369A2" CLASS="Subseccion" align="left" width="120">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Periodo de Préstamos:</td>
        <td BGCOLOR="#1369A2" CLASS="Subseccion" align="center" width="120">Mes actual</td>
        <td BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=sis.neg.HerramientasFecha.obtenNombreMesEspanol(sis.neg.HerramientasFecha.obtenMes(Long.parseLong((String)parametrosB.get("2"))))%></td>
        <td BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Periodos</td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td  width="120">&nbsp;</td>
        <td align="center" width="120"><%=sis.neg.HerramientasFecha.fechaMesAnio(new java.util.Date().getTime())%></td>
        <td align="center"><%=sis.neg.HerramientasFecha.fechaMesAnio(Long.parseLong((String)parametrosB.get("2")))%></td>
        <td align="center"><%=periodosRestantes%></td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td BGCOLOR="#1369A2" CLASS="Subseccion" align="left" width="120">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Intereses:</td>
        <td align="center" width="120"><%=tasaParaAplicar%>%</td>
        <td align="center"><%=datValCalculadoraUniversal.getPeriodicidad()%></td>
        <td align="center">&nbsp;</td>
    </tr>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td BGCOLOR="#1369A2" CLASS="Subseccion" align="left" width="120">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Total solicitado:</td>
        <td align="center" width="120"><input name="cantidadSolicitada" type="text" size="14" maxlength="14" onKeypress="LP_data()" value="<%=montoSolicitado%>"></td>
        <td align="center"><A  id="enviar"  HREF="#" onclick="javascript:comprobar()"><img src="../imagenes/botonAceptar.gif" border="0" alt =""/></A></td>
        <td align="center"></td>
    </tr>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td colspan="4">Monto autorizado: <%=sis.neg.HerramientasFormato.formatoNumero( (datValCalculadoraUniversal.getTopeMaximoPrestar()/2) + datValCalculadoraUniversal.getAguinaldo() + datValCalculadoraUniversal.getFondoDeAhorro() ) %></td>
    </tr>
    <%if(verificar.equals("true")){%>
    <div id="datos1" class="Subseccion">
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left" colspan="4"><b><%=(String)parametrosB.get("192")%></b></td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left" width="150">Importe a prestar</td>
        <td align="right" width="120"><%=sis.neg.HerramientasFormato.formatoNumero(montoQuincenaTemp*-1)%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Período</td>
        <td align="right" width="120"><%=( periodo + " " + periodoTexto)%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Descuentos <%=(String)parametrosB.get("192")%></td>
        <td align="right" width="120"><%=sis.neg.HerramientasFormato.formatoNumero(pagoFijo)%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Tasa</td>
        <td align="right" width="120"><%=tasaParaAplicar%>% <%=datValCalculadoraUniversal.getPeriodicidad()%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Total a pagar <%=(String)parametrosB.get("192")%></td>
        <td align="right" width="120"><%=sis.neg.HerramientasFormato.formatoNumero(pagoFijo*Integer.parseInt(periodo))%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left" colspan="4"><b><%=(String)parametrosB.get("193")%></b></td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Importe a prestar</td>
        <td align="right" width="120"><%=sis.neg.HerramientasFormato.formatoNumero(montoAguinaldoTemp*-1)%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Período</td>
        <td align="right" width="120"><%=(periodosRestantes + " Meses")%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Tasa</td>
        <td align="right" width="120"><%=tasa%>% a.m.</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Total a pagar <%=(String)parametrosB.get("193")%></td>
        <td align="right" width="120"><%=sis.neg.HerramientasFormato.formatoNumero(pagoAguinaldo)%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left" colspan="4"><b><%=(String)parametrosB.get("194")%></b></td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Importe a prestar</td>
        <td align="right" width="120"><%=montoFondoTemp*-1%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Período</td>
        <td align="right" width="120"><%=(periodosRestantes + " Meses")%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Tasa</td>
        <td align="right" width="120"><%=tasa%>% a.m.</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Total a pagar <%=(String)parametrosB.get("194")%></td>
        <td align="right" width="120"><%=sis.neg.HerramientasFormato.formatoNumero(pagoFondo)%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Total Prestado</td>
        <td align="right" width="120"><%=sis.neg.HerramientasFormato.formatoNumero((montoQuincenaTemp+montoAguinaldoTemp+montoFondoTemp)*-1)%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td width="100">&nbsp;</td>
        <td align="left">Total no autorizado</td>
        <td align="right" width="120"><%=sis.neg.HerramientasFormato.formatoNumero(montoSolicitado+montoQuincenaTemp+montoAguinaldoTemp+montoFondoTemp)%></td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr>
        <td colspan="5" align="center">
            <A HREF="javascript:generaDoc('../participantesReportes/pagCalculadoraUniversal.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>&idGrupo=<%=objParticipante.getIdGrupo()%>&infoPeriodo=<%=( periodo + " " + periodoTexto)%>&infoPayments=<%=pagoFijo%>&infoDescuento=<%=(pagoFijo*Integer.parseInt(periodo))%>&infoAguinaldo=<%=pagoAguinaldo%>&infoFondoAhorro=<%=pagoFondo%>&cantidad=<%=(montoQuincenaTemp+montoAguinaldoTemp+montoFondoTemp)%>&numeroDePagos=<%=periodosRestantes%>&vPinfoDescuento=<%=montoQuincenaTemp%>&vPinfoAguinaldo=<%=montoAguinaldoTemp%>&vPinfoFondoAhorro=<%=montoFondoTemp%>')"><img src="../imagenes/pdf2.gif" width="18" height="18"  border="0" alt=""/>Carta de Aceptación</A>
        </td>
    </tr>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr>
        <td align="center" colspan="5"><A id="enviar2" HREF="#" onclick="javascript:comprobar2()"><img src="../imagenes/botonAceptar.gif" border="0" alt =""/></A></td>
    </tr>
    </div>
    <%}%>
</TABLE>
</FORM>
<%
        }else{%>
<TABLE>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr><td colspan="5">&nbsp;</td></tr>
    <tr><td colspan="5" align="center">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            Verificar que se hayan dado de alta los máximos a prestar.</td></tr>
</TABLE>
<%}
        }else{

        %>
<jsp:forward page="../participantes/index.jsp" />
<%}%>
<%@ include file="../participantes/base.jsp" %>