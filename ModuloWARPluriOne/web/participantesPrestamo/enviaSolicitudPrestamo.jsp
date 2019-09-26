<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true" errorPage="error.jsp" %>
<%@page import="org.apache.log4j.Logger"%>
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
//-->
</SCRIPT>
<script type="text/javascript" src="../resources/tiny_mce/tiny_mce.js"></script>
<script type="text/javascript">
tinyMCE.init({
	mode : "textareas",
	theme : "advanced",
    theme_advanced_resizing : true,
    auto_resize: true,
    height: "100",
    content_css : "../resources/css/word.css",
    readonly : true
});
</script>
<%
Logger log = Logger.getLogger("enviaSolicitudPrestamo");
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
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());

%><%@ include file="../participantes/menu.jsp" %>
<%
	if(objParticipante!=null){

            
            int CountToken = Integer.parseInt((String)session.getAttribute("CountToken"));
            CountToken ++;
            session.setAttribute("CountToken", "" + CountToken);
            //Verifica el token en session para toder continuar
            if((session.getAttribute("TokenUtilizado") != null) & CountToken == 1){

                
                
                log.info("Se accedió a realizar el proceso de registro de solicitud de prestamos con el Token : " + ((String)session.getAttribute("TokenUtilizado")) + " - CountToken : " + CountToken + " - idParticipante : " + objParticipante.getIdParticipante() + " - nombreParticipante : " + objParticipante.getNombre() + " - idCuenta : " + objParticipante.getIdCuenta()+ " - idGrupo : " + objParticipante.getIdGrupo());
                session.removeAttribute("TokenUtilizado");
            
   /*
	if(permisosPlan.get("1") != null)		plan = "1";
	else if(permisosPlan.get("2") != null)	plan = "2";
        if(permisosPlan.get("3") != null){ plan = "3"; }*/
	boolean error = false;
        
        String numeroPagos = "1";
	if(request.getParameter("numeroPagos") != null) numeroPagos = request.getParameter("numeroPagos");
	 //String numeroPagos = request.getParameter("numeroPagos");
        String cantidad = request.getParameter("cantidad");
	String formaDeposito = request.getParameter("formaDeposito");
	String correo= request.getParameter("correo");
	String telefono= request.getParameter("telefono");
	String insertaPrestamo = request.getParameter("insertaPrestamo");
	String maximoAPrestar = request.getParameter("maximoAPrestar");
    String opcionesDePago = request.getParameter("opcionesDePago");

	ObjGrupo objGrupo = null;
	ObjUsuario usuario = null;
    ObjPrestamo objPrestamo = null;

    if(insertaPrestamo.equals("true")){
		Hashtable parametrosComerciales = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());

		String tasa = (String) parametrosComerciales.get("8");
		String comision = (String) parametrosComerciales.get("9");

		Vector usuarios = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo("2,"+sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA_AP,objParticipante.getIdGrupo());
		usuario = (ObjUsuario)usuarios.elementAt(0);
		objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(objParticipante.getIdGrupo());

		objPrestamo = new ObjPrestamo();

                //System.out.println("cantidad="+cantidad);
                //System.out.println("tasa="+tasa);
                //System.out.println("comision="+comision);
                //System.out.println("formaDeposito="+formaDeposito);
                //System.out.println("maximoAPrestar="+maximoAPrestar);
                //System.out.println("new Date().getTime()="+new Date().getTime());
                //System.out.println("numeroPagos="+numeroPagos);
                //System.out.println("opcionesDePago="+opcionesDePago);
                //System.out.println("sis.neg.NegConstantes.SolicitudPrestamos.SOLICTTADA_POR_PARTICIPANTE="+sis.neg.NegConstantes.SolicitudPrestamos.SOLICTTADA_POR_PARTICIPANTE);
                System.out.println("ID PART="+objParticipante.getIdParticipante());
                 System.out.println("ID GRUPO="+objParticipante.getIdGrupo());
                  System.out.println("ID plan="+plan);
		objPrestamo.setIdCuenta(new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaIdCuentaPorId(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),plan));
		System.out.println("ID CUENTA="+objPrestamo.getIdCuenta());

                objPrestamo.setDireccionCorreo(correo);
		objPrestamo.setTelefono(telefono);
		objPrestamo.setFecha(new Date().getTime());
		objPrestamo.setMonto(Double.parseDouble(cantidad));
		objPrestamo.setTasa(Double.parseDouble(tasa));
		objPrestamo.setComision(Double.parseDouble(comision));
                
                
                if(((String)parametrosB.get("40")).equals("11") & ((String)(parametrosB.get("41"))).equals("Si")){
                    int pagosActualizados = 0;
                    sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
                    
                    DatClasificacionParticipante datClasificacionParticipante = ejbParticipantes.traeDatClasificacionParticipante(objParticipante.getIdParticipante());
                 String tipoNomina = (String)parametrosB.get("5");
                 
                if(datClasificacionParticipante != null){
                    //Como estan definidos pagos mensuales, si se tiene nomina quincenal, se multiplica los pagos por 2
                    if(datClasificacionParticipante.getTipoNomina()  == 2){
                        pagosActualizados = Integer.parseInt(numeroPagos)*2;
                    }else if(datClasificacionParticipante.getTipoNomina()  == 1){ //si se tiene nomina semanal, se multiplica los pagos por 4
                        pagosActualizados = Integer.parseInt(numeroPagos)*4;
                    }else if(tipoNomina.equals("Semanal")){//semanal
                        pagosActualizados = Integer.parseInt(numeroPagos)*4;
                    }else if(tipoNomina.equals("Quincenal")){//Quincenal
                        pagosActualizados = Integer.parseInt(numeroPagos)*2;
                    }else{
                        pagosActualizados = Integer.parseInt(numeroPagos);
                    }
                    
                }
                numeroPagos = ""+pagosActualizados;
                }
                
                
		objPrestamo.setNumeroDePagos(numeroPagos);
		objPrestamo.setFormaDeposito(opcionesDePago);
		objPrestamo.setEstatus(1);
		objPrestamo.setTipo(sis.neg.NegConstantes.SolicitudPrestamos.SOLICTTADA_POR_PARTICIPANTE);
                objPrestamo.setTipoNomina(Integer.parseInt(formaDeposito));
                         
                if(((String)parametrosB.get("40")).equals("11") & ((String)(parametrosB.get("41"))).equals("Si")){
                    objPrestamo.setIdDescripcion(sis.neg.NegConstantes.PRESTAMOS_ID_DESCRIPCION.PrestamoGarantia.getValor());
                }
                

		String descripcion = "idGrupo="+objParticipante.getIdGrupo()+",correo="+correo+",telefono="+telefono+
		",fechaHoy="+ new Date() +",cantidad="+cantidad+",tasa="+tasa+",comision="+comision+",numeroPagos="+numeroPagos+
		",formaDeposito="+formaDeposito+",Estatus=1,tipo=3";
		sis.neg.NegBitacora.insertaBitacora(objParticipante.getIdParticipante(),9,2,objParticipante.getIdGrupo(), new Date().getTime(),-999,descripcion,-999,-999,plan);
		
	}

    sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
    int folio = 0;
    
    log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Se inicia el proceso de insercion en la Base de Datos");
    folio = epr.insertarSolicitudPrestamos(objPrestamo, objParticipante.getIdGrupo());
    log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Se termina el proceso de insercion en la Base de Datos - Folio: " + folio);
    
    //Informar Folio o Id Préstamo
        if(((String)parametrosB.get("246")).equals("Si")){
            //Obtener el idPrestamo después de que ya ha sido ingresado el Préstamo en la tabla Préstamos y se conoce ese id
            ObjPrestamo objPrestamoIdPrestamo2 = epr.obtenerInformacionPrestamo(objParticipante.getIdGrupo(), plan, folio, objPrestamo.getIdCuenta() , objPrestamo.getMonto() ,objPrestamo.getFecha() );

            folio = objPrestamoIdPrestamo2.getIdPrestamo();
        }
    
	String cad = new NegInformacionMailConLog().completaInformacionMail(objGrupo.getNombre(),objParticipante.getNombre(),Double.parseDouble(maximoAPrestar),cantidad,numeroPagos,formaDeposito,correo,telefono,folio,opcionesDePago,objParticipante.getClave());
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Informacion para el correo correcta. maximoAPrestar : " + maximoAPrestar + " - cantidad : " + cantidad + " - numeroPagos : " + numeroPagos + " - folio : " + folio);
        String correosDeParametro = (String) parametrosB.get("125");

    if(folio >0){
        try{
            
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Se inicia el proceso de enviar por correo la solicitud.");
            epr.enviarMail("200.57.71.82","sistemaFondos@monex.com.mx",usuario.getDireccionCorreo(),"jcardenas@monex.com.mx","Envio de Solicitud de Préstamo Sistema Fondos", cad,correosDeParametro.trim());
            //NegEnvioMail.send("smtp.7i.com.mx", "35", usuario.getDireccionCorreo(), "servicio@7i.com.mx", "s3rv7ic10", "Prueba PluriOne", usuario.getNombre(), "Envio de Solicitud de Préstamo Sistema Fondos", cad, "plurione1@gmail.com", "plurione1@gmail.com", "Revisión de Préstamo",correosDeParametro);
            //epr.enviarMail("smtp.7i.com.mx","servicio@7i.com.mx","plurione1@gmail.com","ccastillo@plurione.bz","Envio de Solicitud de Préstamo Sistema Fondos",cad,correosDeParametro.trim());            
            objPrestamo = null;
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Se termina el proceso de enviar por correo la solicitud.");
        }catch(Exception e){
            error = true;
            log.error("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: " + e.getCause().getMessage());
            log.error("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: " + e.getMessage());
        }
    }
if(!error & folio >0){
    response.sendRedirect("../participantesPrestamo/enviaSolicitudPrestamoConf.jsp?plan="+plan+
            "&mensaje2="+(String)parametrosB.get("175")+
            "&mensaje1="+(String)parametrosB.get("174")+
            "&folio="+folio+
            "&cantidad="+cantidad +
            "&numeroPagos="+numeroPagos+
            "&formaDeposito="+formaDeposito);
            
}else{
    response.sendRedirect("../participantesPrestamo/enviaSolicitudPrestamoError.jsp?plan="+plan+
            "&mensaje2="+(String)parametrosB.get("175"));
%>
<%}%>
<%@ include file="../participantes/base.jsp" %>
<%}else{
        log.error("Se intento realizar el proceso de registro de solicitud de prestamos con el Token (doble submit) no se registro duplicado : " + ((String)session.getAttribute("TokenUtilizado")) + " - CountToken : " + ((String)session.getAttribute("CountToken")) + " - idParticipante : " + objParticipante.getIdParticipante() + " - nombreParticipante : " + objParticipante.getNombre() + " - idCuenta : " + objParticipante.getIdCuenta()+ " - idGrupo : " + objParticipante.getIdGrupo());
        }}else{
	response.sendRedirect("../participantes/entradaUsuario.jsp");
	%>
<%}%>