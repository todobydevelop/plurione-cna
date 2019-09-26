<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true" errorPage="error.jsp" %>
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

	if(permisosPlan.get("1") != null)		plan = "1";
	else if(permisosPlan.get("2") != null)	plan = "2";
        if(permisosPlan.get("3") != null){ plan = "3"; }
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

		objPrestamo.setIdCuenta(new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaIdCuentaPorId(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),plan));
		objPrestamo.setDireccionCorreo(correo);
		objPrestamo.setTelefono(telefono);
		objPrestamo.setFecha(new Date().getTime());
		objPrestamo.setMonto(Double.parseDouble(cantidad));
		objPrestamo.setTasa(Double.parseDouble(tasa));
		objPrestamo.setComision(Double.parseDouble(comision));
		objPrestamo.setNumeroDePagos(numeroPagos);
		objPrestamo.setFormaDeposito(opcionesDePago);
		objPrestamo.setEstatus(1);
		objPrestamo.setTipo(sis.neg.NegConstantes.SolicitudPrestamos.SOLICTTADA_POR_PARTICIPANTE);
        objPrestamo.setTipoNomina(Integer.parseInt(formaDeposito));

		String descripcion = "idGrupo="+objParticipante.getIdGrupo()+",correo="+correo+",telefono="+telefono+
		",fechaHoy="+ new Date() +",cantidad="+cantidad+",tasa="+tasa+",comision="+comision+",numeroPagos="+numeroPagos+
		",formaDeposito="+formaDeposito+",Estatus=1,tipo=3";
		sis.neg.NegBitacora.insertaBitacora(objParticipante.getIdParticipante(),9,2,objParticipante.getIdGrupo(), new Date().getTime(),-999,descripcion,-999,-999,plan);

	}

    sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
    int folio = 0;
    folio = epr.insertarSolicitudPrestamos(objPrestamo, objParticipante.getIdGrupo());
    
    //Informar Folio o Id Préstamo
        if(((String)parametrosB.get("246")).equals("Si")){
            //Obtener el idPrestamo después de que ya ha sido ingresado el Préstamo en la tabla Préstamos y se conoce ese id
            ObjPrestamo objPrestamoIdPrestamo2 = epr.obtenerInformacionPrestamo(objParticipante.getIdGrupo(), plan, folio, objPrestamo.getIdCuenta() , objPrestamo.getMonto() ,objPrestamo.getFecha() );

            folio = objPrestamoIdPrestamo2.getIdPrestamo();
        }
    
        ///////////GUARDAR PDF
%>

<%

	String cad = new NegInformacionMailConLog().completaInformacionMail(objGrupo.getNombre(),objParticipante.getNombre(),Double.parseDouble(maximoAPrestar),cantidad,numeroPagos,formaDeposito,correo,telefono,folio,opcionesDePago,objParticipante.getClave());
	String correosDeParametro = (String) parametrosB.get("125");

    if(folio >0){
        try{
            epr.enviarMail("200.57.71.82","sistemaFondos@monex.com.mx",usuario.getDireccionCorreo(),"jcardenas@monex.com.mx","Envio de Solicitud de Préstamo Sistema Fondos", cad,correosDeParametro.trim());
            objPrestamo = null;
        }catch(Exception e){
            error = true;
        }
    }
if(!error & folio >0){%>
<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
			<TR>
				<td class="TextGral" align="center"><B>Su transacción fu&eacute; registrada con el n&uacute;mero de Folio : <u><%=folio%></u></B><BR><BR>
					<%=parametrosB.get("174")%><BR><BR>
					<B>!!!Gracias por trabajar con nosotros!!!</B><BR><BR>
					Presione el botón de "Regresar" de su navegador o el botón de "Cerrar página" si no desea continuar</td>
			</TR>
			<TR>
				<td class="TextGral" align="center"><BR><%=parametrosB.get("175")%><BR></td>
			</TR>
</TABLE>
<%}else{ %>
		<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
			<TR><BR><BR>
				<td class="TextGral" align="center">Hubo un error al enviar la información.<BR>
					Por favor inténtelo nuevamente en unos momentos...<BR>
					<BR><BR>
					<B>Gracias por su comprensión.</B><BR><BR>
					Presione el botón de "Regresar" de su navegador o el botón de "Cerrar página" si no desea continuar</td>
			</TR>
			<TR>
				<td class="TextGral" align="center"><BR><%=parametrosB.get("175")%><BR></td>
			</TR>
</TABLE>
<%}%>
<%@ include file="../participantes/base.jsp" %>
<%}else{
	response.sendRedirect("../participantes/entradaUsuario.jsp");
	%>
<%}%>