<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page import="sis.ejb.EjbParametrosRemote"%>
<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<script type="text/javascript" src="../utilerias.js"></script>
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
function verificaValor(){
    if(document.getElementById("procedencia").value == 11){
        document.getElementById("otraProcedencia").style.visibility='visible';
    }else{
        document.getElementById("otraProcedencia").style.visibility='hidden';
    }
}

function validaFormulario() {
    var campoAValidar = document.getElementById("email").value;
    var mensaje = "";
    
    expr = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
        
    if(document.getElementById("cuenta").value == 0){
        mensaje = mensaje + "Debe especificar una cuenta.\n";
    }
    if(document.getElementById("forma").value == 0){
        mensaje = mensaje + "Debe especificar una forma de deposito.\n";
    }
    if(document.getElementById("procedencia").value == 0){
        mensaje  = mensaje + "Debe especificar una procedencia de los recursos.\n";
    }
    if( !expr.test(campoAValidar) ){
        mensaje = mensaje + "El e-mail: " + campoAValidar + " no es correcto, validar.\n";
    }

    if(mensaje == ""){
        document.reporteDeposito.method="POST";
        document.reporteDeposito.action="reporteDepositoConfirmado.jsp";
        document.reporteDeposito.submit();
    }else{
        window.alert(mensaje);
    }
}

</SCRIPT>
<%
    String plan = request.getParameter("plan");
    Hashtable parametrosB = null;
    EjbParametrosRemote ejbParametros = new sis.ejb.AccesoEJB().inicializaEjbParametros();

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

        String requestTituloFondo=(String)parametrosB.get("99");

        if(plan.equals("1"))request.setAttribute("swf", "menuFondodeAhorroParticipante.swf?requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&idUsuario=1");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());}
%>
<script src="../popcalendar.js" type=""></script>
<%@ include file="../participantes/menu.jsp" %>
<%
    if(((ObjParticipante)session.getAttribute("ObjParticipante"))!=null){
        String premioAlAhorro = "PM";
        
        String etiquetaPatrimonial      = "Patrimonial";
        String etiquetaOrdinaria        = "Ordinaria";
        String etiquetaUniversitaria    = "Universitaria";
        String etiquetaExtraordinaria   = "Extraordinaria";

        String parametroEmpresaJabil    = (String)parametrosB.get("212");
        
        if((parametroEmpresaJabil.equals("Si"))){ //Empresa tipo Jabil
            Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());

            if((parametrosEtiquetas.get("1001"))!=null){
                etiquetaPatrimonial = (String)parametrosEtiquetas.get("1001");
            }
            if((parametrosEtiquetas.get("1002"))!=null){
                etiquetaOrdinaria = (String)parametrosEtiquetas.get("1002");
            }
            if((parametrosEtiquetas.get("1003"))!=null){
                etiquetaUniversitaria = (String)parametrosEtiquetas.get("1003");
            }
            if((parametrosEtiquetas.get("1026"))!=null){
                etiquetaExtraordinaria = (String)parametrosEtiquetas.get("1026");
            }
        }
        
        String etiquetasAportacion[] = new String[5];
        String valorAportacion[]     = new String[5];
        
        etiquetasAportacion[0] = "Seleccione";
        etiquetasAportacion[1] = etiquetaPatrimonial;
        etiquetasAportacion[2] = etiquetaOrdinaria;
        etiquetasAportacion[3] = etiquetaUniversitaria;
        etiquetasAportacion[4] = etiquetaExtraordinaria;
        
        valorAportacion[0] = "0";
        valorAportacion[1] = "" + sis.neg.NegConstantes.movimientosFA.APORTACION_EMPRESA;
        valorAportacion[2] = "" + sis.neg.NegConstantes.movimientosFA.APORTACION_EMPLEADO;
        valorAportacion[3] = "" + sis.neg.NegConstantes.movimientosFA.APORTACION_VOLUNTARIA;
        valorAportacion[4] = "" + sis.neg.NegConstantes.movimientosFA.APORTACION_EXTRAORDINARIA;
        
        String minutos [] = new String [12];
        for(int i=0; i<12; i++){
            if(i<9){
                minutos[i] = "0" + (i+1);
            }else{
                minutos[i] = "" + (i+1);
            }
        }
        
        String segundos [] = new String [60];
        for(int i=0; i<60; i++){
            if(i<10){
                segundos[i] = "0" + i;
            }else{
                segundos[i] = "" + i;
            }
        }
        
%>        
<body>
    <form name="reporteDeposito">
    <table width="60%" bgcolor="#0089CF" align="center">
        <tr><td class="Subseccion">&nbsp;&nbsp;<b>REPORTE DEPOSITO</b></td></tr>
        <tr>
            <td bgcolor="#FFFFFF">
                <br/>
                <center>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <input type="hidden" name="plan" value="<%=plan%>" />
                    <TR>
                        <TD>&nbsp;&nbsp;Banco:</TD>
                        <TD colspan="3"><%=parametrosB.get("239")%></TD>
                    </TR>
                    <TR>
                        <TD>* Fecha del depósito:</TD>
                        <TD colspan="3"><input name="fechaDeposito" type="text" size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(new java.util.Date().getTime())%>" readonly="readonly"><SCRIPT> <!--
                            if (!document.layers) {
                                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDeposito.fechaDeposito,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                            }//-->
                            </SCRIPT>
                        </TD>
                    </TR>
                    <TR>
                        <TD>* Hora del depósito:</TD>
                        <TD colspan="3">
                            <select name="minutos">
                                <%for(int i=0; i<minutos.length; i++){%>
                                <option value="<%=minutos[i]%>"><%=minutos[i]%></option>
                                <%}%>
                            </select> : 
                            <select name="segundos">
                                <%for(int i=0; i<segundos.length; i++){%>
                                <option value="<%=segundos[i]%>"><%=segundos[i]%></option>
                                <%}%>
                            </select>
                            
                            <select name="horario">
                                <option value="AM" selected>AM</option>
				<option value="PM" <%if(premioAlAhorro.equals("PM")) {%>selected<%}%>>PM</option>
                            </select> </TD>
                    </TR>
                    <TR>
                        <TD>* Cuenta:</TD>
                        <TD colspan="3">
                            <SELECT name="cuenta" id="cuenta">
                                <%for(int i=0; i<etiquetasAportacion.length; i++){%>
                                <option value="<%=valorAportacion[i]%>" label="<%=etiquetasAportacion[i]%>"><%=etiquetasAportacion[i]%></option>
                                <%}%>
                            </SELECT>
                        </TD>
                    </TR>
                    <TR>
                        <TD>* Monto:</TD>
                        <TD colspan="3"><INPUT name="monto" id="monto" size="15" maxlength="15" onkeypress="return float_data(this.id);" /></TD>
                    </TR>
                    <TR>
                        <TD>* Forma:</TD>
                        <TD colspan="3">
                            <SELECT name="forma" id="forma">
                                <%for(int i=0; i<sis.neg.NegConstantes.FORMA_DEPOSITO.length; i++){%>
                                <option value="<%=i%>" label="<%=sis.neg.NegConstantes.FORMA_DEPOSITO[i]%>"><%=sis.neg.NegConstantes.FORMA_DEPOSITO[i]%></option>
                                <%}%>
                            </SELECT>
                        </TD>
                    </TR>
                    <TR>
                        <TD>* Procedencia:</TD>
                        <TD colspan="3">
                            <SELECT name="procedencia" id="procedencia" onchange="verificaValor()">
                                <%for(int i=0; i<sis.neg.NegConstantes.PROCEDENCIA_DEPOSITO.length; i++){%>
                                <option value="<%=i%>" label="<%=sis.neg.NegConstantes.PROCEDENCIA_DEPOSITO[i]%>"><%=sis.neg.NegConstantes.PROCEDENCIA_DEPOSITO[i]%></option>
                                <%}%>
                            </SELECT>
                        </TD>
                    </TR>
                    <TR>
                        <TD>&nbsp;</TD>
                        <TD colspan="3">
                            <div id="otraProcedencia" style="visibility:hidden"><INPUT name="otraProcedenciaD" size="20" maxlength="50" /></div>
                        </TD>
                    </TR>
                    <TR>
                        <TD>&nbsp;&nbsp;Teléfono :<br>&nbsp;&nbsp;(para aclaraciones)</TD>
                        <TD class="texto"><INPUT name="lada" size="5" maxlength="5" onkeypress="return float_data(this.id);" /></TD>
                        <TD class="texto"><INPUT name="numero" size="15" maxlength="15" onkeypress="return float_data(this.id);" /></TD>
                        <TD class="texto"><INPUT name="extension" size="5" maxlength="5" onkeypress="return float_data(this.id);" /></TD>
                    </TR>
                    <TR>
                        <TD></TD>
                        <TD>Lada</TD>
                        <TD>Número</TD>
                        <TD>Extensión</TD>
                    </TR>
                    <TR>
                        <TD>* Email:</TD>
                        <TD colspan="3"><INPUT name="email" id="email" size="40" maxlength="100" /></TD>
                    </TR>
                    <TR>
                        <TD>&nbsp;&nbsp;Nota:</TD>
                        <TD colspan="3"><INPUT name="nota" size="60" maxlength="200" /></TD>
                    </TR>
                    <TR>
                        <TD colspan="4">&nbsp;</TD>
                    </TR>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="center" colspan="4">
                            <input type="hidden" name="plan" value="<%=plan%>"/>
                            <input type="image" src="../imagenes/botonEnviar.gif" value="Reportar Deposito" onclick="validaFormulario()" />
                        </TD>
                    </TR>
                    <TR>
                        <TD colspan="4">&nbsp;</TD>
                    </TR>
                    <TR>
                        <TD colspan="4" class="texto">* Campos obligatorios</TD>
                    </TR>
                </TABLE>
                </center>
            </td>
        </tr>
    </table>
    </form>
</body>
<%}else{%>
<jsp:forward page="../participantes/index.jsp" />
<%}%>
<%@ include file="../participantes/base.jsp" %>