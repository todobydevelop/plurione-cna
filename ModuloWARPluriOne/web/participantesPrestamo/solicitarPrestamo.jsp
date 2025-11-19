<%@page import="sis.ejb.EjbCorporativosRemote"%>
<%@page import="sis.ejb.EjbCorporativos"%>
<%@page import="sis.ejb.EjbParametrosRemote"%>
<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page import="sis.ejb.EjbPrestamosRemote"%>
<%@page import="sis.ejb.EjbInteresesRemote"%>
<%@page import="sis.ejb.EjbMovimientosRemote"%>
<%@page import="sis.obj.ObjFechasMancera"%>
<%@page import="org.apache.log4j.Logger"%>
<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*, sis.dat.*" session="true"%>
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

    Logger log = Logger.getLogger("solicitarPrestamo");
    String plan = request.getParameter("plan");
        
    Hashtable parametrosB = null;
    EjbParametrosRemote ejbParametros = new sis.ejb.AccesoEJB().inicializaEjbParametros();
    int quincenas = 0;
    String requestTituloFondo="";
    String tituloPlanMensaje = "";
    
    String tipoPrestamo = request.getParameter("tipoPrestamo");
   
    if(((ObjParticipante)session.getAttribute("ObjParticipante"))!=null){
        parametrosB = ejbParametros.obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());

        if(((String)parametrosB.get("40")).equals("8")){
%>
<jsp:forward page="../participantesPrestamo/calcPagosUniversal.jsp"></jsp:forward>
<%      }


if(((String)parametrosB.get("41")).equals("Si")){

    if(null == tipoPrestamo ){

        if(((String)parametrosB.get("40")).equals("11")){
%>
<jsp:forward page="../participantesPrestamo/menuPrestamosOrdinarios.jsp"></jsp:forward>
<%
        }
    }   
}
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

        requestTituloFondo=(String)parametrosB.get("99");

        if(plan.equals("1"))request.setAttribute("swf", "menuFondodeAhorroParticipante.swf?requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&idUsuario=1");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
	}

    if(plan.equals("1")){
        if(requestTituloFondo.equals("Fondo de Ahorro")){
            tituloPlanMensaje = "FONDOS DE AHORRO";
        }else{
            tituloPlanMensaje = requestTituloFondo;
        }
    }else{
        
        if(((String)parametrosB.get("59")).equals("3") & requestTituloFondo.equals("Caja de Ahorro")){
            tituloPlanMensaje = "CAJAS DE AHORRO FLEXIBLES";
        }else if(requestTituloFondo.equals("Caja de Ahorro")){
            tituloPlanMensaje = "CAJAS DE AHORRO";
        }else{
            tituloPlanMensaje = requestTituloFondo;
        }
    }

    
    
%>
<%@ include file="../participantes/menu.jsp" %>
<script src="../popcalendar.js" type="text/javascript"></script>
<%double capacidadPago = 0.0;%>
<script language="javascript">
function LP_data(){
    var key=window.event.keyCode;//codigo de tecla.
    if (key < 46 || key > 57){//si no es numero
        window.event.keyCode=0;//anula la entrada de texto.
    }
}
function float_data(txt){
    if(event.keyCode > 47 && event.keyCode < 58 || event.keyCode == 46){
        var txtbx=document.getElementById(txt);
        var amount = document.getElementById(txt).value;
        var present=0;
        var count=0;
        do{
            present=amount.indexOf(".",present);
            if(present!=-1){
                count++;
                present++;
            }
        }while(present!=-1);
        if(present==-1 && amount.length==0 && event.keyCode == 46){
                event.keyCode=0;//alert("Wrong position of decimal point not  allowed !!");
                return false;
        }
        if(count>=1 && event.keyCode == 46){
                event.keyCode=0;//alert("Only one decimal point is allowed !!");
                return false;
        }
        if(count==1){
            var lastdigits=amount.substring(amount.indexOf(".")+1,amount.length);
            if(lastdigits.length>=2){//alert("Two decimal places only allowed");
                event.keyCode=0;
                return false;
            }
        }
        return true;
    }else{
        event.keyCode=0;//alert("Only Numbers with dot allowed !!");
        return false;
    }
}
function formatNumber(value, decimals, separators) {
    decimals = decimals >= 0 ? parseInt(decimals, 0) : 2;
    separators = separators || ['.', "'", ','];
    var number = (parseFloat(value) || 0).toFixed(decimals);
    if (number.length <= (4 + decimals))
        return number.replace('.', separators[separators.length - 1]);
    var parts = number.split(/[-.]/);
    value = parts[parts.length > 1 ? parts.length - 2 : 0];
    var result = value.substr(value.length - 3, 3) + (parts.length > 1 ?
        separators[separators.length - 1] + parts[parts.length - 1] : '');
    var start = value.length - 6;
    var idx = 0;
    while (start > -3) {
        result = (start > 0 ? value.substr(start, 3) : value.substr(0, 3 + start))
            + separators[idx] + result;
        idx = (++idx) % 2;
        start -= 3;
    }
    return (parts.length == 3 ? '-' : '') + result;
}

</script>
<SCRIPT LANGUAGE="JavaScript">
    function checkSubmit(){
	document.getElementById("btsubmit").value = "Enviando...";
	document.getElementById("btsubmit").disabled = true;
	return true;
    }
</SCRIPT>
<%
/*
    if(request.getParameter("plan") == null){
    
        if(permisosPlan.get("1") != null)	   plan = "1";
        else if(permisosPlan.get("2") != null) plan = "2";
        if(permisosPlan.get("3") != null)      plan = "3"; 
    
    }*/
    
    session.setAttribute("CountToken", "0");
    session.setAttribute("TokenUtilizado", "" + (long) (Math.random() * 99999999));
    log.info("Token de validacion creado para : " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " - Token : " + ((String)session.getAttribute("TokenUtilizado")) );
    
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");
    Date hoy = new Date();
    EjbMovimientosRemote ejbM = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
    EjbInteresesRemote ejbI = new sis.ejb.AccesoEJB().inicializaEjbIntereses();
    EjbPrestamosRemote ejbP = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
    EjbParticipantesRemote ejbPart = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    
    if(((String)parametrosB.get("40")).equals("9")){ // Límite calculadora por descuentos mensuales
    try {
        String revision = "";
        ObjSaldosMovimientosFA osmfa = null;
        ObjConstanteSistema constanteSistema = ejbParametros.obtenerConstanteSistema(2); // El mínimo a solicitar
        ObjConstanteSistema mesesLimitePrestamo = ejbParametros.obtenerConstanteSistema(7); // El mínimo a solicitar
        
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Minimo a solicitar : " + constanteSistema);
        
        double tuSalarioMensual = request.getParameter("tuSalarioMensual")==null?0.0:Double.parseDouble(request.getParameter("tuSalarioMensual"));
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Salario mensual : " + tuSalarioMensual);

        double salarioMinimo = Double.parseDouble((String)parametrosB.get("126"));
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Salario minimo : " + salarioMinimo);
        
        double diasMes = 30.0;
        double salarioMinimoMensual = salarioMinimo*diasMes;
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Salario minimo mensual (salarioMinimo*30) : " + salarioMinimoMensual);

        
        double subTotal = 0.0;
        if(tuSalarioMensual > 0)
            subTotal = tuSalarioMensual - salarioMinimoMensual;
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: SalarioMensual - Salario minimo mensual (subtotal) : " + subTotal);

        double subTotal30 = (subTotal * 30.0) / 100;
        
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: (subTotal * 30.0) / 100 : " + subTotal30);

        
        int mesesACumplir = Integer.parseInt((String)parametrosB.get("36")); //Se debe definir que sean 3 meses
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: mesesACumplir : " + mesesACumplir);

        //String periodicidad = (String)parametrosB.get("5"); Antes era sólo esta línea, así, ya que se tomaba la periodicidad de aportación general de la empresa, según sus reglas. Ahora será individual:
        String[] datosClasificacion = objParticipante.getPasswordOriginal().split("\\.");
        String periodicidad = (String)parametrosB.get("5"); // Por default tomará la periodicidad que viene en las reglas de aportación de la empresa. O bien, si el valor guardado en el participante, tiene un 0 (porque así se lo ingresaron en el archivo de aportaciones)
        
        try{
            if(datosClasificacion[2].equals("1")) {
                periodicidad = "Semanal";
            } else if(datosClasificacion[2].equals("2")) {
                periodicidad = "Quincenal";
            } else if(datosClasificacion[2].equals("3")) {
                periodicidad = "Mensual";
            }
        }catch(Exception e){
            revision = "No se ha dado de alta el tipo de nomina. Verificar con RH.";
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: No se ha dado de alta el tipo de nomina. Verificar con RH. ");
        }
        
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: periodicidad : " + periodicidad);
        
        String tasa = (String)parametrosB.get("8");
        double tasaDiaria = Double.parseDouble(tasa)/30; //Es mensual el proceso
        double diasPorAnio = Double.parseDouble((String)parametrosB.get("181"));
        int numeroDeDias = ejbI.numeroDias(periodicidad,diasPorAnio);
        
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: tasa : " + tasa);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: tasaDiaria : " + tasaDiaria);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: diasPorAnio : " + diasPorAnio);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: mesesACumplir : " + numeroDeDias);
        
        ObjCuenta cuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(objParticipante.getIdParticipante(), plan);
        
        String valorFechaIngreso = ejbPart.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 47); //47: Fecha de Ingreso
        
        
        long fechaIngreso =  valorFechaIngreso.equals("")?0:HerramientasFecha.convierteCadenaALong(valorFechaIngreso);
        if(fechaIngreso == 0) { //No le han ingresado la fecha de ingreso
            revision = "NO LE HAN ASIGNADO UNA FECHA DE INGRESO, FAVOR DE CONSULTARLO CON EL ADMINISTRADOR.";
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: NO LE HAN ASIGNADO UNA FECHA DE INGRESO, FAVOR DE CONSULTARLO CON EL ADMINISTRADOR.");
        }else{
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: valorFechaIngreso : " + valorFechaIngreso);
        }

        
        int meses = HerramientasFecha.calculaDiferenciaDeDiasEnMeses(hoy, new Date(fechaIngreso));
        int diasValidacion = HerramientasFecha.calculaDiferenciaDeFechas(hoy, new Date(fechaIngreso));
        
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: meses (hoy entre fecha de ingreso) : " + meses);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: diasValidacion (hoy entre fecha de ingreso) : " + diasValidacion);

        
        int anios = 0;
        double ultimaApo = 0.0;
        double ultimoDescPrestamo = 0.0;
        double totalDesc = 0.0;
        double saldoDePrestamos = 0.0;
        
        
        int prestamosDeParticipante = 0;
       
        if( ((String)parametrosB.get("245")).equals("No") ){ //se calculan los prestamos del participante
                       
            prestamosDeParticipante = ejbP.obtieneNumeroPrestamosCondedidosOEnEspera(objParticipante, plan);
        }else{
                      
            prestamosDeParticipante = ejbP.obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(objParticipante, plan);
        }
      
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: prestamosDeParticipante : " + prestamosDeParticipante);
                
        int numMaxDePrestamos = Integer.parseInt((String)parametrosB.get("42"));
       
        
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: numMaxDePrestamos : " + numMaxDePrestamos);
       
      
        
        if(prestamosDeParticipante < numMaxDePrestamos) { //TODO: Quitar el =
            if(meses < mesesACumplir) {
                revision = "POR EL MOMENTO NO SE PUEDEN SOLICITAR PRÉSTAMOS. LA ANTIGÜEDAD DEBE SER MAYOR A " + mesesACumplir + " MESES.";
                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: POR EL MOMENTO NO SE PUEDEN SOLICITAR PRÉSTAMOS. LA ANTIGÜEDAD DEBE SER MAYOR A " + mesesACumplir + " MESES. - Se tiene actualmente " + meses);

               
            } else {

                while(meses > 12) {
                    meses -= 12;
                    anios++;
                }
                
                if(meses == 12){
                    anios++;
                    meses = 0;
                }
                
                if(tuSalarioMensual > 0) {
                    try{
                        ultimaApo = Double.parseDouble(ejbPart.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 59));
                        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: ultimaApo :" + ultimaApo);
                    }catch(Exception e){
                        
                    }
                    try{
                        ultimoDescPrestamo = Double.parseDouble(ejbPart.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 60));
                        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: ultimoDescPrestamo(60) :" + ultimoDescPrestamo);
                    }catch(Exception e){
                        
                    }
                    try{
                        ultimoDescPrestamo += Double.parseDouble(ejbPart.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 61));
                        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: ultimoDescPrestamo+=ultimoDescPrestamo(61) :" + ultimoDescPrestamo);
                    }catch(Exception e){
                        
                    }

                    if(periodicidad.equals("Semanal")) { //Elevamos al mes:
                        ultimaApo *= 4;
                        ultimoDescPrestamo *= 4;
                        
                        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: ultimaApo *= 4 : " + ultimaApo);
                        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: ultimoDescPrestamo *= 4 : " + ultimoDescPrestamo);
                    } else if(periodicidad.equals("Quincenal")) {
                        ultimaApo *= 2;
                        ultimoDescPrestamo *= 2;
                        
                        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: ultimaApo *= 2 : " + ultimaApo);
                        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: ultimoDescPrestamo *= 2 : " + ultimoDescPrestamo);
                    } else if(periodicidad.equals("Bimestral")) {
                        ultimaApo *= 0.5;
                        ultimoDescPrestamo *= 0.5;
                        
                        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: ultimaApo *= 0.5 : " + ultimaApo);
                        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: ultimoDescPrestamo *= 0.5 : " + ultimoDescPrestamo);
                    }
                    totalDesc = ultimaApo + ultimoDescPrestamo;
                    capacidadPago = subTotal30 - totalDesc;
                    osmfa = ejbM.obtenSaldosParticipanteFA(objParticipante.getIdParticipante(), objParticipante.getIdGrupo());
                    saldoDePrestamos = osmfa.getSaldoNetoPrestamos();
                    
                        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: totalDesc = ultimaApo + ultimoDescPrestamo : " + totalDesc);
                        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: capacidadPago = subTotal30 - totalDesc : " + capacidadPago);
                        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: saldoDePrestamos : " + saldoDePrestamos);
                }
            }
        } 
        
       else {
            revision = "POR EL MOMENTO NO SE PUEDEN SOLICITAR PRÉSTAMOS. NO SE PUEDEN PEDIR MÁS DE " + numMaxDePrestamos + " PRÉSTAMOS. USTED TIENE " + prestamosDeParticipante;
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: " + revision);
        }
        
      
        if(fechaIngreso == 0) { //No le han ingresado la fecha de ingreso (Volvemos a hacer la comparación pero ahora para resetear la antigüedad)
            meses = 0;
            anios = 0;
        }
        %>
        <script type="text/javascript">
            
            function createRequestObject(){
                var peticion;
                /*var browser = navigator.appName;
                if(browser == "Microsoft Internet Explorer"){
                    peticion = new ActiveXObject("Microsoft.XMLHTTP");
                }else{
                    peticion = new XMLHttpRequest();
                }*/
                if (window.XMLHttpRequest) {
                    peticion = new XMLHttpRequest();
                } else if (window.ActiveXObject) {
                    peticion = new ActiveXObject("MSXML2.XMLHTTP.3.0");
                }

                return peticion;
            }
            function getConIntereses(url){
                var http = new Array();
                var act = new Date();
                http[act] = createRequestObject();
                http[act].open('get', url);
                http[act].onreadystatechange = function() {
                    if (http[act].readyState == 4) {
                        if (http[act].status == 200 || http[act].status == 304) {
                            var texto
                            texto = http[act].responseText
                            var DivDestino = document.getElementById("div2");
                            DivDestino.innerHTML = "<div id='div2'>$"+formatNumber(texto, 2, [',', "'", '.'])+"</div>";
                        }
                    }
                }
                http[act].send(null);
            }
            function getConIntereses2(url){
                var http = new Array();
                var act = new Date();
                http[act] = createRequestObject();
                http[act].open('get', url);
                http[act].onreadystatechange = function() {
                    if (http[act].readyState == 4) {
                        if (http[act].status == 200 || http[act].status == 304) {
                            var texto
                            texto = http[act].responseText
                            var DivDestino = document.getElementById("div3");
                            DivDestino.innerHTML = "<div id='div3'>$"+formatNumber(texto, 2, [',', "'", '.'])+"</div>";
                            
                            var DivDestinoOculto = document.getElementById("div33");
                            DivDestinoOculto.innerHTML = texto;
                            //La siguiente condición se hace aquí debido a que en el método "calcula" (del combo) por alguna razón (probablemente porque aún no se asigna el resultado), se comparaba después, y no en el momento en que se cambia el valor
                            if(parseFloat(DivDestinoOculto.innerHTML) > parseFloat(document.getElementById('cp').innerHTML)) { //Si el desc. x mes es mayor a la Capacidad de Pago, no permitirá solicitar el préstamo
                                document.getElementById('mensajeTope3').style.display="";
                                document.getElementById('mensajeTope3').innerHTML = "<div id='mensajeTope3'>DISMINUYA EL IMPORTE DE SU PRESTAMO<BR/>EL IMPORTE DEL DESCUENTO MENSUAL CON INTERESES REBASA SU CAPACIDAD DE PAGO</div>"
                                if(document.getElementById('mensajeTope2').style.display == "") { //Si está el mensaje de que no puede pedir más de lo especificado por la empresa, entonces:
                                    document.getElementById('mensajeTope3').style.display="none"; //No se mostrará este mensaje, ya que no hace sentido decirle que siga disminuyendo su solicitud
                                }
                                document.getElementById('crono').style.display="none";
                                document.getElementById('solicitar').style.display="none";
                            } else {
                                document.getElementById('mensajeTope3').style.display="none";
                                document.getElementById('crono').style.display="";
                                document.getElementById('solicitar').style.display="";
                            }
                        }
                    }
                }
                http[act].send(null);
            }
            
            function compSolicitud(Tecla) {
                Tecla = (Tecla) ? Tecla: window.event;
                input = (Tecla.target) ? Tecla.target :
                Tecla.srcElement;
                if (Tecla.type == "keyup") {
                    if (input.value) {
                        getDivInteresesSolicitud("comparacion.jsp?monto=" + (input.value)+"&numeroPagos="+document.getElementById('plazos').value+"&tasaDiara=<%=tasaDiaria%>&diasPorAnio=<%=(String)parametrosB.get("181")%>&numeroDias=<%=numeroDeDias%>&periodicidad=<%=periodicidad%>");
                        getDivDescSolicitud("comparacion2.jsp?monto=" + (input.value)+"&numeroPagos="+document.getElementById('plazos').value+"&tasaDiara=<%=tasaDiaria%>&diasPorAnio=<%=(String)parametrosB.get("181")%>&numeroDias=<%=numeroDeDias%>&periodicidad=<%=periodicidad%>");
                        
                        if(parseFloat(input.value) > parseFloat(document.getElementById('div11').innerHTML)) { //Si el monto que escribe el participante (solicitud) es mayor al prestamo que se le indica que puede pedir (según los meses), entonces se lengthdirá que no puede
                            document.getElementById('mensajeTope2').style.display="";
                            document.getElementById('mensajeTope2').innerHTML = "<div id='mensajeTope2'>NO PUEDE PEDIR MÁS DEL IMPORTE DEL PRÉSTAMO</div>"
                            document.getElementById('crono').style.display="none";
                            document.getElementById('solicitar').style.display="none";
                        } else if(parseFloat(input.value) < <%=Double.parseDouble(constanteSistema.getValor())%>){
                            document.getElementById('mensajeTope2').style.display="";
                            document.getElementById('mensajeTope2').innerHTML = "<div id='mensajeTope2'>NO PUEDE PEDIR MENOS DE <%=df.format(Double.parseDouble(constanteSistema.getValor()))%></div>"
                            document.getElementById('crono').style.display="none";
                            document.getElementById('solicitar').style.display="none";
                        } else {
                            document.getElementById('mensajeTope2').style.display="none";
                            document.getElementById('crono').style.display="";
                            document.getElementById('solicitar').style.display="";
                        }
                    }
                }
            }
            function getDivInteresesSolicitud(url){
                var http = new Array();
                var act = new Date();
                http[act] = createRequestObject();
                http[act].open('get', url);
                http[act].onreadystatechange = function() {
                    if (http[act].readyState == 4) {
                        if (http[act].status == 200 || http[act].status == 304) {
                            var texto
                            texto = http[act].responseText
                            var DivDestino = document.getElementById("div2Solicitud");
                            DivDestino.innerHTML = "<div id='div2Solicitud'>$"+formatNumber(texto, 2, [',', "'", '.'])+"</div>";
                        }
                    }
                }
                http[act].send(null);
            }
            function getDivDescSolicitud(url){
                var http = new Array();
                var act = new Date();
                http[act] = createRequestObject();
                http[act].open('get', url);
                http[act].onreadystatechange = function() {
                    if (http[act].readyState == 4) {
                        if (http[act].status == 200 || http[act].status == 304) {
                            var texto
                            texto = http[act].responseText
                            var DivDestino = document.getElementById("div3Solicitud");
                            DivDestino.innerHTML = "<div id='div3Solicitud'>$"+formatNumber(texto, 2, [',', "'", '.'])+"</div>";
                            var DivDestinoOculto = document.getElementById("div3SolicitudOculto");
                            DivDestinoOculto.innerHTML = "<div id='div3SolicitudOculto'>"+texto+"</div>";
                            
                            var DivDestinoOculto = document.getElementById("div3SolicitudOculto");
                            DivDestinoOculto.innerHTML = texto;
                            //La siguiente condición se hace aquí debido a que en el método "compSolicitud" por alguna razón, se comparaba después, y no en el momento en que se tecleaba
                            if(parseFloat(DivDestinoOculto.innerHTML) > parseFloat(document.getElementById('cp').innerHTML)) { //Si el desc. x mes (que se acaba de calcular con getDivDescSolicitud) es mayor a la Capacidad de Pago, no permitirá solicitar el préstamo
                                document.getElementById('mensajeTope3').style.display="";
                                document.getElementById('mensajeTope3').innerHTML = "<div id='mensajeTope3'>DISMINUYA EL IMPORTE DE SU PRESTAMO<BR/>EL IMPORTE DEL DESCUENTO MENSUAL CON INTERESES REBASA SU CAPACIDAD DE PAGO</div>"
                                document.getElementById('crono').style.display="none";
                                document.getElementById('solicitar').style.display="none";
                            } else {
                                document.getElementById('mensajeTope3').style.display="none";
                                if(document.getElementById('mensajeTope2').style.display == "none") { //Si el mensaje de que no puede pedir más del importe del préstamo, no se ha mostrado, entonces podrá mostrar el cronograma y podrá solicitar el préstamo
                                    document.getElementById('crono').style.display="";
                                    document.getElementById('solicitar').style.display="";
                                } else { //Si no (si está el mensajeTope2, quiere decir que hubo un error), entonces no mostrará estas posibilidades
                                    document.getElementById('crono').style.display="none";
                                    document.getElementById('solicitar').style.display="none";
                                }
                            }
                        }
                    }
                }
                http[act].send(null);
            }
            
            
            function calcula(meses) {
                document.getElementById('mensajeTope2').style.display="none"; 
                if(meses.value=='0') {
                    //Solicitud sugerida (por el combobox)
                    document.getElementById('crono').style.display="none";
                    document.getElementById('solicitar').style.display="none";
                    //document.getElementById('mensajeTope').style.display="none";
                    document.getElementById('div1').innerHTML = '$0.00';
                    document.getElementById('div2').innerHTML = '$0.00';
                    document.getElementById('div3').innerHTML = '$0.00';
                    document.getElementById('div11').innerHTML = '0';
                    document.getElementById('div33').innerHTML = '0';
                    
                    //Solicitud capturada
                    document.getElementById('mensajeTope2').style.display="none"; 
                    document.getElementById('mensajeTope3').style.display="none"; 
                    document.getElementById('div2Solicitud').innerHTML = ' ';
                    document.getElementById('div3Solicitud').innerHTML = ' ';
                    document.getElementById('div3SolicitudOculto').innerHTML = '0';
                } else {
                    var importe = meses.value * document.getElementById('cp').innerHTML; //Importe que puede solicitar (según la selección del plazo-combo)
                    if((importe)>(document.getElementById('mp').innerHTML)) { //Si lo que quiere pedir, según el plazo, es mayor a su máximo a prestar, entonces no podrá solicitar
                        document.getElementById('div1').innerHTML = '$'+formatNumber(document.getElementById('mp').innerHTML, 2, [',', "'", '.']);
                        document.getElementById('div11').innerHTML = document.getElementById('mp').innerHTML;
                        document.forma_solicitud.solicitud.value = formatNumber(document.getElementById('mp').innerHTML, 2, ['', "'", '.']);
                        document.getElementById('div2').innerHTML = getConIntereses("comparacion.jsp?monto=" + (document.getElementById('mp').innerHTML)+"&numeroPagos="+meses.value+"&tasaDiara=<%=tasaDiaria%>&diasPorAnio=<%=(String)parametrosB.get("181")%>&numeroDias=<%=numeroDeDias%>&periodicidad=<%=periodicidad%>");
                        document.getElementById('div3').innerHTML = getConIntereses2("comparacion2.jsp?monto=" + (document.getElementById('mp').innerHTML)+"&numeroPagos="+meses.value+"&tasaDiara=<%=tasaDiaria%>&diasPorAnio=<%=(String)parametrosB.get("181")%>&numeroDias=<%=numeroDeDias%>&periodicidad=<%=periodicidad%>");
                        //document.getElementById('mensajeTope').style.display="";
                    } else {
                        //document.getElementById('mensajeTope').style.display="none";
                        document.getElementById('div1').innerHTML = '$'+formatNumber(importe, 2, [',', "'", '.']);
                        document.getElementById('div11').innerHTML = importe;
                        document.forma_solicitud.solicitud.value = formatNumber(importe, 2, ['', "'", '.']);
                        document.getElementById('div2').innerHTML = getConIntereses("comparacion.jsp?monto=" + (importe)+"&numeroPagos="+meses.value+"&tasaDiara=<%=tasaDiaria%>&diasPorAnio=<%=(String)parametrosB.get("181")%>&numeroDias=<%=numeroDeDias%>&periodicidad=<%=periodicidad%>");
                        document.getElementById('div3').innerHTML = getConIntereses2("comparacion2.jsp?monto=" + (importe)+"&numeroPagos="+meses.value+"&tasaDiara=<%=tasaDiaria%>&diasPorAnio=<%=(String)parametrosB.get("181")%>&numeroDias=<%=numeroDeDias%>&periodicidad=<%=periodicidad%>");
                    }
                    document.getElementById('crono').style.display="";
                    document.getElementById('solicitar').style.display=""; //Se muestra el cronograma y podrá solicitar el préstamo, pero si se cumple la sig condición...

                    if(document.forma_solicitud.solicitud.value < <%=Double.parseDouble(constanteSistema.getValor())%>) { //El importe es menor al especificado en las constantes de la empresa
                        document.getElementById('mensajeTope2').style.display="";
                        document.getElementById('mensajeTope2').innerHTML = "<div id='mensajeTope2'>NO PUEDE PEDIR MENOS DE <%=df.format(Double.parseDouble(constanteSistema.getValor()))%></div>"
                        document.getElementById('crono').style.display="none";
                        document.getElementById('solicitar').style.display="none";
                    }
                }
                //Cada que cambie el combobox, haremos un limpiado de los valores de la solicitud real, para que se puedan volver a calcular adecuadamente
                //document.getElementById('mensajeTope2').style.display="none"; 
                document.getElementById('mensajeTope3').style.display="none"; 
                document.getElementById('div2Solicitud').innerHTML = ' ';
                document.getElementById('div3Solicitud').innerHTML = ' ';
                document.getElementById('div3SolicitudOculto').innerHTML = '0';
            }
            function enviaCronograma(id, nombre, monto, tasa, comision, numeroDePagos, formaDeDeposito){
                //alert(id + ', ' + nombre + ', ' + monto + ', ' + tasa + ', ' + comision + ', ' + numeroDePagos + ', ' + formaDeDeposito);
                cad="../operacionPrestamos/cronogramasConLog.jsp?idParticipante="+id+"&nombre="+nombre+"&grupo=<%=objParticipante.getIdGrupo()%>&plan=<%=plan%>&monto="+monto+"&tasa="+tasa+"&comision="+comision+"&numeroPagos="+numeroDePagos+"&formaDeDeposito="+formaDeDeposito+"&fecha=<%=hoy.getTime()%>";
                window.open(cad,'_blank','width=810,height=800,resizable=yes,scrollbars=yes,menubar=yes');
            }
            
        </script>
        <br/>
        <br/>
        <br/>
        <body>
        <table width="60%" bgcolor="#0089CF" align="center">
            <tr><td class="Subseccion">&nbsp;&nbsp;<b>SOLICITUD DE PRÉSTAMO</b></td></tr>
            <tr>
                <td bgcolor="#FFFFFF">
                <br/>
                <center>
                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                        <FORM NAME="forma_validacion" METHOD="post">
                        <TR>
                            
                <% String msjEnSolDePrestamos=(String)(parametrosB.get("260"));

                if((msjEnSolDePrestamos.equals("")) || (msjEnSolDePrestamos.equals(" ") )){

                }else{
                %>   

              <tr>
                  <td align="center" colspan="3" style="background-color: #FF0000; "><b><span class="TextGral" style="color: white "><%=msjEnSolDePrestamos%></span></b></td>
              </tr>
              <% }%>
    
                            <TD BGCOLOR="#C9E0ED" align="left">
                                <SPAN CLASS="lista"><B>FECHA DE INGRESO A LA EMPRESA:</B></SPAN>
                            </TD>
                            <TD BGCOLOR='#C9E0ED' align='left'><SPAN CLASS='lista'><B><%=HerramientasFecha.convierteLongACadenaCorta(fechaIngreso)%></B></SPAN></TD>
                            <TD BGCOLOR="#FFFFFF">
                                <SPAN CLASS="lista">&nbsp;</SPAN>
                            </TD>
                            <TD BGCOLOR="#C9E0ED" align="right">
                                <SPAN CLASS="lista"><B>ANTIGÜEDAD:</B></SPAN>
                            </TD>
                            <TD BGCOLOR="#C9E0ED" align="center">
                                <SPAN CLASS="lista"><B><%=anios%> Año(s)</B></SPAN><BR/>
                                <SPAN CLASS="lista"><B><%=meses%> Meses</B></SPAN>
                            </TD>
                        </TR>
                           <%if(!revision.equals("")) {%>
                        <TR>
                            <TD BGCOLOR="#C9E0ED" ALIGN="center" COLSPAN="5">
                                <SPAN CLASS="listaMensaje"><%=revision%></SPAN>
                            </TD>
                        </TR>
                        <%} else {%>
                        
                        <TR>
                            <TD BGCOLOR="#C9E0ED" ALIGN="center" COLSPAN="5">
                                <SPAN CLASS="lista"><B>DATOS DEL EMPLEADO</B></SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                <SPAN CLASS="lista"><B>Captura tu salario mensual: </B></SPAN>
                            </TD>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="2">
                                <SPAN CLASS="lista">
                                    <input type="text" size="15" name="tuSalarioMensual" id="tuSalarioMensual" value="<%=tuSalarioMensual%>" onkeypress="return float_data(this.id);" />
                                </SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                <SPAN CLASS="lista">Menos salario mínimo mensual: </SPAN>
                            </TD>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="2">
                                <SPAN CLASS="lista"><%=df.format(salarioMinimoMensual)%></SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                <SPAN CLASS="lista">Subtotal: </SPAN>
                            </TD>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="2">
                                <SPAN CLASS="lista"><%=df.format(subTotal)%></SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                <SPAN CLASS="lista">30% del Subtotal: </SPAN>
                            </TD>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="2">
                                <SPAN CLASS="lista"><%=df.format(subTotal30)%></SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" COLSPAN="5">
                                <SPAN CLASS="lista">&nbsp;</SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                <SPAN CLASS="lista">Aportación a la Caja de Ahorro: </SPAN>
                            </TD>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="2">
                                <SPAN CLASS="lista"><%=df.format(ultimaApo)%></SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                <SPAN CLASS="lista">Descuento Préstamo(s): </SPAN>
                            </TD>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="2">
                                <SPAN CLASS="lista"><%=df.format(ultimoDescPrestamo)%></SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                <SPAN CLASS="lista"><B>Total de Descuentos: </B></SPAN>
                            </TD>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="2">
                                <SPAN CLASS="lista"><B><%=df.format(totalDesc)%></B></SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                <SPAN CLASS="lista"><B>Capacidad de Pago: </B></SPAN>
                            </TD>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="1">
                                <SPAN CLASS="lista"><B><%=df.format(capacidadPago)%></B></SPAN>
                                <div id="cp" style="display: none;"><%=capacidadPago%></div>
                            </TD>
                            <TD BGCOLOR="#FFFFFF" ALIGN="right" COLSPAN="1">
                                <SPAN CLASS="lista">
                                    <input type="image"src="../imagenes/imagenesMonex/botonCalcular.gif" value="Calcular">
                                </SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="right" COLSPAN="5">
                                <SPAN CLASS="listaMensaje"><B>Oprima el botón CALCULAR para continuar</B></SPAN>
                            </TD>
                        </TR>
                        </FORM>
                        <%if(capacidadPago <= 0 && (request.getParameter("tuSalarioMensual")!=null)) {%>
                            <TR>
                                <TD BGCOLOR="#FFFFFF" COLSPAN="5">
                                    <SPAN CLASS="lista">&nbsp;</SPAN>
                                </TD>
                            </TR>
                            <TR>
                                <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="5">
                                    <SPAN CLASS="listaMensaje"><B>POR EL MOMENTO TU SALDO NO PERMITE SOLICITAR PRÉSTAMOS. GRACIAS.</B></SPAN>
                                </TD>
                            </TR>
                        <%} else if (capacidadPago > 0 && (request.getParameter("tuSalarioMensual")!=null)) {
                            int mesesPermitidosASolicitar = 0;
                            
                            if(diasValidacion < 365) {
                                mesesPermitidosASolicitar = 1;//Menor a un año
                                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: diasValidacion < 365 : " + mesesPermitidosASolicitar);
                            } else if(diasValidacion >= 365 && diasValidacion <1825) {
                                mesesPermitidosASolicitar = 2;//Mayor a un año y hasta 4
                                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: diasValidacion >= 365 && diasValidacion <1825 : " + mesesPermitidosASolicitar);
                            } else if(diasValidacion >= 1825 && diasValidacion <3650) {
                                mesesPermitidosASolicitar = 3;
                                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: diasValidacion >= 1825 && diasValidacion <3650 : " + mesesPermitidosASolicitar);
                            } else if(diasValidacion >= 3650) {
                                mesesPermitidosASolicitar = 4;
                                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: diasValidacion >= 3650 : " + mesesPermitidosASolicitar);
                            }
                            
                            double maximoAPrestar = tuSalarioMensual*mesesPermitidosASolicitar;
                            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: maximoAPrestar = tuSalarioMensual*mesesPermitidosASolicitar : " + maximoAPrestar);
                            
                            maximoAPrestar = maximoAPrestar - saldoDePrestamos;
                            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: maximoAPrestar = maximoAPrestar - saldoDePrestamos : " + maximoAPrestar);
                                %>
                            <TR>
                                <TD BGCOLOR="#FFFFFF" COLSPAN="5">
                                    <SPAN CLASS="lista">&nbsp;</SPAN>
                                </TD>
                            </TR>
                            <TR>
                                <TD BGCOLOR="#C9E0ED" ALIGN="center" COLSPAN="5">
                                    <SPAN CLASS="lista"><B>SOLICITAR PRÉSTAMO</B></SPAN>
                                </TD>
                            </TR>
                            <%if(mesesPermitidosASolicitar > 3) {%>
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                        <SPAN CLASS="lista">&nbsp;</SPAN>
                                    </TD>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                        <SPAN CLASS="listaMensaje"><B>PRÉSTAMO ESPECIAL</B></SPAN>
                                    </TD>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                        <SPAN CLASS="lista">&nbsp;</SPAN>
                                    </TD>
                                </TR>
                            <%}%>
                            <TR>
                                <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                    <SPAN CLASS="lista">&nbsp;</SPAN>
                                </TD>
                                <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                    <SPAN CLASS="lista"><B>Meses</B></SPAN>
                                </TD>
                                <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                    <SPAN CLASS="lista"><B>Cantidad</B></SPAN>
                                </TD>
                            </TR>
                            <TR>
                                <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                    <SPAN CLASS="lista"><B>Máximo a Prestar werwer:</B></SPAN>
                                </TD>
                                <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                    <SPAN CLASS="lista"><B><%=mesesPermitidosASolicitar%></B></SPAN>
                                </TD>
                                <TD BGCOLOR="#FFFFFF" ALIGN="right" COLSPAN="1">
                                    <SPAN CLASS="lista"><B><%=df.format(maximoAPrestar+saldoDePrestamos)%></B></SPAN>
                                </TD>
                            </TR>
                            <TR>
                                <TD BGCOLOR="#FFFFFF" ALIGN="right" COLSPAN="4">
                                    <SPAN CLASS="lista"><B>Saldo Préstamo Actual:</B></SPAN>
                                </TD>
                                <TD BGCOLOR="#FFFFFF" ALIGN="right" COLSPAN="1">
                                    <SPAN CLASS="lista"><B><%=df.format(saldoDePrestamos)%></B></SPAN>
                                </TD>
                            </TR>
                            <TR>
                                <TD BGCOLOR="#FFFFFF" ALIGN="right" COLSPAN="4">
                                    <SPAN CLASS="lista"><B>Total:</B></SPAN>
                                </TD>
                                <TD BGCOLOR="#FFFFFF" ALIGN="right" COLSPAN="1">
                                    <SPAN CLASS="lista"><B><%=df.format(maximoAPrestar)%></B></SPAN>
                                    <div id="mp" style="display: none;"><%=maximoAPrestar%></div>
                                </TD>
                            </TR>
                            <%if(maximoAPrestar <= 0) {%>
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" COLSPAN="5">
                                        <SPAN CLASS="lista">&nbsp;</SPAN>
                                    </TD>
                                </TR>
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="5">
                                        <SPAN CLASS="listaMensaje"><B>SU SALDO NO ES SUFICIENTE PARA SOLICITAR OTRO PRÉSTAMO.</B></SPAN>
                                    </TD>
                                </TR>
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" COLSPAN="5">
                                        <SPAN CLASS="lista">&nbsp;</SPAN>
                                    </TD>
                                </TR>
                            <%} else {%>
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" COLSPAN="5">
                                        <SPAN CLASS="lista">&nbsp;</SPAN>
                                    </TD>
                                </TR>
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="5">
                                        <SPAN CLASS="lista"><B>De acuerdo a su <U>Capacidad de Pago</U> usted puede solicitar:</B></SPAN>
                                    </TD>
                                </TR>
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" COLSPAN="5">
                                        <SPAN CLASS="lista">&nbsp;</SPAN>
                                    </TD>
                                </TR>
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="2">
                                        <SPAN CLASS="lista">&nbsp;</SPAN>
                                    </TD>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                        <SPAN CLASS="lista"><B>Préstamo</B></SPAN>
                                    </TD>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                        <SPAN CLASS="lista"><B>C/Intereses</B></SPAN>
                                    </TD>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                        <SPAN CLASS="lista"><B>Desc. por Mes</B></SPAN>
                                    </TD>
                                </TR>
                                <FORM NAME="forma_solicitud" METHOD="post" action="../participantesPrestamo/enviaSolicitudPrestamoBoehringer.jsp" onSubmit="return checkSubmit();">
                                <TR>
                                    
                                <% String msjEnSolDePrestamos2=(String)(parametrosB.get("260"));

                                if((msjEnSolDePrestamos2.equals("")) || (msjEnSolDePrestamos2.equals(" ") )){

                                }else{
                                %>   

                              <tr>
                                  <td align="center" colspan="3" style="background-color: #FF0000; "><b><span class="TextGral" style="color: white "><%=msjEnSolDePrestamos2%></span></b></td>
                              </tr>
                              <% }%>
    
                                    <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="2">
                                        <SPAN CLASS="lista">
                                            <SELECT name="plazos" id="plazos" onchange="calcula(this);">
                                                <option value="0">Elige Plazo...</option>
                                                <option value="1">1 Mes</option>
                                                <%for(int i=2; i<=Integer.parseInt((String)mesesLimitePrestamo.getValor()); i++) {%>
                                                <option value="<%=i%>"><%=i%> Meses</option>
                                                <%}%>
                                            </SELECT>
                                        </SPAN>
                                    </TD>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                        <SPAN CLASS="lista"><B><div id="div1" name="div1"></div></B></SPAN>
                                        <div id="div11" name="div11" style="display: none;"></div>
                                    </TD>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                        <SPAN CLASS="lista"><B><div id="div2" name="div2"></div></B></SPAN>
                                    </TD>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                        <SPAN CLASS="lista"><B><div id="div3" name="div3"></div></B></SPAN>
                                        <div id="div33" name="div33" style="display: none;"></div>
                                    </TD>
                                </TR>
                                <!--<TR>
                                    <TD BGCOLOR="#FFFFFF" COLSPAN="5" ALIGN="center">
                                        <div id="mensajeTope" style="display: none;">
                                            <SPAN CLASS="listaMensaje">NO SE PUEDE PRESTAR MÁS DEL IMPORTE MÁXIMO CON INTERESES</SPAN>
                                        </div>
                                    </TD>
                                </TR>-->
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" COLSPAN="5">
                                        <SPAN CLASS="lista">&nbsp;</SPAN>
                                    </TD>
                                </TR>
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="right" COLSPAN="2">
                                        <SPAN CLASS="lista"><B>Solicitud:</B></SPAN>
                                    </TD>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                        <SPAN CLASS="lista"><B>$<input type="text" name="solicitud" id="solicitud" size="10" onkeyup="compSolicitud(event)" onkeypress="return float_data(this.id);"/></B></SPAN>
                                    </TD>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                        <SPAN CLASS="lista"><B><div id="div2Solicitud" name="div2Solicitud"></div></B></SPAN>
                                    </TD>
                                    <TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="1">
                                        <SPAN CLASS="lista"><B><div id="div3Solicitud" name="div3Solicitud"></div></B></SPAN>
                                        <div id="div3SolicitudOculto" name="div3SolicitudOculto" style="display: none;"></div>
                                    </TD>
                                </TR>
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" COLSPAN="5" ALIGN="center">
                                        <SPAN CLASS="listaMensajeAlerta">
                                        <div id="mensajeTope2" style="display: none;"></div>
                                        <div id="mensajeTope3" style="display: none;"></div>
                                        </SPAN>
                                    </TD>
                                </TR>
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" COLSPAN="5" ALIGN="center">
                                        <div id="crono" style="display: none;">
                                            <SPAN CLASS="listaMensaje"><a href="#" onclick="enviaCronograma('<%=objParticipante.getIdParticipante()%>','<%=objParticipante.getNombre()%>',document.forma_solicitud.solicitud.value,<%=parametrosB.get("8")%>,<%=parametrosB.get("9")%>,document.getElementById('plazos').value,'Descuento vía nómina')">Ver Cronograma de Pagos</a></SPAN>
                                        </div>
                                    </TD>
                                </TR>
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" COLSPAN="5">
                                        <SPAN CLASS="lista">&nbsp;</SPAN>
                                    </TD>
                                </TR>
                                <input type="hidden" name="capacidadPago" value="<%=capacidadPago%>" />
                                <input type="hidden" name="fechaIngreso" value="<%=HerramientasFecha.convierteLongACadenaCorta(fechaIngreso)%>" />
                                <input type="hidden" name="antMeses" value="<%=meses%>" />
                                <input type="hidden" name="antAnios" value="<%=anios%>" />
                                <input type="hidden" name="tuSalarioMensual" value="<%=tuSalarioMensual%>" />
                                <input type="hidden" name="salarioMinimoMensual" value="<%=df.format(salarioMinimoMensual)%>" />
                                <input type="hidden" name="subTotal" value="<%=df.format(subTotal)%>" />
                                <input type="hidden" name="subTotal30" value="<%=df.format(subTotal30)%>" />
                                <input type="hidden" name="ultimaApo" value="<%=df.format(ultimaApo)%>" />
                                <input type="hidden" name="ultimoDescPrestamo" value="<%=df.format(ultimoDescPrestamo)%>" />
                                <input type="hidden" name="totalDesc" value="<%=df.format(totalDesc)%>" />
                                <input type="hidden" name="mesesPermitidosASolicitar" value="<%=mesesPermitidosASolicitar%>" />
                                <input type="hidden" name="tasaDiaria" value="<%=tasaDiaria%>" />
                                <input type="hidden" name="diasPorAnio" value="<%=((String)parametrosB.get("181"))%>" />
                                <input type="hidden" name="numeroDeDias" value="<%=numeroDeDias%>" />
                                <input type="hidden" name="plan" value="<%=plan%>" />
                                <input type="hidden" name="saldoDePrestamos" value="<%=saldoDePrestamos%>" />
                                <input type="hidden" name="periodicidad" value="<%=periodicidad%>" />
                                <TR>
                                    <TD BGCOLOR="#FFFFFF" COLSPAN="5" ALIGN="center">
                                        <div id="solicitar" style="display: none;">
                                        <!-- <SPAN CLASS="lista"><input type="image"src="../imagenes/imagenesMonex/boton_solicitar_prestamo.gif"  value="Solicitar Préstamo" /></SPAN> -->
                                        <SPAN CLASS="lista"><input type="submit" id="btsubmit" value="Solicitar" /></SPAN>
                                        </div>
                                    </TD>
                                </TR>
                                </FORM>
                            <%}%>
                        <%}%>
                        
                        <%}%>
                    </TABLE>
                </center>
                <br/>
                </td>
            </tr>
        </table>
        </body>
        <%
        }catch(Exception e){e.printStackTrace();}
    } else if(((String)parametrosB.get("40")).equals("10")){ // Calculadora EY
        
        long fechaSolicitudPrueba = new Date().getTime();
                
        if(null != request.getParameter("fechaSolicitudPrueba")){
            fechaSolicitudPrueba = HerramientasFecha.convierteCadenaCortaALong(request.getParameter("fechaSolicitudPrueba"));
        }        
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: fechaSolicitudPrueba : " + fechaSolicitudPrueba);
        
        hoy = new java.util.Date(fechaSolicitudPrueba);
        String fechaParametro = sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaSolicitudPrueba);
        

               
        String valorFechaIngreso = ejbPart.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 47); //47: Fecha de Ingreso
        String valorSalarioMensual = ejbPart.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 56); //56: Salario Mensual
        String valorSalarioNetoQuincenal = ejbPart.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 57); //57: Salario Neto Sueldo Quincenal
        String valorPorcentaje = ejbPart.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 58); //58: Porcentaje de Descuento Pensionada
        long fechaIngreso = valorFechaIngreso.equals("")?0:HerramientasFecha.convierteCadenaALong(valorFechaIngreso);
        double salarioMensual = valorSalarioMensual.equals("")?0.0:Double.parseDouble(valorSalarioMensual);
        double salarioNetoQuincenal = valorSalarioNetoQuincenal.equals("")?0.0:Double.parseDouble(valorSalarioNetoQuincenal);
        double porcentaje = valorPorcentaje.equals("")?0.0:Double.parseDouble(valorPorcentaje);
        long finFondo = Long.parseLong((String)parametrosB.get("2"));
        ObjConstanteSistema constanteSistema = ejbParametros.obtenerConstanteSistema(3); // El mínimo a solicitar
        double minCantidad = Double.parseDouble(constanteSistema.getValor());
        String mensajeDuda = ((ObjConstanteSistema)ejbParametros.obtenerConstanteSistema(4)).getValor();
        
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: valorFechaIngreso : " + valorFechaIngreso);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: salarioMensual : " + salarioMensual);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: salarioNetoQuincenal : " + salarioNetoQuincenal);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: porcentaje : " + porcentaje);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: finFondo : " + sis.neg.HerramientasFecha.convierteLongACadenaMedia(finFondo));
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: mínimo a solicitar : " + minCantidad);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: valorSalarioMensual : " + valorSalarioMensual);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: valorSalarioNetoQuincenal : " + valorSalarioNetoQuincenal);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: valorPorcentaje : " + valorPorcentaje);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: fechaIngreso : " + sis.neg.HerramientasFecha.convierteLongACadenaMedia(fechaIngreso));
        
        String revision ="";
        
        //Obteniendo las fechas de Mancera de los parámetros
        String fechaInicialMancera = (String)parametrosB.get("268");
        String fechasQuincenalesMancera = (String)parametrosB.get("269");
        ObjFechasMancera objFechasMancera = new ObjFechasMancera();
        objFechasMancera.setFechas(fechaInicialMancera, fechasQuincenalesMancera);
        
        //ACTUALIZAR CALENDARIO EY
        //Ultimo dia anio anterior 31/12/2018 (fin de dia)
        long ultimoMomentoDelAnioAnterior = sis.neg.HerramientasFecha.obtenFinAnioAnterior(objFechasMancera.getFechaInicialMancera());
        int anioActual = sis.neg.HerramientasFecha.obtenerAnioActual(objFechasMancera.getFechaInicialMancera());
        if(hoy.getTime() < ultimoMomentoDelAnioAnterior){
            revision = "SOLO SE PUEDEN SOLICITAR PRESTAMOS A PARTIR DEL 1 DE ENERO "+anioActual+".";
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: SOLO SE PUEDEN SOLICITAR PRESTAMOS A PARTIR DEL 1 DE ENERO 2016.");
        }
        
        
        int prestamosDeParticipante = 0;
                
        if( ((String)parametrosB.get("245")).equals("No") ){
            prestamosDeParticipante = ejbP.obtieneNumeroPrestamosCondedidosOEnEspera(objParticipante, plan);
        }else{
            prestamosDeParticipante = ejbP.obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(objParticipante, plan);
        }
        int numMaxDePrestamos = Integer.parseInt((String)parametrosB.get("42"));
        

        
//        Dato de prueba. Quitar al subir.
        //salarioNetoQuincenal = 10000.0;
        if(salarioNetoQuincenal <= 0){
            revision = "POR EL MOMENTO NO SE PUEDEN SOLICITAR PRÉSTAMOS, DEBIDO A CAPACIDAD DE PAGO NEGATIVA";
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: POR EL MOMENTO NO SE PUEDEN SOLICITAR PRÉSTAMOS, DEBIDO A CAPACIDAD DE PAGO NEGATIVA -> salarioNetoQuincenal <= 0");
        }
        
        if(prestamosDeParticipante >= numMaxDePrestamos) {
            revision = "DE ACUERDO A LOS ESTATUTOS DEL PLAN DE " + tituloPlanMensaje + ", NO ES POSIBLE OTORGAR MÁS DE " + numMaxDePrestamos + " PRESTAMO(S). ACTUALMENTE USTED TIENE " + prestamosDeParticipante + "  PRESTAMO(S) OTORGADO(S) O EN TRÁMITE.";
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: " + revision);
        } else {
            if(fechaIngreso == 0) { //No le han ingresado la fecha de ingreso
                revision = "NO LE HAN ASIGNADO UNA FECHA DE INGRESO, FAVOR DE CONSULTARLO CON EL ADMINISTRADOR.";
                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: " + revision);
            }
        }
        
        ObjCuenta cuenta = null;
        double ultimaApo = 0.0;
        double apoProyectada = 0.0;
        double MAX_A_PRESTAR = 0;
        
        try{
            MAX_A_PRESTAR = Double.parseDouble(((ObjConstanteSistema)ejbParametros.obtenerConstanteSistema(6)).getValor());
        }catch(Exception e){
            revision = "Verificar máximo a prestar.";
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: " + revision + " -> ejbParametros.obtenerConstanteSistema(6)).getValor()");
        }
        
        double MAX_A_AHORRAR = 0;
        
        try{
            MAX_A_AHORRAR = Double.parseDouble(((ObjConstanteSistema)ejbParametros.obtenerConstanteSistema(5)).getValor());
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: MAX_A_AHORRAR: " + MAX_A_AHORRAR);
        }catch(Exception e){
            revision = "Verificar máximo de ahorro.";
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: " + revision + " -> ejbParametros.obtenerConstanteSistema(5)).getValor()");
        }
        
        double max_a_prestar_meses = 0;
        
        int meses = 0, dias = 0;
        double salarioNeto30 = valorSalarioNetoQuincenal.equals("")?0.0:Double.parseDouble(valorSalarioNetoQuincenal);
        
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: salarioNeto30 -> " + salarioNeto30);
        //double salarioNeto30 = 10000;
        int quincenasProyectadas = 0;
        double maximoAPrestar = 0.0;
        double maxMeses = 0.0;
        double maxCantidad = 0.0;
        int mesesACumplir = Integer.parseInt((String)parametrosB.get("36"));
        
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Min de meses en el plan para solicitar prestamos -> " + mesesACumplir);

        
        double tasaDiaria = 0.0;
        int diasPorAnio = 0;
        int numeroDias = 0;
                        
        if(revision.equals("")) {
            
            meses = HerramientasFecha.calculaDiferenciaDeDiasEnMeses30(hoy, new Date(fechaIngreso));
            dias = HerramientasFecha.calculaDiferenciaDeFechas(hoy, new Date(fechaIngreso));
            
            if(dias == 180){
               meses = 6; 
            }
            
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: diasAntiguedadParticipante : " + dias);
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: mesesAntiguedadParticipante : " + meses);
                        
            if(meses < mesesACumplir) {
                revision = "POR EL MOMENTO NO SE PUEDEN SOLICITAR PRÉSTAMOS. LA ANTIGÜEDAD DEBE SER MAYOR A " + mesesACumplir + " MESES.";
                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: " + revision);
            }
            if(revision.equals("")) {
                
                quincenas = HerramientasFecha.getQuincenasEY(hoy, HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(finFondo)),objFechasMancera);

                cuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(objParticipante.getIdParticipante(), plan);
                ultimaApo = ejbM.ultimoMontoEspecificado(cuenta.getIdCuenta(), NegConstantes.movimientosFA.APORTACION_EMPLEADO)
                          + ejbM.ultimoMontoEspecificado(cuenta.getIdCuenta(), NegConstantes.movimientosFA.APORTACION_EMPRESA);
                long ultApoEmpleado = ejbM.obtenerFechaUltimoMovimiento(objParticipante.getIdParticipante(), objParticipante.getIdGrupo(), NegConstantes.movimientosFA.APORTACION_EMPLEADO);
                long ultApoEmpresa = ejbM.obtenerFechaUltimoMovimiento(objParticipante.getIdParticipante(), objParticipante.getIdGrupo(), NegConstantes.movimientosFA.APORTACION_EMPRESA);
                long fechaUltApo = ultApoEmpleado!=0?ultApoEmpleado:(ultApoEmpresa!=0?ultApoEmpresa:0); //Fecha de la última aportación (cualquiera de las dos aportaciones)
                quincenasProyectadas = HerramientasFecha.getQuincenasEYAportaciones(new java.util.Date(fechaUltApo), new java.util.Date(finFondo),objFechasMancera);
                
                if(quincenasProyectadas >24){
                    quincenasProyectadas = 24;
                }
                
                ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
                osmfa = ejbM.obtenSaldosParticipanteFA(objParticipante.getIdParticipante(), objParticipante.getIdGrupo());
                apoProyectada = (osmfa.apoEmpresa + osmfa.apoEmpleado) + (ultimaApo * quincenas);
                
                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: ultimaAportacion -> " + ultimaApo);
                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: fechaUltAportacion -> " + sis.neg.HerramientasFecha.convierteLongACadenaMedia(fechaUltApo));
                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: quincenasProyectadas (HerramientasFecha.getQuincenasEYAportaciones(new java.util.Date(fechaUltApo), new java.util.Date(finFondo))) -> " + quincenasProyectadas);
                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: apoProyectada ((osmfa.apoEmpresa + osmfa.apoEmpleado) + (ultimaApo * quincenas)) -> " + apoProyectada);
                 
                if(apoProyectada > MAX_A_AHORRAR) {
                    apoProyectada = MAX_A_AHORRAR;
                    log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: (apoProyectada > MAX_A_AHORRAR) -> apoProyectada = MAX_A_AHORRAR -> " + apoProyectada);
                }

                //Parametro de Límite de préstamos por rango (EY)
                String parametroRangoMeses = (String) parametrosB.get("266");
                if(parametroRangoMeses!=null){
                   
                    String[] rangosMesesSeparados = parametroRangoMeses.split(",");
                    for (int i = 0; i < rangosMesesSeparados.length; i++) {
                        String[] rangoMesesValor = rangosMesesSeparados[i].split("_");
                        String[] rangoMeses = rangoMesesValor[0].split("-");
                        double valor = Double.parseDouble(rangoMesesValor[1]);
                        int rangoMesInicial = Integer.parseInt(rangoMeses[0]);
                        if (rangoMeses[1].equals("*")) {
                            if (meses >= rangoMesInicial) {
                                maxMeses = valor;                               
                            }
                        } else {
                            int rangoMesFinal = Integer.parseInt(rangoMeses[1]);
                            if (meses >= rangoMesInicial && meses <= rangoMesFinal) {
                                
                                maxMeses = valor;                               
                            }
                        }
                    }
                }else{//En caso de que no esté definido el parámetro de Límite de préstamos por rango (EY)                   
                    if(meses >= 6 && meses <= 12) {
                        maxMeses = 1.0;
                    } else if(meses >= 13 && meses <= 24) {
                        maxMeses = 2.0;
                    } else if(meses >= 25 && meses <= 60) {
                        maxMeses = 2.5;
                    } else if(meses >= 61) {
                        maxMeses = 3.0;
                    }
                }
                
                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: maxMeses -> " + maxMeses);

                
                maximoAPrestar = (salarioNeto30 * quincenas)  + (apoProyectada * (100-porcentaje)/100);

                max_a_prestar_meses = salarioMensual * maxMeses;
                
                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: maximoAPrestar = (salarioNeto30 * quincenas)  + (apoProyectada * (100-porcentaje)/100) -> " + maximoAPrestar);
                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: max_a_prestar_meses = salarioMensual * maxMeses -> " + max_a_prestar_meses);
                
                if(maximoAPrestar > (salarioMensual * maxMeses) ){
                    maximoAPrestar = (salarioMensual * maxMeses);
                    log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: maximoAPrestar = (salarioMensual * maxMeses) -> " + maximoAPrestar);
                }
                
                if(maximoAPrestar > MAX_A_PRESTAR) {
                    maxCantidad = MAX_A_PRESTAR;
                    log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: (maximoAPrestar > MAX_A_PRESTAR) true maxCantidad = MAX_A_PRESTAR -> " + maxCantidad);
                } else {
                    maxCantidad = maximoAPrestar;
                    log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: (maximoAPrestar > MAX_A_PRESTAR) false maxCantidad = maximoAPrestar -> " + maxCantidad);
                }
                
                
                tasaDiaria = ejbI.obtenerTasaDiaria(((String)parametrosB.get("69")),(Double.parseDouble((String)parametrosB.get("8"))),Double.parseDouble((String)parametrosB.get("181")));
                diasPorAnio = Integer.parseInt((String)parametrosB.get("181"));
                numeroDias = ejbI.numeroDias(((String)parametrosB.get("5")),diasPorAnio);

            }

        }
    %>
    <script type="text/javascript">
      
        function calculaMontos(seleccion) {

            var solicitud = parseFloat(document.getElementById('solicitudMonto').value);
            var porLiquidacion =  0;
            var porNomina =  0;
            var maxPorNomina = parseFloat("<%=apoProyectada%>");
            var divDestino2 = document.getElementById("cubrirPorLiquidacion");
            
            if(seleccion.checked == true){

                if(solicitud > maxPorNomina){
                    
                    if(<%=maxMeses%> < 2.5) {
                        porLiquidacion = maxPorNomina;
                        porNomina = solicitud-porLiquidacion;
                        valorPorNomina = porNomina;
                        valorPorLiquidacion = porLiquidacion;
                    }else{    
                        porLiquidacion = maxPorNomina;
                        porNomina = solicitud-porLiquidacion;
                        valorPorNomina = porNomina;
                        valorPorLiquidacion = porLiquidacion;
                    }
                    
                }else{
                 
                    var porc2_5Meses = 0.25;
                    <%String parametro267 = ((String)parametrosA.get("267"));%>
                    if(<%=parametro267%>!==null){
                       <% double porc2_5Meses = Double.parseDouble((String)parametrosA.get("267"))/100;%>
                         porc2_5Meses = <%=porc2_5Meses%>
                    }
                    if(<%=maxMeses%> < 2.5) {
                        porNomina = solicitud * porc2_5Meses;
                        porLiquidacion = solicitud * 0.75;
                        valorPorNomina = porNomina;
                        valorPorLiquidacion = porLiquidacion;
                    }else{
                        porLiquidacion = solicitud;
                        valorPorNomina = 0;
                        valorPorLiquidacion = porLiquidacion;
                    }

                }
                
                document.getElementById("cubrirPorNomina").value = porNomina;
                divDestino2.innerHTML = "<div id='cubrirPorLiquidacion'>$"+formatNumber((valorPorLiquidacion), 2, [',', "'", '.'])+"</div>";
                document.getElementById("cubrirPorLiquidacionHide").value=valorPorLiquidacion;
            }else{
                document.getElementById("cubrirPorNomina").value = 0.0;
                divDestino2.innerHTML = "<div id='cubrirPorLiquidacion'>$"+formatNumber((0), 2, [',', "'", '.'])+"</div>";
                document.getElementById("cubrirPorLiquidacionHide").value=0;
            }
            
            
            if(valorPorLiquidacion > <%=apoProyectada%>) {
                document.getElementById('msjLimite2').style.display="";
                document.getElementById('msjLimite2').innerHTML = "<div id='msjLimite2'>El importe rebasa su Liquidación del Fondo. Modifique el porcentaje a cubrir por Nómina.</div>"
                document.getElementById('solicitarEY').style.display="none";
            } else {
                document.getElementById('msjLimite2').style.display="none";
                document.getElementById('solicitarEY').style.display="";
            }
            
            if(<%=maxMeses%> < 2.5) {
            
            if(valorPorNomina < (solicitud*porc2_5Meses) ) {
                document.getElementById('msjLimite2').style.display="";
                document.getElementById('msjLimite2').innerHTML = "<div id='msjLimite2'>Debe de seleccionar al menos el 25% a cubrir por Nómina.</div>"
                document.getElementById('solicitarEY').style.display="none";
            } else {
                document.getElementById('msjLimite2').style.display="none";
                document.getElementById('solicitarEY').style.display="";
            }
            
            }
            
            
            document.getElementById('porcentaje1').value = '-';
            document.getElementById('porcentaje2').value = '-';
        }
        
    
    
    function enviaCronogramaEYSolicitado(idParticipante,porNomina,porLiquidacion,numeroDePagosQuincenales,numeroDePagos,fechaAplicacion){
        cad="../participantesPrestamo/cronogramaEYConLog.jsp?porNomina="+porNomina+"&porLiquidacion="+porLiquidacion+"&plan=<%=plan%>&monto="+<%=plan%>+"&numeroDePagos="+numeroDePagos+"&numeroDePagosQuincenales="+numeroDePagosQuincenales+"&idParticipante="+idParticipante+"&formaDeDeposito=15"+"&fechaAplicacion="+fechaAplicacion;
        window.open(cad,'_blank','width=800,height=800,resizable=yes,scrollbars=yes,menubar=yes, scrollbars=yes, resizable=yes');
    }
    
 
    
    function recargarPagina(){
        document.forma_validacion.method="post";
        document.forma_validacion.action="solicitarPrestamo.jsp";
        document.forma_validacion.submit();
    }
    
    </script>

    <script type="text/javascript">
        var valorPorNomina;
        var valorPorLiquidacion;
        var valorNumeroDePagos;
        
        function createRequestObject() {
            var peticion;
            if (window.XMLHttpRequest) {
                    peticion = new XMLHttpRequest();
            } else if (window.ActiveXObject) {
                    peticion = new ActiveXObject("MSXML2.XMLHTTP.3.0");
            }
            return peticion;
        }
     
        function compValores(Tecla) {
            Tecla = (Tecla) ? Tecla: window.event;
            input = (Tecla.target) ? Tecla.target :
            Tecla.srcElement;
            if (Tecla.type == "keyup") {
                if (input.value) {
                    document.getElementById('porcentaje1').value = '-';
                    document.getElementById('porcentaje2').value = '-';
                    var solicitud = document.getElementById('solicitudMonto').value;
                    valorPorNomina = input.value;
                    valorPorLiquidacion = solicitud - valorPorNomina;
                    var divDestino2 = document.getElementById("cubrirPorLiquidacion");
                    divDestino2.innerHTML = "<div id='cubrirPorLiquidacion'>$"+formatNumber((valorPorLiquidacion), 2, [',', "'", '.'])+"</div>";
                    document.getElementById("cubrirPorLiquidacionHide").value=valorPorLiquidacion;
                    
                    if(parseFloat(input.value) > parseFloat(solicitud)) { //No se puede pedir más de lo que se está solicitando
                        document.getElementById('msjLimite2').style.display="";
                        document.getElementById('msjLimite2').innerHTML = "<div id='msjLimite2'>NO PUEDE PEDIR MÁS DEL MONTO A SOLICITAR</div>";
                        document.getElementById('solicitarEY').style.display="none";
                    } else {
                        document.getElementById('msjLimite2').style.display="none";
                        document.getElementById('solicitarEY').style.display="";
                    }
                    
                    if(valorPorLiquidacion > <%=apoProyectada%>) {
                        document.getElementById('msjLimite2').style.display="";
                        document.getElementById('msjLimite2').innerHTML = "<div id='msjLimite2'>El importe rebasa su Liquidación del Fondo. Modifique el monto a cubrir por Nómina.</div>";
                        document.getElementById('solicitarEY').style.display="none";
                    } else {
                        document.getElementById('msjLimite2').style.display="none";
                        document.getElementById('solicitarEY').style.display="";
                    }
                    
                    if(<%=maxMeses%> < 2.5) {
                        var solicitud = document.getElementById('solicitudMonto').value;
                        var monto1 = (solicitud * 25)/100;
                        if(parseFloat(input.value) < monto1) {
                            document.getElementById('msjLimite2').style.display="";
                            document.getElementById('msjLimite2').innerHTML = "<div id='msjLimite2'>NO PUEDE PEDIR MENOS DEL 25% DEL MONTO A SOLICITAR</div>";
                            document.getElementById('solicitarEY').style.display="none";
                        } else if(document.getElementById('msjLimite2').style.display != ""){
                            document.getElementById('msjLimite2').style.display="none";
                            document.getElementById('solicitarEY').style.display="";
                        }
                        
                    }
                    
                } else { //No se puede pedir algo vacío
                    document.getElementById('msjLimite2').style.display="";
                    document.getElementById('msjLimite2').innerHTML = "<div id='msjLimite2'>DEBE INGRESAR UN MONTO</div>";
                    document.getElementById('solicitarEY').style.display="none";
                }
                document.getElementById('checkLiquidacion').checked = false;
            }
        }
        
         function calculaPorcentajes(porc) {
        
            var solicitud = document.getElementById('solicitudMonto').value;
            var monto1 = (solicitud * porc.value)/100;
            valorPorNomina = monto1;
            document.getElementById("cubrirPorNomina").value = monto1;
            
            var porc2 = 100 - porc.value;
            document.getElementById('porcentaje2').value = porc2;
            var monto2 = (solicitud * porc2)/100;
            valorPorLiquidacion = monto2;
            var divDestino2 = document.getElementById("cubrirPorLiquidacion");
            divDestino2.innerHTML = "<div id='cubrirPorLiquidacion'>$"+formatNumber((monto2), 2, [',', "'", '.'])+"</div>";
            document.getElementById("cubrirPorLiquidacionHide").value=monto2;
            
            if(monto2 > <%=apoProyectada%>) {
                document.getElementById('msjLimite2').style.display="";
                document.getElementById('msjLimite2').innerHTML = "<div id='msjLimite2'>El importe rebasa su Liquidación del Fondo. Modifique el porcentaje a cubrir por Nómina.</div>"
                document.getElementById('solicitarEY').style.display="none";
            } else {
                document.getElementById('msjLimite2').style.display="none";
                document.getElementById('solicitarEY').style.display="";
            }
            
            document.getElementById('checkLiquidacion').checked = false;
        }
        
    function compPorcentajes(Tecla) {
            Tecla = (Tecla) ? Tecla: window.event;
            input = (Tecla.target) ? Tecla.target :
            Tecla.srcElement;
            if (Tecla.type == "keyup") {
                if (input.value) {
                    valorPorNomina = input.value;
                    document.getElementById("cubrirPorNomina").value = input.value;
                    document.getElementById('porcentaje1').value = '100';
                    document.getElementById('porcentaje2').value = '0';
                    var divDestino2 = document.getElementById("cubrirPorLiquidacion");
                    divDestino2.innerHTML = "<div id='cubrirPorLiquidacion'>$"+formatNumber((0), 2, [',', "'", '.'])+"</div>";
                    document.getElementById("cubrirPorLiquidacionHide").value=0;
                    valorPorLiquidacion = 0;
                    var divDestino3 = document.getElementById("totalAPrestar");
                    divDestino3.innerHTML = "<div id='totalAPrestar'>$"+formatNumber((input.value), 2, [',', "'", '.'])+"</div>";
                    
                    if(parseFloat(input.value) > parseFloat(document.getElementById('maxCantidad').innerHTML)) { //No se puede pedir más de la máxima cantidad
                        document.getElementById('msjLimite').style.display="";
                        document.getElementById('msjLimite').innerHTML = "<div id='msjLimite'>NO PUEDE PEDIR MÁS DEL MÁXIMO A PRESTAR</div>"
                        document.getElementById('solicitarEY').style.display="none";
                    } else if(parseFloat(input.value) < parseFloat(document.getElementById('minCantidad').innerHTML)) { //No se puede pedir menos de la mínima cantidad
                        document.getElementById('msjLimite').style.display="";
                        document.getElementById('msjLimite').innerHTML = "<div id='msjLimite'>NO PUEDE PEDIR MENOS DE $"+formatNumber(parseFloat(document.getElementById('minCantidad').innerHTML), 2, [',', "'", '.'])+"</div>"
                        document.getElementById('solicitarEY').style.display="none";
                    } else {
                        document.getElementById('msjLimite').style.display="none";
                        document.getElementById('msjLimite2').style.display="none";
                        document.getElementById('solicitarEY').style.display="";
                    }
                }
            }
            document.getElementById('checkLiquidacion').checked = false;
        }

function getDivPagoVariable(url){
            var http = new Array();
            var act = new Date();
            http[act] = createRequestObject();
            http[act].open('get', url);
            http[act].onreadystatechange = function() {
                if (http[act].readyState == 4) {
                    if (http[act].status == 200 || http[act].status == 304) {
                        var texto
                        texto = http[act].responseText
                        if(/Capacidad/.test(texto)) {
                            document.getElementById('msjLimite3').style.display="";
                            document.getElementById('msjLimite3').innerHTML = "<div id='msjLimite3'>"+texto+"</div>"
                            document.getElementById('solicitarEY').style.display="none";
                        } else { //Si no hay error
                            document.getElementById('msjLimite3').style.display="none";
                            if(document.getElementById('msjLimite').style.display == ""){ 
                                document.getElementById('solicitarEY').style.display="none"; 
                            } else if(document.getElementById('msjLimite2').style.display == ""){
                                document.getElementById('solicitarEY').style.display="none";
                            } else {
                                document.getElementById('solicitarEY').style.display="";
                            }
                        }
                    }
                }
            }
            http[act].send(null);
        }

function compPagoVariableSolicitud(Tecla) {
            Tecla = (Tecla) ? Tecla: window.event;
            input = (Tecla.target) ? Tecla.target :
            Tecla.srcElement;
            if (Tecla.type == "keyup") {
                if (input.value) {
                    getDivPagoVariable("comparacion3.jsp?porLiquidacion=" + ((document.getElementById('cubrirPorLiquidacionHide').value))+"&porNomina=" + (document.forma_validacion.cubrirPorNomina.value)+"&numeroDePagos=<%=quincenas%>&numeroDePagosQuincenales="+document.forma_validacion.numPagosQuincenales.value+"&tasaDiaria=<%=tasaDiaria%>&diasPorAnio=<%=diasPorAnio%>&numeroDeDias=<%=numeroDias%>&capacidadDePago=<%=salarioNeto30%>");
                }
            }
        }
         function compPagoVariable(Tecla) {
            Tecla = (Tecla) ? Tecla: window.event;
            input = (Tecla.target) ? Tecla.target :
            Tecla.srcElement;
            if (Tecla.type == "change" || Tecla.type == "keyup") {
                if (input.value) {
                    getDivPagoVariable("comparacion3.jsp?porLiquidacion=" + ((document.getElementById('cubrirPorLiquidacionHide').value))+"&porNomina=" + (input.value)+"&numeroDePagos=<%=quincenas%>&numeroDePagosQuincenales="+document.forma_validacion.numPagosQuincenales.value+"&tasaDiaria=<%=tasaDiaria%>&diasPorAnio=<%=diasPorAnio%>&numeroDeDias=<%=numeroDias%>&capacidadDePago=<%=salarioNeto30%>");
                }
            }
        }
        function compPagoVariableNumPagos(value) {
            getDivPagoVariable("comparacion3.jsp?porLiquidacion=" + ((document.getElementById('cubrirPorLiquidacionHide').value))+"&porNomina=" + (document.forma_validacion.cubrirPorNomina.value)+"&numeroDePagos=<%=quincenas%>&numeroDePagosQuincenales="+(value.value)+"&tasaDiaria=<%=tasaDiaria%>&diasPorAnio=<%=diasPorAnio%>&numeroDeDias=<%=numeroDias%>&capacidadDePago=<%=salarioNeto30%>");
        }
        function compPagoVariablePorc() {
            getDivPagoVariable("comparacion3.jsp?porLiquidacion=" + ((document.getElementById('cubrirPorLiquidacionHide').value))+"&porNomina=" + (document.forma_validacion.cubrirPorNomina.value)+"&numeroDePagos=<%=quincenas%>&numeroDePagosQuincenales="+(document.forma_validacion.numPagosQuincenales.value)+"&tasaDiaria=<%=tasaDiaria%>&diasPorAnio=<%=diasPorAnio%>&numeroDeDias=<%=numeroDias%>&capacidadDePago=<%=salarioNeto30%>");
        }
        function compPagoVariableCheck() {
            getDivPagoVariable("comparacion3.jsp?porLiquidacion=" + ((document.getElementById('cubrirPorLiquidacionHide').value))+"&porNomina=" + (document.forma_validacion.cubrirPorNomina.value)+"&numeroDePagos=<%=quincenas%>&numeroDePagosQuincenales="+(document.forma_validacion.numPagosQuincenales.value)+"&tasaDiaria=<%=tasaDiaria%>&diasPorAnio=<%=diasPorAnio%>&numeroDeDias=<%=numeroDias%>&capacidadDePago=<%=salarioNeto30%>");
        }
        
           function enviarCalculadoraEY(){
      
       document.forma_validacion.porNomina.value = valorPorNomina;
       document.forma_validacion.porLiquidacion.value = valorPorLiquidacion;
       document.forma_validacion.submit();
    }
    
    function generaPagare(idParticipante){    
        javascript:window.open('/sistemaFondos/participantesReportes/pagareEY.jsp?porNomina='+valorPorNomina+'&porLiquidacion='+valorPorLiquidacion+'&idParticipante='+idParticipante+"&numeroDePagos="+document.forma_validacion.numPagosQuincenales.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=600, height=630 , left=10,top=10");
    }
    
    function enviaCronogramaEY(idParticipante){
        cad="../participantesPrestamo/cronogramaEYConLog.jsp?porNomina="+valorPorNomina+"&porLiquidacion="+valorPorLiquidacion+"&plan=<%=plan%>&monto="+<%=plan%>+"&numeroDePagos="+<%=quincenas%>+"&numeroDePagosQuincenales="+document.forma_validacion.numPagosQuincenales.value+"&idParticipante="+idParticipante+"&formaDeDeposito=15";
        window.open(cad,'_blank','width=800,height=800,resizable=yes,scrollbars=yes,menubar=yes, scrollbars=yes, resizable=yes');
    }
     
        
        
        </script>
    <%if (maxMeses >0 & revision.equals("")){%>
    <br/>
        <body>
            
                
        <input type="hidden" name="plan" value="<%=plan%>" />
        <input type="hidden" name="porNomina" value="" />
        <input type="hidden" name="porLiquidacion" value="" />    
        <table width="60%" bgcolor="#0089CF" align="center">
            <tr><td class="Subseccion">&nbsp;&nbsp;<b>SOLICITUD DE PRÉSTAMO</b></td></tr>
             
            <tr>
                <td bgcolor="#FFFFFF">
                <br/>
                <center>
                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                        <FORM NAME="forma_validacion" METHOD="post" action="validaPrestamoEY.jsp">
                            <input type="hidden" name="plan" value="<%=plan%>" />
                            <input type="hidden" name="porNomina" value="" />
                            <input type="hidden" name="porLiquidacion" value="" />
                            <input type="hidden" name="fechaSolicitudPrueba" value="" />
                            <TR><TD BGCOLOR="#FFFFFF" colspan="6" class="texto"><%=mensajeDuda%></SPAN></TD></TR>
                            <TR><TD BGCOLOR="#FFFFFF" colspan="6" class="texto">&nbsp;</SPAN></TD></TR>
                            
            
                        <% String msjEnSolDePrestamos=(String)(parametrosB.get("260"));

                        if((msjEnSolDePrestamos.equals("")) || (msjEnSolDePrestamos.equals(" ") )){

                        }else{
                        %>   

                      <tr>
                          <td align="center" colspan="3" style="background-color: #FF0000; "><b><span class="TextGral" style="color: white "><%=msjEnSolDePrestamos%></span></b></td>
                      </tr>
                      <% }%>

                        <TR>
                            <TD BGCOLOR="#C9E0ED" ALIGN="center" COLSPAN="6">
                                <SPAN CLASS="lista"><B>CÁLCULO DE CAPACIDAD DE PAGO</B></SPAN>
                            </TD>
                        </TR>
                        <TR><TD BGCOLOR="#FFFFFF">&nbsp;</SPAN></TD></TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left">
                                <SPAN CLASS="lista"><B>Fin del Fondo: </B></SPAN>
                            </TD>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left">
                                <SPAN CLASS="lista"><%=HerramientasFecha.convierteLongACadenaCorta(finFondo)%></SPAN>
                            </TD>
                            <TD BGCOLOR="#FFFFFF">
                                <SPAN CLASS="lista">&nbsp;</SPAN>
                            </TD>
                            <TD>
                                <SPAN CLASS="lista"><B>Qnas Restantes: </B></SPAN>
                            </TD>
                            <TD BGCOLOR='#FFFFFF' align='left'>
                                <SPAN CLASS='lista'><B><%=quincenas%></B></SPAN>
                            </TD>
                        </TR>
                        <TR><TD BGCOLOR="#FFFFFF">&nbsp;</SPAN></TD></TR>
                        <TR>
                            <TD BGCOLOR="#C9E0ED" ALIGN="center" COLSPAN="6">
                                <SPAN CLASS="lista"><B>SOLICITAR PRÉSTAMO</B></SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="2">&nbsp;</TD>
                        </TR>
                        
 
                        
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="2">
                                <SPAN CLASS="lista"><B>Máximo a Prestar werwerwer: </B></SPAN>
                            </TD>
                            <TD BGCOLOR='#FFFFFF' align='center' COLSPAN="3">
                                <SPAN CLASS='lista'><%=df.format(maxCantidad)%></SPAN>
                                <div id="maxCantidad" style="display: none;"><%=maxCantidad%></div>
                                <div id="minCantidad" style="display: none;"><%=minCantidad%></div>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="2">
                                <SPAN CLASS="lista"><B>Monto a solicitar: </B></SPAN>
                            </TD>
                            <TD BGCOLOR='#FFFFFF' align='center' COLSPAN="3">
                                <SPAN CLASS="lista"><B>$<input type="text" name="solicitudMonto" id="solicitudMonto" size="10" onkeyup="compPorcentajes(event); compPagoVariableSolicitud(event)" onkeypress="return float_data(this.id);"/></B></SPAN>
                            </TD>
                        </TR>
                        <TR><TD BGCOLOR="#FFFFFF" ALIGN="center" COLSPAN="6"><SPAN CLASS="listaMensajeAlerta"><div id='msjLimite'></div></SPAN></TD></TR>
                        <TR><TD BGCOLOR="#FFFFFF">&nbsp;</TD></TR>
                        <TR><TD BGCOLOR="#C9E0ED" ALIGN="center" COLSPAN="6">&nbsp;</TD></TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" COLSPAN="3">&nbsp;</TD>
                            <TD BGCOLOR='#FFFFFF' align='center'>
                                <SPAN CLASS='lista'><B>Importe</B></SPAN>
                            </TD>
                            <TD BGCOLOR='#FFFFFF' align='center' COLSPAN="1">
                                <SPAN CLASS='lista'><B>%</B></SPAN>
                            </TD>
                            <TD BGCOLOR='#FFFFFF' align='center' COLSPAN="1">
                                <SPAN CLASS='lista'><B># de Pagos</B></SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                <SPAN CLASS="lista"><B>Cantidad a Cubrir por Nómina: </B></SPAN>
                            </TD>
                            <TD BGCOLOR='#FFFFFF' align='center'>
                                <SPAN CLASS="lista"><B>$<input type="text" name="cubrirPorNomina" id="cubrirPorNomina" size="6" onkeyup="compValores(event); compPagoVariable(event)" onchange="compPagoVariable(event)" onkeypress="return float_data(this.id);"/></B></SPAN>
                            </TD>
                            <TD BGCOLOR='#FFFFFF' align='center'>
                                <SPAN CLASS='lista'>
                                    <SELECT name="porcentaje1" id="porcentaje1" onchange="calculaPorcentajes(this); compPagoVariablePorc();">
                                        <%
                                        int limiteInferior = Integer.parseInt((String)parametrosA.get("267"));//Cambiar por el parámetro de porcentaje 2.5. Originalmente tenía 25%
                                        if(maxMeses >= 2.5) {
                                            limiteInferior = 0;
                                        }
                                        for(int i=limiteInferior; i<=99; i=i+1) {%>
                                        <option value="<%=i%>"><%=i%>%</option>
                                        <%}%>
                                        <option value="100" selected>100%</option>
                                    </SELECT>
                                </SPAN>
                            </TD>
                            
                            <TD BGCOLOR='#FFFFFF' align='center'>
                                <SPAN CLASS='lista'>
                                    <SELECT name="numPagosQuincenales" id="numPagosQuincenales" onchange="compPagoVariableNumPagos(this);">
                                        <%
                                        
                                        //TODO
                                                quincenas--;
                                        
                                        for(int i=quincenas; i>=1; i--){%>
                                        <option value="<%=i%>"><%=i%></option>
                                        <%}%>
                                    </SELECT>
                                </SPAN>
                            </TD>
                            
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                <SPAN CLASS="lista"><B>Cantidad a Cubrir por Liquidación Fondo: </B></SPAN>
                            </TD>
                            <TD BGCOLOR='#FFFFFF' align='center'>
                                <SPAN CLASS="lista"><B><div id="cubrirPorLiquidacion">$ - </div></B></SPAN>
                                <div id="cubrirPorLiquidacionHide" style="display: none;" value="0"></div>
                            </TD>
                            <TD BGCOLOR='#FFFFFF' align='center'>
                                <SPAN CLASS='lista'>
                                    <SELECT name="porcentaje2" id="porcentaje2" disabled >
                                        <option value="0" selected>0%</option>
                                        <%for(int i=0; i<=100; i=i+1) {%>
                                        <option value="<%=i%>"><%=i%>%</option>
                                        <%}%>
                                    </SELECT>
                                </SPAN>
                            </TD>
                            <TD BGCOLOR='#FFFFFF' align='center'>
                                <SPAN CLASS='lista'><INPUT type="checkbox" id="checkLiquidacion" onclick="calculaMontos(this); compPagoVariableCheck();">Liquidación</SPAN>
                            </TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" COLSPAN="6" align='center'><SPAN CLASS="listaMensajeAlerta"><div id='msjLimite2'></div><div id='msjLimite3'></div></SPAN></TD>
                        </TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" ALIGN="left" COLSPAN="3">
                                <SPAN CLASS="lista"><B>TOTAL A PRESTAR: </B></SPAN>
                            </TD>
                            <TD BGCOLOR='#FFFFFF' align='center'>
                                <SPAN CLASS='listaMensaje'><B><div id="totalAPrestar">$ - </div></B></SPAN>
                            </TD>
                            <TD BGCOLOR="#FFFFFF">&nbsp;</TD>
                        </TR>
                        <TR><TD>&nbsp;</TD></TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" COLSPAN="6" align='left' class="lista"><b>Fecha probable de depósito: </b> &nbsp;&nbsp;&nbsp; <%= sis.neg.HerramientasFecha.fechaDiaMesAnio(sis.neg.HerramientasFecha.obtenSigQuincena(hoy,false))%> </TD>
                        </TR>
                        <TR><TD>&nbsp;</TD></TR>
                        <TR>
                            <TD BGCOLOR="#FFFFFF" COLSPAN="6" align='center'><A CLASS="lista" HREF="#" onClick="generaPagare('<%=objParticipante.getIdParticipante()%>');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" />Pagaré</A> &nbsp;&nbsp;&nbsp;<a CLASS="lista" href="#" onclick="enviaCronogramaEY('<%=objParticipante.getIdParticipante()%>');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" />Tabla de Amortización</a></TD>
                        </TR>
                        <TR>
                            <TD align="center" colspan="6">&nbsp;</TD>
                        </TR>
                        <TR>
                            <TD align="center" colspan="6">
                                <div id="solicitarEY" style="display: none;">
                                <A CLASS="lista" HREF="#" onClick="enviarCalculadoraEY()"><input type="image"src="../imagenes/imagenesMonex/boton_solicitar_prestamo.gif"></A>
                                </div>
                            </TD>
                        </TR>
                        <TR>
                            <TD align="center" colspan="6">&nbsp;</TD>
                        </TR>
                        </FORM>
                    </TABLE>
                </center>
                </td>
            </tr>
        </table>
        <br><br>
        </body>
        <%}else if(!revision.equals("")){%>
        <br/>
        <body>
        <table width="60%" bgcolor="#0089CF" align="center">
            <tr><td class="Subseccion">&nbsp;&nbsp;<b>SOLICITUD DE PRÉSTAMO</b></td></tr>
            <tr>
                <td bgcolor="#FFFFFF">
                <br/>
                <center>
                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                            <TR><TD BGCOLOR="#FFFFFF" colspan="6" class="texto"><%=revision%></SPAN></TD></TR>
                            <TR><TD BGCOLOR="#FFFFFF" colspan="6" class="texto">&nbsp;</SPAN></TD></TR>
                        
                            <TR><TD BGCOLOR="#FFFFFF" colspan="6" class="texto">
                                                                                <%
                            
                            Vector prestamos = ejbP.obtenerInfPrestamoPorNominaLiquidacion(objParticipante.getIdGrupo() ,objParticipante.getIdParticipante(), sis.neg.NegConstantes.EstatusPrestamo.Aplicado.getValor());
                            
                            if(prestamos.size()>0){
                            
                            for(int i=0; i<prestamos.size(); i++){
                                ObjInformacionPrestamo objInformacionPrestamo = (ObjInformacionPrestamo)prestamos.elementAt(i);
                                ObjPrestamoComplemento objPrestamoComplemento = (ObjPrestamoComplemento)objInformacionPrestamo.getObjPrestamoComplemento();
                            %>
                            <a href="#" onclick="enviaCronogramaEYSolicitado('<%=objParticipante.getIdParticipante()%>','<%=objPrestamoComplemento.getPorNomina()%>','<%=objPrestamoComplemento.getPorLiquidacion()%>','<%=objPrestamoComplemento.getNumPagosNomina()%>','<%=objInformacionPrestamo.getNumeroDePagos()%>','<%=objInformacionPrestamo.getFechaAplicacion()%>');return false" >Información préstamo solicitado </a>
                            <%
                            }}
                            %>
                                </TD></TR>
                            
                            
                            <TR>
                    </TABLE>
                </center>
                </td>
            </tr>
        </table>
        </body>    
        <%}else{
                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: " + revision + " - verificar maxMeses");
        %>
        <br/>
        <body>
        <table width="60%" bgcolor="#0089CF" align="center">
            <tr><td class="Subseccion">&nbsp;&nbsp;<b>SOLICITUD DE PRÉSTAMO</b></td></tr>
           
            <tr>
                <td bgcolor="#FFFFFF">
                <br/>
                <center>
                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                        


                        
                            <TR><TD BGCOLOR="#FFFFFF" colspan="6" class="texto">No se puede solicitar un préstamo, verificar con su área de Recursos Humanos.</SPAN></TD></TR>
                            <TR><TD BGCOLOR="#FFFFFF" colspan="6" class="texto">&nbsp;</SPAN></TD></TR>

                    </TABLE>
                </center>
                </td>
            </tr>
        </table>
        </body>  
        <%}%>
        
        
    <%
        
    } else {//aqui caen todos los que no son tipos de mecanica de prestamos en particular
    
        String correo = "";
	if(request.getParameter("correo") != null) correo = request.getParameter("correo");

	String telefono = "";
	if(request.getParameter("telefono") != null) telefono = request.getParameter("telefono");

	String cantidad = "0";
	if(request.getParameter("cantidad") != null) cantidad = request.getParameter("cantidad");

	String numeroPagos = "1";
	if(request.getParameter("numeroPagos") != null) numeroPagos = request.getParameter("numeroPagos");

	String mensaje = request.getParameter("mensaje");

	double saldoDisponible = 0;
	saldoDisponible = (new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosParticipanteFA(objParticipante.getIdParticipante(),objParticipante.getIdGrupo())).getSaldoConLiquidacion();
       /* System.out.println("###PART###"+objParticipante.getIdParticipante());
        System.out.println("###GRU###"+objParticipante.getIdGrupo());
         System.out.println("###SALDO###"+saldoDisponible);*/
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: saldoDisponible : " + saldoDisponible);
     
        NegPrestamosConLog negPrestamosConLog = new NegPrestamosConLog();
	NegPrestamosConLog.VerificaPosibilidadPrestamo verifica = negPrestamosConLog.new VerificaPosibilidadPrestamo();

        
        
	String revision = "";
        
        int prestamosDeParticipanteEnCorporativo = 0;
        int prestamosDeParticipante =0;         
         if(((String)parametrosB.get("264")).equals("Si")){// revision para el tipo de simulador ICA MONEXCAMBIOS8 SE CAMBIÓ AL PARAMETRO QUE SE AGREGÓ PARA EL CONTEO DE PRÉSTAMOS DE MANERA GLOBAL
             
             int numMaxDePrestamosConteoEntrePlanes = Integer.parseInt((String)parametrosB.get("265"));//NUMERO MÁXIMO DE PRESTAMOS CONTEO DE PRESTAMOS ENTRE PLANES, NUEVO PARAMETRO AGREGADO
             
             EjbCorporativosRemote ejbC = new sis.ejb.AccesoEJB().inicializaEjbCorporativos();//buscamos el plan que tiene el participante
             Vector corporativos = ejbC.traerTodosLosGruposDelMismoCorporativoExceptoEste(objParticipante.getIdGrupo());
             ObjGrupo grupoCorpo=(ObjGrupo)corporativos.elementAt(0); //obtenemos el grupo distinto al que esta ahorita mismo el partipante
             EjbParticipantesRemote ejbParti = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
                                            //obtenemos al participante semejante pero en el otro plan
             ObjParticipante participanteEnOtroPlan=ejbParti.buscaParticipantePorClave(objParticipante.getClave(), grupoCorpo.getIdGrupo());
             
             
          if( ((String)parametrosB.get("245")).equals("No") ){ //se calculan los prestamos del participante en el plan actual 
                                                               //en este caso no se consideran las solicitudes de prestamo
            
            prestamosDeParticipante = ejbP.obtieneNumeroPrestamosCondedidosOEnEspera(objParticipante, plan);
                //se calculan los prestamos en el plan diferente al actual
             if(plan.equals("1") && participanteEnOtroPlan!=null){ // si es fondo de ahorro se buscara en la caja
                 prestamosDeParticipanteEnCorporativo = ejbP.obtieneNumeroPrestamosCondedidosOEnEspera(participanteEnOtroPlan, "3");
                                 
            }
            if(plan.equals("3") && participanteEnOtroPlan!=null){ // si es caja se buscara en fondo de ahorro
                 prestamosDeParticipanteEnCorporativo = ejbP.obtieneNumeroPrestamosCondedidosOEnEspera(participanteEnOtroPlan, "1");
            }
            
            
        }else{                  //aqui abarca tanto solicitudes como prestamos ya aplicados
            
            prestamosDeParticipante = ejbP.obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(objParticipante, plan);
             if(plan.equals("1")&& participanteEnOtroPlan!=null){ // si es fondo de ahorro se buscara en la caja
                 prestamosDeParticipanteEnCorporativo = ejbP.obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(participanteEnOtroPlan, "3");
            }
            if(plan.equals("3")&& participanteEnOtroPlan!=null){// si es caja se buscara en fondo de ahorro
                 prestamosDeParticipanteEnCorporativo = ejbP.obtieneNumeroPrestamosCondedidosOEnEsperaAmbosCasos(participanteEnOtroPlan, "1");
            }
        }
          if(prestamosDeParticipante!=0){// validacion sobre los prestamos en el mismo plan
              if(prestamosDeParticipante==1){
                    revision = "USTED TIENE UN PRESTAMO" ;
              }else{
                    revision = "USTED TIENE ("+prestamosDeParticipante+") PRESTAMOS" ;
              }
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: " + revision);
        
          }
                                                                //si no tiene prestamos en el plan actual
          if((prestamosDeParticipanteEnCorporativo!=0) && (prestamosDeParticipante==0)){// se valida los del plan diferente
            String planCadena="";
            if(plan.equals("1")){planCadena="Caja de Ahorro";}
            if(plan.equals("3")){planCadena="Fondo de Ahorro";}
            revision = "USTED TIENE UN PRESTAMO EN " + planCadena ;
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: " + revision);
        
          }else{
		   prestamosDeParticipante = ejbP.obtieneNumeroPrestamosCondedidosOEnEsperayLiquidado(objParticipante, plan);

          if(prestamosDeParticipante>=numMaxDePrestamosConteoEntrePlanes){
           
               revision = "POR EL MOMENTO NO SE PUEDEN SOLICITAR PRÉSTAMOS. NO SE PUEDEN PEDIR MÁS DE " + numMaxDePrestamosConteoEntrePlanes + " PRÉSTAMOS ENTRE PLANES USTED TIENE " + prestamosDeParticipante;
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: " + revision);
          }
         }
         } else if(revision.equals("")){ 
                    if(((String)parametrosB.get("40")).equals("11")){
                       revision = negPrestamosConLog.validaPrestamo(objParticipante,plan,new java.util.Date().getTime(),true,sis.neg.NegConstantes.PRESTAMOS_ID_DESCRIPCION.PrestamoGarantia.getValor());
                   }else{
                       revision = negPrestamosConLog.validaPrestamo(objParticipante,plan,new java.util.Date().getTime(),false,0);
                   }
          }
        

        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Verifica posibilidades de solicitud : " + revision);

        int periodosRestantesParaPago = sis.neg.HerramientasFecha.obtenNumeroDeAportacionesRestantes(new Date(),new Date(Long.parseLong((String)parametrosA.get("134"))),(String)parametrosA.get("5"));
        if(periodosRestantesParaPago==0)periodosRestantesParaPago = 1;
        
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: periodosRestantesParaPago : " + periodosRestantesParaPago);
        
        int indiceNomina= 0;
        String nomina= "";
        if(((String)parametrosB.get("40")).equals("11")){ 
        sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        DatClasificacionParticipante datClasificacionParticipante = ejbParticipantes.traeDatClasificacionParticipante(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante());
                 String tipoNomina = (String)parametrosB.get("5");
                if(datClasificacionParticipante != null){
                    if(datClasificacionParticipante.getTipoNomina()  == 2){
                        nomina = "Quincenal";
                        indiceNomina = 2;
                    }else if(datClasificacionParticipante.getTipoNomina()  == 1){ //si se tiene nomina semanal, se multiplica los pagos por 4
                        nomina = "Semanal";
                        indiceNomina = 0;
                    }else if(tipoNomina.equals("Semanal")){//semanal
                        nomina = "Semanal";
                        indiceNomina = 0;
                    }else if(tipoNomina.equals("Quincenal")){//Quincenal
                        nomina = "Quincenal";
                        indiceNomina = 2;
                    }else{
                        nomina = "Mensual";
                        indiceNomina = 3;
                    }                 
                }
                periodosRestantesParaPago = (sis.neg.HerramientasFecha.diferenciaDeDiasEfectivos(new Date().getTime(),new Date(Long.parseLong((String)parametrosA.get("134"))).getTime()))/30;
				if(periodosRestantesParaPago==0)periodosRestantesParaPago = 1;
}
%>
<script language="javascript">

function enviaCronograma(monto, numeroPagos, formaDeposito){
    cad="../participantesPrestamo/cronogramasConLogP.jsp?plan=<%=plan%>&monto="+monto.value+"&numeroPagos="+numeroPagos.value+"&formaDeDeposito=CHEQUE&formaDeposito="+formaDeposito.value;
    window.open(cad,'_blank','width=800,height=800,resizable=yes,scrollbars=yes,menubar=yes, scrollbars=yes, resizable=yes');
}

function enviaCronogramaLineal(monto, numeroPagos, formaDeposito){
  cad="../participantesPrestamo/cronogramaLineal.jsp?plan=<%=plan%>&monto="+monto.value+"&numeroPagos="+numeroPagos.value+"&formaDeDeposito=CHEQUE&formaDeposito="+formaDeposito.value;
  window.open(cad,'_blank','width=810,height=800,resizable=yes,scrollbars=yes,menubar=yes');
}

function mostrarForma() {
    if(document.getElementById('opcionesDePago').value.match('Descuento vía')!=null){
        document.form1.numeroPagos.style.display = ""; //mostrar
        document.getElementById('defNumeroPagos').style.visibility="visible";
        document.getElementById('cronograma').style.visibility="visible";
    }else{
        document.form1.numeroPagos.style.display = "none"; //ocultar
        document.getElementById('defNumeroPagos').style.visibility="hidden";
        document.getElementById('cronograma').style.visibility="hidden";
    }
}

</script>
<BR>
<BR>
<body onLoad="mostrarForma()">
<FORM name="form1" method="post" action="../participantesPrestamo/solicitarPrestamoConfirmado.jsp">
<%
if(revision.equals("")){
    double maximoAPrestar = verifica.maximoAPrestar(objParticipante.getIdGrupo(),saldoDisponible,objParticipante,new java.util.Date());
    double maximoAPrestarValidado  = 0;

    if(((String)parametrosB.get("162")).equals("Si")){
        maximoAPrestarValidado  = maximoAPrestar - 0.01;
    }else{
        maximoAPrestarValidado = (int)maximoAPrestar;
    }
        
    log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Máximo a prestar : " + maximoAPrestar);
    log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Máximo a prestar validado : " + maximoAPrestarValidado);
%>
<input type="hidden" name="tipoPrestamo" value="<%=tipoPrestamo%>" />
<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
    <TD align="center">
    <table width="600" border="0" bordercolor="#FFFFFF">
    <%if(mensaje != null){%>
    <tr>
        <td align="center" colspan="3"><b><span class="TextGral"><%=mensaje%></span></b></td>
    </tr>
    <tr><td align="center" colspan="3">&nbsp;</td></tr>
    <%}%>
      <% String msjEnSolDePrestamos=(String)(parametrosB.get("260"));
      
      if((msjEnSolDePrestamos.equals("")) || (msjEnSolDePrestamos.equals(" ") )){
      
      }else{
      %>   
    
    <tr>
        <td align="center" colspan="3" style="background-color: #FF0000; "><b><span class="TextGral" style="color: white "><%=msjEnSolDePrestamos%></span></b></td>
    </tr>
    <% }%>
    
    <tr><td align="center" colspan="3">&nbsp;</td></tr>
    <tr>
        <td width="250" align="left"><b><span class="TextGral">Saldo Disponible:</span></b></td>
	<td width="50" align="left">&nbsp;</td>
	<td width="200" align="left"><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral"><%=df.format(saldoDisponible)%></span></font></td>
	<input type="hidden" name="saldoDisponible" value="<%=df.format(saldoDisponible)%>">
	<input type="hidden" name="plan" value="<%=plan%>">
    </tr>
    <tr>
        <td width="271"><div align="left"><span class="TextGral"><b>M&aacute;ximo a prestar:</b></span> </div></td>
	<td width="21">&nbsp;</td>
        <%
        double redondeado = new java.math.BigDecimal(Double.toString(maximoAPrestarValidado)).setScale(0, java.math.RoundingMode.HALF_UP).doubleValue();
        %>
	<td width="281"><div align="left"><span class="TextGral"><%=df.format(redondeado)%></span></div></td>
    </tr>
    <tr>
        <td width="250" height="55" align="left" valign="top"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">¿Qu&eacute; cantidad de dinero desea pedir prestada?</span></font></b></td>
	<td width="50" height="55" align="left">&nbsp;</td>
	<td width="200" height="55" align="left" valign="top"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"> <input type="text" size="25" name="cantidad" id="cantidad" value="<%=cantidad%>" onKeypress="LP_data()" ></font></b><br>
	<font face="'Trebuchet MS', Arial, Helvetica, sans-serif" color="#000000" size="1">Escriba la cantidad sin comas ni acentos. ejem.: 12345.00</font></td>
    </tr>
    <tr>
        <td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Tipo de N&oacute;mina:</span></font></b></td>
	<td width="50" align="left">&nbsp;</td>
	<td width="200" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif">
                <% if(((String)parametrosB.get("40")).equals("11") & ((String)(parametrosB.get("41"))).equals("Si")){%>              
                        <input size="25" type="hidden" name="formaDeposito" value="<%=indiceNomina%>">
                        <input size="25" name="formaDeposito2" value="<%=nomina%>" disabled></font></b>
                </td>
                <%}  else {%>
                <SELECT size="1" name="formaDeposito" id="formaDeposito">
	<%
        String cad = "";
        for(int i = 0; i< sis.neg.NegConstantes.TIPO_DE_NOMINA.length; i++){%>
            <%if(parametrosB.get("5").equals(sis.neg.NegConstantes.TIPO_DE_NOMINA[i])){cad="selected";}else{cad="";} %>
            <OPTION <%=cad%> value="<%=i%>"><%=sis.neg.NegConstantes.TIPO_DE_NOMINA[i]%></OPTION>
	<%}%>
	</SELECT></font></b>
        <%}%>
        
        </td>
    </tr>
    <tr>
        <td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Opciones de pago:</span></font></b></td>
	<td width="50" align="left">&nbsp;</td>
	<td width="200" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif">
        <SELECT size="1" name="opcionesDePago" id="opcionesDePago" onChange="mostrarForma()">
					<%
        StringTokenizer listaDeOpciones = new StringTokenizer((String)parametrosB.get("132"), ",");
        int h=0;
        while(listaDeOpciones.hasMoreElements()){
            String nombre=(String)listaDeOpciones.nextToken();
            if((((String)parametrosB.get("133")).charAt(h)) == '1'){
            %>
            <OPTION value="<%=nombre%>"><%=nombre%></OPTION>
            <%}h++;}%>
	</SELECT></font></b></td>
    </tr>
    <tr>
        <td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><div id="defNumeroPagos"><span class="TextGral"> <% if(((String)parametrosB.get("40")).equals("11") & ((String)(parametrosB.get("41"))).equals("Si")){%>N&uacute;mero de meses:<%}else{%>N&uacute;mero de pagos:<%}%></span></div></font></b></td>
	<td width="50" align="left">&nbsp;</td>
	<td width="200" align="left">
        <select size="1" name="numeroPagos" id="numeroPagos">
	<%for(int j=(periodosRestantesParaPago); j>0; j--){%>
            <option value="<%=j%>"><%=j%></option>
	<%}%>
	</select></td>
    </tr>
    <tr>
        <td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">Correo electr&oacute;nico:</span></font></b></td>
	<td width="50" align="left">&nbsp;</td>
	<td width="200" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><input size="25" name="correo" value="<%=correo %>"></font></b></td>
    </tr>
    <tr>
        <td width="250" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><span class="TextGral">N&uacute;mero telef&oacute;nico:</span></font></b></td>
        <td width="50" align="left">&nbsp;</td>
	<td width="200" align="left"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif"><input size="25" name="telefono" value="<%=telefono %>"></font></b></td>
    </tr>
    <%
        if(null == request.getParameter("tipoPrestamo") ){
        
        if(((String)parametrosB.get("34")).equals("5") || ((String)parametrosB.get("34")).equals("8")){%>
    <tr>
        <%if(((String)parametrosB.get("34")).equals("5")){%>
        <td colspan="3" align="left"><div id="cronograma" align="center"><a href="#" onclick="enviaCronograma(cantidad, numeroPagos,formaDeposito)"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif">Ver cronograma de pagos</font></b></a></div></td>
        <%}%>
        <%if(((String)parametrosB.get("34")).equals("8")){%>
        <td colspan="3" align="left"><div id="cronograma" align="center"><a href="#" onclick="enviaCronogramaLineal(cantidad, numeroPagos,formaDeposito)"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif">Ver cronograma de pagos</font></b></a></div></td>
        <%}%>
    </tr>
    <%}}%>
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
<br /><br /><br />

</CENTER>
<%}%>
</FORM>
</body>
<%}%>

<%@ include file="../participantes/base.jsp" %>
