<%-- 
    Archivo   : enviaSolicitudPrestamoBoehringer
    Creado el : 1/07/2014, 11:43:15 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page import="java.io.File"%>
<%@page import="sis.ejb.EjbPrestamosRemote"%>
<%@page import="org.apache.log4j.Logger"%>
<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true" errorPage="error.jsp" %>
<%
String plan = request.getParameter("plan");
Logger log = Logger.getLogger("enviaSolicitudPrestamoBoehringer");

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
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");

	if(objParticipante!=null){

            int CountToken = Integer.parseInt((String)session.getAttribute("CountToken"));
            CountToken ++;
            session.setAttribute("CountToken", "" + CountToken);
            //Verifica el token en session para toder continuar
            if((session.getAttribute("TokenUtilizado") != null) & CountToken == 1){

                
                
                log.info("Se accedió a realizar el proceso de registro de solicitud de prestamos con el Token : " + ((String)session.getAttribute("TokenUtilizado")) + " - CountToken : " + CountToken + " - idParticipante : " + objParticipante.getIdParticipante() + " - nombreParticipante : " + objParticipante.getNombre() + " - idCuenta : " + objParticipante.getIdCuenta()+ " - idGrupo : " + objParticipante.getIdGrupo());
                session.removeAttribute("TokenUtilizado");
            
        boolean error = false;
	String capacidadPago = request.getParameter("capacidadPago")==null?"0.0":request.getParameter("capacidadPago");
        String numeroPagos = request.getParameter("plazos")==null?"0":request.getParameter("plazos"); //select
	String monto = request.getParameter("solicitud")==null?"0.0":request.getParameter("solicitud");
        
	String fechaIngreso = request.getParameter("fechaIngreso");
	String antMeses = request.getParameter("antMeses");
	String antAnios = request.getParameter("antAnios");
	String tuSalarioMensual = request.getParameter("tuSalarioMensual");
	String salarioMinimoMensual = request.getParameter("salarioMinimoMensual");
	String subTotal = request.getParameter("subTotal");
	String subTotal30 = request.getParameter("subTotal30");
	String ultimaApo = request.getParameter("ultimaApo");
	String ultimoDescPrestamo = request.getParameter("ultimoDescPrestamo");
	String totalDesc = request.getParameter("totalDesc");
	String mesesPermitidosASolicitar = request.getParameter("mesesPermitidosASolicitar");
        String maximoAPrestar = String.valueOf(Double.parseDouble(tuSalarioMensual)*Double.parseDouble(mesesPermitidosASolicitar));
	String saldoDePrestamos = request.getParameter("saldoDePrestamos");
        
        /*if((Double.parseDouble(monto))>(Double.parseDouble(maximoAPrestar))) { //Si (monto>máximoAPrestar) pide más de lo que le pueden prestar, el monto será el máximo a prestar, es el tope.
            monto = maximoAPrestar; //monto = máximoAPrestar
        }*/
        
        
        capacidadPago = df.format(Double.parseDouble(capacidadPago));
        tuSalarioMensual = df.format(Double.parseDouble(tuSalarioMensual));
	String tasaDiaria = request.getParameter("tasaDiaria");
	String diasPorAnio = request.getParameter("diasPorAnio");
	String numeroDeDias = request.getParameter("numeroDeDias");
	String periodicidad = request.getParameter("periodicidad");
        
	String formaDeposito = "3"; //Siempre será mensual. (verificar NegConstantes.TIPO_DE_NOMINA)
	String correo = "";
	String telefono = "";
        String opcionesDePago = "Descuento vía nómina"; //Preguntar cuál será
        String tasa = (String) parametrosB.get("8");
        String comision = (String) parametrosB.get("9");
        
        if(periodicidad.equals("Quincenal")) { //Como se están haciendo pagos por mes, entonces...
            numeroPagos = String.valueOf(Integer.parseInt(numeroPagos)*2);
        }
        Hashtable cronograma = null;
        try {
        cronograma = new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(Double.parseDouble(monto),Integer.parseInt(numeroPagos),Double.parseDouble(tasaDiaria)/100.0,Integer.parseInt(diasPorAnio),Integer.parseInt(numeroDeDias),0);
                log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Tabla de amortizacion para el correo correcta. monto : " + monto + " - numeroPagos : " + numeroPagos);

        }catch(Exception e){
            log.error("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " :: " + e.getCause().getMessage());
            log.error("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " :: " + e.getMessage());
        }
        Vector periodosCrono = (Vector)cronograma.get("periodosCrono");
        Double intereses = (Double)cronograma.get("totalIntereses");
        double totalConInteresesD = intereses.doubleValue() + Double.parseDouble(monto);
        String totalConIntereses = df.format(totalConInteresesD);
        String descPorMes = df.format(((totalConInteresesD)/periodosCrono.size())); 
        if(periodicidad.equals("Quincenal")) { //Como se están haciendo pagos por mes, entonces...
            descPorMes = df.format(((totalConInteresesD)/periodosCrono.size())*2);
        }

	ObjGrupo objGrupo = null;
	ObjUsuario usuario = null;
        ObjPrestamo objPrestamo = null;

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

        objPrestamo.setIdCuenta(new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaIdCuentaPorId(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),plan));
        objPrestamo.setDireccionCorreo(correo);
        objPrestamo.setTelefono(telefono);
        objPrestamo.setFecha(new Date().getTime());
        objPrestamo.setMonto(Double.parseDouble(monto));
        objPrestamo.setTasa(Double.parseDouble(tasa));
        objPrestamo.setComision(Double.parseDouble(comision));
        objPrestamo.setNumeroDePagos(numeroPagos);
        objPrestamo.setFormaDeposito(opcionesDePago);
        objPrestamo.setEstatus(1);
        objPrestamo.setTipo(sis.neg.NegConstantes.SolicitudPrestamos.SOLICTTADA_POR_PARTICIPANTE);
        objPrestamo.setTipoNomina(Integer.parseInt(formaDeposito));

        monto = df.format(Double.parseDouble(monto));
        String descripcion = "idGrupo="+objParticipante.getIdGrupo()+",correo="+correo+",telefono="+telefono+
        ",fechaHoy="+ new Date() +",monto="+monto+",tasa="+tasa+",comision="+comision+",numeroPagos="+numeroPagos+
        ",formaDeposito="+formaDeposito+",Estatus=1,tipo=3";
        sis.neg.NegBitacora.insertaBitacora(objParticipante.getIdParticipante(),9,2,objParticipante.getIdGrupo(), new Date().getTime(),-999,descripcion,-999,-999,plan);

        EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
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
        
        
        
        if(periodicidad.equals("Quincenal")) { //Regresamos el número de pagos a como estaba, ya que se usa para indicar el número de meses como plazo
            numeroPagos = String.valueOf(Integer.parseInt(numeroPagos)/2);
        }
        
        //Obtener el idPrestamo después de que ya ha sido ingresado el Préstamo en la tabla Préstamos y se conoce ese id
        ObjPrestamo objPrestamoIdPrestamo = epr.obtenerInformacionPrestamo(objParticipante.getIdGrupo(), plan, folio, objPrestamo.getIdCuenta() , objPrestamo.getMonto() , new Date().getTime());
        ObjParticipante objParticipantePrestamo = (ObjParticipante)session.getAttribute("ObjParticipante");
        
        String textoPagare = new NegInformacionMailConLog().generaPagare(""+objPrestamoIdPrestamo.getIdPrestamo() ,objParticipantePrestamo.getNombre(),objParticipantePrestamo.getClave(),monto,tuSalarioMensual,numeroPagos,""+folio, totalConIntereses);
        log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Se completo el pagare para el correo. monto : " + monto + " - numeroPagos : " + numeroPagos + " - folio : " + folio + " - totalConIntereses : " + totalConIntereses);

        String rutaArchivosAportaciones = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosAportaciones");
        String nombreArchivoPagare = rutaArchivosAportaciones + "Pagare" + new java.util.Date().getTime() + ".html";
        
        sis.neg.HerramientasArchivo.guardarArchivo(nombreArchivoPagare, textoPagare);
        
	String cad = new NegInformacionMailConLog().completaInformacionMailBoehringer(objGrupo.getNombre(), objParticipante.getClave()+" "+objParticipante.getNombre(), fechaIngreso,
                                                antMeses, antAnios, tuSalarioMensual, salarioMinimoMensual, subTotal, subTotal30,
                                                ultimaApo, ultimoDescPrestamo, totalDesc, capacidadPago, mesesPermitidosASolicitar,
                                                maximoAPrestar, numeroPagos, monto, totalConIntereses, descPorMes, saldoDePrestamos);
	String correosDeParametro = (String) parametrosB.get("125");

    if(folio >0){
        try{
            
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Se inicia el proceso de enviar por correo la solicitud.");
            epr.enviarMail("200.57.71.82","sistemaFondos@monex.com.mx",usuario.getDireccionCorreo(),"jcardenas@monex.com.mx","Envio de Solicitud de Préstamo", cad,correosDeParametro.trim(),nombreArchivoPagare,"pagare.html");
            /////NegEnvioMail.send("smtp.7i.com.mx", "35", usuario.getDireccionCorreo(), "servicio@7i.com.mx", "s3rv7ic10", "Prueba PluriOne", usuario.getNombre(), "Envio de Solicitud de Préstamo Sistema Fondos", cad, "segarf23@gmail.com", "segarf23@gmail.com", "Revisión de Préstamo",correosDeParametro);
            log.info("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " ::: Se termina el proceso de enviar por correo la solicitud.");
            
            //Se elimina el archivo adjunto que se guardo en disco
            try{
                File fichero = new File(nombreArchivoPagare);
                fichero.delete();
            }catch(Exception e){
                log.error("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " :: " + e.getCause().getMessage());
                log.error("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " :: " + e.getMessage());
            }
            
            objPrestamo = null;
        }catch(Exception e){
            error = true;
            log.error("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " :: " + e.getCause().getMessage());
            log.error("Participante: " + objParticipante.getNombre() + " -idParticipante: " + objParticipante.getIdParticipante() + " -idCuenta:" + objParticipante.getIdCuenta() + " - idGrupo: " + objParticipante.getIdGrupo() + " :: " + e.getMessage());
        }
    }
if(!error & folio >0){
    response.sendRedirect("../participantesPrestamo/enviaSolicitudPrestamoConf.jsp?plan="+plan+
            "&mensaje2="+(String)parametrosB.get("175")+
            "&mensaje1="+(String)parametrosB.get("174")+
            "&mostrarPagare=Si"+
            "&tuSalarioMensual="+tuSalarioMensual+
            "&numeroPagos="+numeroPagos+
            "&monto="+monto+
            "&tipoNomina="+monto+
            "&idPrestamo="+objPrestamoIdPrestamo.getIdPrestamo()+
            "&montoFinal="+totalConIntereses+
            "&folio="+folio);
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