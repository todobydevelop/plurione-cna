<%@page import="sis.dat.DatInformacionParticipante"%>
<%@page import="sis.ejb.EjbParametrosRemote"%>
<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page import="sis.ejb.EjbPrestamosRemote"%>
<%@page import="sis.ejb.EjbInteresesRemote"%>
<%@page import="sis.ejb.EjbMovimientosRemote"%>
<%@page import="org.apache.log4j.Logger"%>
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
<script src="../utilerias.js" type="text/javascript"></script>
<%
    Logger log = Logger.getLogger("prestamosOrdinarios");
    String plan = request.getParameter("plan");
    Hashtable parametrosB = null;
    EjbParametrosRemote ejbParametros = new sis.ejb.AccesoEJB().inicializaEjbParametros();
    String requestTituloFondo="";
    String tituloPlanMensaje = "";

    if(((ObjParticipante)session.getAttribute("ObjParticipante"))!=null){
        
        parametrosB = ejbParametros.obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());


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

        if(plan.equals("1")){
            request.setAttribute("swf", "menuFondodeAhorroParticipante.swf?requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&idUsuario=1");
        }else if(plan.equals("3")||plan.equals("4")){
            request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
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
    }

%>
<%@ include file="../participantes/menu.jsp" %>
<script src="../popcalendar.js" type="text/javascript"></script>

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
<%if(!(null != request.getParameter("tipoPrestamo") && ((String)request.getParameter("tipoPrestamo")).equals("2"))){%>
<SCRIPT LANGUAGE="JavaScript">
    function checkSubmit(){
	document.getElementById("btsubmit").value = "Enviando...";
	document.getElementById("btsubmit").disabled = true;
	return true;
    }
</SCRIPT>
<%
}
    if(permisosPlan.get("1") != null)	   plan = "1";
    else if(permisosPlan.get("2") != null) plan = "2";
    if(permisosPlan.get("3") != null)      plan = "3"; 
    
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
    
    String tipoPrestamo = "0";
    
    if(null != request.getParameter("tipoPrestamo")){
        tipoPrestamo = (String)request.getParameter("tipoPrestamo");
    }
%>
<%if(tipoPrestamo.equals("0")){%>
<BR><BR>
<CENTER>
<form id="menuPrestamosOrdinarios" name="menuPrestamosOrdinarios" method="POST" action="menuPrestamosOrdinarios.jsp" >
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITUD DE PRESTAMOS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <INPUT type="hidden" name="plan" value="<%=plan%>" />
                    <TR><TD CLASS="instruccion">
                            Seleccione el tipo de préstamo
                            <SELECT size="1" name="tipoPrestamo" onchange="submit()">
				<OPTION selected value = "0">--Seleccione--</OPTION>
				<OPTION value = "1">Pr&eacute;stamo Ordinario</OPTION>
                                <OPTION value = "2">Pr&eacute;stamo Garant&iacute;a</OPTION>
                            </SELECT>
                        </TD>
                    </TR>
		</TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%}else if(tipoPrestamo.equals("1")){// prestamos tipo Ordinario


NegPrestamosConLog negPrestamosConLog = new NegPrestamosConLog();
                                                   // bjParticipante objParticipante,                          String plan,     long fecha,                boolean validaIDDescripcion,       int idDescripcion
String revision = negPrestamosConLog.validaPrestamo((ObjParticipante)session.getAttribute("ObjParticipante"),         plan,new java.util.Date().getTime(),                        true,sis.neg.NegConstantes.PRESTAMOS_ID_DESCRIPCION.PrestamoOrdinario.getValor());

if(revision.equals("")){

//PRESTAMO ORDINARIO
DatInformacionParticipante datInformacionParticipante = ejbPart.traeInformacionParticipante(objParticipante.getIdParticipante());

//Se verifica la primera fecha de aportacion como empleado
//String fechaPruebaIngresoCaja       = sis.neg.HerramientasFecha.convierteLongACadenaCorta(ejbM.obtenerFechaPrimerMovimiento(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),1002));
//String fechaPruebaEntradaEmpresa    = datInformacionParticipante.getFechaIngreso();
//String fechaPruebaEntradaEmpresa    = String.valueOf(objParticipante.getFechaIngreso());

String validacion = "";

if(request.getParameter("validacion") != null){
    validacion = (String) request.getParameter("validacion");
}

//long fechaIngresoEmpresaLong = 0;
String valorFechaIngreso = ejbPart.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 47); //47: Fecha de Ingreso
long fechaIngresoEmpresaLong =  valorFechaIngreso.equals("")?0:HerramientasFecha.convierteCadenaALong(valorFechaIngreso);

long fechaIngresoPlan = objParticipante.getFechaIngreso();
double salarioMensual = 0;

sis.neg.NegValidacionPrestamo negValidacionPrestamo = new sis.neg.NegValidacionPrestamo();

String validacionPrestamo = "";

try{
   // fechaIngresoEmpresaLong = sis.neg.HerramientasFecha.convierteCadenaCortaALong(fechaPruebaEntradaEmpresa);
    validacionPrestamo = negValidacionPrestamo.validaPrestamoOrdinario(fechaIngresoEmpresaLong,fechaIngresoPlan,parametrosB);
    
}catch(Exception e){
   
    validacionPrestamo += "<b>No se puede solicitar el préstamo</b> <br><br>No se ha registrado la fecha de ingreso a la Empresa - Verificar con Recursos Humanos.<br>";
}

try{
    salarioMensual = Double.parseDouble(datInformacionParticipante.getSalarioMensual());
}catch(Exception e){
    validacionPrestamo += "<b>No se puede solicitar el préstamo</b> <br><br>No se ha registrado el salario mensual - Verificar con Recursos Humanos.<br>";
}
double maxPrestar=0;
ObjPrestamoOrdinario objPrestamoOrdinario = new ObjPrestamoOrdinario();
ObjConstanteSistema constanteSistema = ejbParametros.obtenerConstanteSistema(8);
try {
        maxPrestar = Double.parseDouble(constanteSistema.getValor());
        objPrestamoOrdinario = negValidacionPrestamo.getInformacionPrestamoOrdinario(fechaIngresoEmpresaLong, salarioMensual, maxPrestar);
    } catch (Exception e) {
        validacionPrestamo += "<b>No se ha dado de alta el límite máximo a prestar</b> <br><br>Verificar con Recursos Humanos.<br>";
    }


String cantidad = "0";
int numeroPagos = objPrestamoOrdinario.getPlazoMaximoDePago();

if(null != request.getParameter("cantidad")){
    cantidad = request.getParameter("cantidad");
}
if(null != request.getParameter("numeroPagos")){
    numeroPagos = Integer.parseInt(request.getParameter("numeroPagos"));
}


%>
<BR><BR>
<CENTER>
    
<%if(validacionPrestamo.equals("")){%>  


<TABLE width="80%" BGCOLOR="#0089CF">
    <TR>
	<TD CLASS="Subseccion">&nbsp;&nbsp;
            <B>De acuerdo a su antig&uuml;edad usted puede solicitar:</B>
	</TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
                <CENTER>
                <FORM name="menuPrestamosOrdinarios" action="verificaPrestamoOrdinario.jsp" method="POST">
                <INPUT type="hidden" name="plan" value="<%=plan%>" />
                <INPUT type="hidden" name="tipoPrestamo" value="<%=tipoPrestamo%>" />
                <INPUT type="hidden" name="maximoAPrestar" value="<%=objPrestamoOrdinario.getMaximoAPrestar()%>" />
		<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                    <%if(request.getParameter("validacion") != null){%>
                        <TH colspan="3"><%=validacion%></TH>
                    <%}%>
                        
                          <% String msjEnSolDePrestamos2=(String)(parametrosB.get("260"));

                                if((msjEnSolDePrestamos2.equals("")) || (msjEnSolDePrestamos2.equals(" ") )){

                                }else{
                                %>   

                              <tr>
                                  <td align="center" colspan="3" style="background-color: #FF0000; "><b><span class="TextGral" style="color: white "><%=msjEnSolDePrestamos2%></span></b></td>
                              </tr>
                              <% }%>
                        
                    <TR BGCOLOR="#0089CF" CLASS="Subseccion">
                        <TH>Plazo m&aacute;ximo en meses a pagar</TH>
			<TH>Meses de salario a prestar</TH>
                        <TH>Importe m&aacute;ximo a prestar</TH>
                    </TR>
                    <TR BGCOLOR="#FFFFFF" CLASS="texto">
                        <TH><%=objPrestamoOrdinario.getPlazoMaximoDePago()%></TH>
			<TH><%=objPrestamoOrdinario.getMesesDeSalarioOtorgados()%></TH>
                        <TH><%=sis.neg.HerramientasFormato.formatoNumero(objPrestamoOrdinario.getMaximoAPrestar())%></TH>
                    </TR>
                    <TR BGCOLOR="#FFFFFF" CLASS="texto"><TH colspan="3">&nbsp;</TH></TR>
                    <TR BGCOLOR="#FFFFFF" CLASS="texto">
                        <TH><select size="1" name="numeroPagos" id="numeroPagos">
                                <%for(int j=(objPrestamoOrdinario.getPlazoMaximoDePago()); j>0; j--){
                                    
                                    %>
                                    <option value="<%=j%>" <%if(j == numeroPagos){%>selected<%}%> ><%=j%></option>
                                <%}%>
                            </select>
                        </TH>
                        <TH>Importe a solicitar: </TH>
                        <TH><input type="text" size="25" name="cantidad" id="cantidad" value="<%=cantidad%>" onkeypress="return numerosyDecimales(event,this);"></TH>
                    </TR>
                    <TR BGCOLOR="#FFFFFF" CLASS="texto"><TH colspan="3">&nbsp;</TH></TR>
                    <TR>
                        <TH align="center"><input type="image" src="../imagenes/botonEnviar.png"></TH>
                        <TH>&nbsp;</TH>
                        <TH><A HREF="solicitarPrestamo.jsp?plan=<%=plan%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TH>
                    </TR>
                    <TR BGCOLOR="#FFFFFF" CLASS="texto"><TH colspan="3">&nbsp;</TH></TR>
                </TABLE>
                </FORM>
                </CENTER>
        </TD>
    </TR>
</TABLE>

<%}else{%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFmiFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED"><%=validacionPrestamo %></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
<br /><br /><br />

</CENTER>
<%}%>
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
</CENTER>
<%}else if(tipoPrestamo.equals("2")){  // tipo prestamos garantia
    
    NegPrestamosConLog negPrestamosConLogGarantia = new NegPrestamosConLog();
    String revisionGarantia="";
    revisionGarantia=  negPrestamosConLogGarantia.validaPrestamo((ObjParticipante)session.getAttribute("ObjParticipante"), plan,new java.util.Date().getTime(),                        true,sis.neg.NegConstantes.PRESTAMOS_ID_DESCRIPCION.PrestamoGarantia.getValor());
    /////////////NUEVAS REGLAS DE VALIDACION//////////////////
    
    //if()
    if(revisionGarantia.equals("")){
   DatInformacionParticipante datInformacionParticipante2  = ejbPart.traeInformacionParticipante(objParticipante.getIdParticipante());

        String valorFechaIngreso = ejbPart.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 47); //47: Fecha de Ingreso
        long fechaIngresoEmpresaLong =  valorFechaIngreso.equals("")?0:HerramientasFecha.convierteCadenaALong(valorFechaIngreso);

        long fechaIngresoPlan = objParticipante.getFechaIngreso();
        double salarioMensual = 0;

        sis.neg.NegValidacionPrestamo negValidacionPrestamo = new sis.neg.NegValidacionPrestamo();
        String validacionPrestamo = "";

        try{
           validacionPrestamo = negValidacionPrestamo.validaPrestamoOrdinario(fechaIngresoEmpresaLong,fechaIngresoPlan,parametrosB);

        }catch(Exception e){

            validacionPrestamo += "<b>No se puede solicitar el préstamo</b> <br><br>No se ha registrado la fecha de ingreso a la Empresa - Verificar con Recursos Humanos.<br>";
        }

        try{
            salarioMensual = Double.parseDouble(datInformacionParticipante2.getSalarioMensual());
        }catch(Exception e){
            validacionPrestamo += "<b>No se puede solicitar el préstamo</b> <br><br>No se ha registrado el salario mensual - Verificar con Recursos Humanos.<br>";
        }
        double maxPrestar=0;
        ObjPrestamoOrdinario objPrestamoOrdinario = new ObjPrestamoOrdinario();
        ObjConstanteSistema constanteSistema = ejbParametros.obtenerConstanteSistema(8);
        try {
                maxPrestar = Double.parseDouble(constanteSistema.getValor());
                objPrestamoOrdinario = negValidacionPrestamo.getInformacionPrestamoOrdinario(fechaIngresoEmpresaLong, salarioMensual, maxPrestar);
            } catch (Exception e) {
                validacionPrestamo += "<b>No se ha dado de alta el límite máximo a prestar</b> <br><br>Verificar con Recursos Humanos.<br>";
            }


    /////////////////////////////////////  

    if(validacionPrestamo.equals("")){
         DatInformacionParticipante datInformacionParticipante = ejbPart.traeInformacionParticipante(objParticipante.getIdParticipante());

    %>

    <jsp:forward page="../participantesPrestamo/solicitarPrestamo.jsp">
        <jsp:param name="plan" value="<%=plan%>" /> 
        <jsp:param name="tipoPrestamo" value="2" /> 
    </jsp:forward>
    <%      
        }else{
    %>
    <BR><BR>
    <CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>
            <TR>
                    <TD BGCOLOR="#FFFFFF">
                            <BR>
                            <CENTER>
                            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                                    <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED"><%=validacionPrestamo %></TD></TR>
                            </TABLE>
                            </CENTER>
                            <BR>
                    </TD>
            </TR>
    </TABLE>
    <br /><br /><br />

    </CENTER>

    
    
    
    <%}
    }else {//si la revision de prestamos Garantia sobre pasa el numero de permitidos    %>

    <BR><BR>
    <CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>
            <TR>
                    <TD BGCOLOR="#FFFFFF">
                            <BR>
                            <CENTER>
                            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                                    <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED"><%=revisionGarantia %></TD></TR>
                            </TABLE>
                            </CENTER>
                            <BR>
                    </TD>
            </TR>
    </TABLE>
    <br /><br /><br />

    </CENTER>

    <%}%>
   
<%}else{%>
<jsp:forward page="../participantes/index.jsp" />
<%}%>
<%@ include file="../participantes/base.jsp" %> 

