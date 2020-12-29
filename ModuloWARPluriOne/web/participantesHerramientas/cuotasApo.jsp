<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page import="sis.ejb.EjbParametrosRemote"%>
<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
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
</SCRIPT>
<%
    String plan = request.getParameter("plan");
    String mensajeError = "";
    
    if(null != request.getParameter("mensajeError")){
        mensajeError = request.getParameter("mensajeError");
    }
    
    Hashtable parametrosB = null;
    EjbParametrosRemote ejbParametros = new sis.ejb.AccesoEJB().inicializaEjbParametros();
    
    int botMulti = 0;

    if(((ObjParticipante)session.getAttribute("ObjParticipante"))!=null){
        parametrosB = ejbParametros.obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());

        if(((String)parametrosB.get("40")).equals("8")){
        %>
        <jsp:forward page="../participantesPrestamo/calcPagosUniversal.jsp"></jsp:forward>
        <%}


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
<%@ include file="../participantes/menu.jsp" %>
<script src="../utilerias.js" type="text/javascript"></script>
<%if(objParticipante!=null){

    if(permisosPlan.get("1") != null)	   plan = "1";
    else if(permisosPlan.get("2") != null) plan = "2";
    if(permisosPlan.get("3") != null)      plan = "3"; 
    
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");
    
    EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    
    String etiquetaPatrimonial = "Patrimonial";
    String etiquetaOrdinaria = "Ordinaria";
    String etiquetaUniversitaria = "Universitaria";
    String etiquetaExtraordinaria = "Extraordinaria";
    Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objParticipante.getIdGrupo());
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
    
    String valorCuotaApo1 = epr.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 48); //Descuento Aportación 1
    double cuotaApo1 = valorCuotaApo1.equals("")?0.0:Double.parseDouble(valorCuotaApo1);
    String valorCuotaApo2 = epr.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 49); //Descuento Aportación 2
    double cuotaApo2 = valorCuotaApo2.equals("")?0.0:Double.parseDouble(valorCuotaApo2);
    String valorCuotaApo3 = epr.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 50); //Descuento Aportación 3
    double cuotaApo3 = valorCuotaApo3.equals("")?0.0:Double.parseDouble(valorCuotaApo3);
    String valorCuotaApo4 = epr.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 51); //Descuento Aportación 4
    double cuotaApo4 = valorCuotaApo4.equals("")?0.0:Double.parseDouble(valorCuotaApo4);
    
    String valorSolCuotaApo1 = epr.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 52); //Solicitud Descuento Aportación 1
    double solCuotaApo1 = valorSolCuotaApo1.equals("")?0.0:Double.parseDouble(valorSolCuotaApo1);
    String valorSolCuotaApo2 = epr.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 53); //Solicitud Descuento Aportación 2
    double solCuotaApo2 = valorSolCuotaApo2.equals("")?0.0:Double.parseDouble(valorSolCuotaApo2);
    String valorSolCuotaApo3 = epr.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 54); //Solicitud Descuento Aportación 3
    double solCuotaApo3 = valorSolCuotaApo3.equals("")?0.0:Double.parseDouble(valorSolCuotaApo3);
    String valorSolCuotaApo4 = epr.buscaInformacionDeParticipante(objParticipante.getClave(), objParticipante.getIdGrupo(), plan, 55); //Solicitud Descuento Aportación 4
    double solCuotaApo4 = valorSolCuotaApo4.equals("")?0.0:Double.parseDouble(valorSolCuotaApo4);

    String movimientosSeleccionados = (String)parametrosB.get("11");

%>

<body>
    <form action="cuotasApoConfirmado.jsp" method="post">
        <br/>
        <br/>
    <table width="60%" bgcolor="#0089CF" align="center">
        <tr><td class="Subseccion">&nbsp;&nbsp;<b>MODIFICACIÓN DE CUOTAS</b></td></tr>
        <tr>
            <td bgcolor="#FFFFFF">
                <br/>
                <center>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">  
                    <%if(plan.equals("3")){if(!mensajeError.equals("")){%>
                    <TR>
                        <TD class="nota" colspan="4">
                            <SPAN><%=mensajeError%></SPAN>
                        </TD>
                    </TR>
                    <%}}%>
                    <TR>
                        <TD BGCOLOR="#C9E0ED" align="center" colspan="2">
                            <SPAN CLASS="lista"><B>DESCUENTO DE APORTACIÓN ACTUAL</B></SPAN>
                        </TD>
                        <TD BGCOLOR="#C9E0ED" align="center" colspan="2">
                            <SPAN CLASS="lista"><B>CAPTURA DEL NUEVO DESCUENTO</B></SPAN>
                        </TD>
                    </TR>
                    <%if(botMulti==1){%>
                    <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="4">&nbsp;</TD></TR>
                    
                    <%if(movimientosSeleccionados.charAt(0) == '1'){%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left" colspan="1">
                            <SPAN CLASS="lista"><B><%=etiquetaPatrimonial%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="right" colspan="1">
                            <SPAN CLASS="lista"><B><%=df.format(cuotaApo1)%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="center" colspan="2">
                            <input type="text" size="10" name="solCuotaApo1" id="solCuotaApo1" value="<%=solCuotaApo1%>" onkeypress="return numerosyDecimales(event,this);" />
                        </TD>
                    </TR>
                    <%}else{%>
                    <input type="hidden" name="solCuotaApo1" value="0"/>
                    <%}%>
                    
                    <%if(movimientosSeleccionados.charAt(2) == '1'){%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left" colspan="1">
                            <SPAN CLASS="lista"><B><%=etiquetaOrdinaria%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="right" colspan="1">
                            <SPAN CLASS="lista"><B><%=df.format(cuotaApo2)%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="center" colspan="2">
                            <input type="text" size="10" name="solCuotaApo2" id="solCuotaApo2" value="<%=solCuotaApo2%>" onkeypress="return numerosyDecimales(event,this);" />
                        </TD>
                    </TR>
                    <%}else{%>
                    <input type="hidden" name="solCuotaApo2" value="0"/>
                    <%}%>
                    
                    <%if(movimientosSeleccionados.charAt(4) == '1'){%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left" colspan="1">
                            <SPAN CLASS="lista"><B><%=etiquetaUniversitaria%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="right" colspan="1">
                            <SPAN CLASS="lista"><B><%=df.format(cuotaApo3)%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="center" colspan="2">
                            <input type="text" size="10" name="solCuotaApo3" id="solCuotaApo3" value="<%=solCuotaApo3%>" onkeypress="return numerosyDecimales(event,this);" />
                        </TD>
                    </TR>
                    <%}else{%>
                    <input type="hidden" name="solCuotaApo3" value="0"/>
                    <%}%>
                    
                    <%if(movimientosSeleccionados.charAt(23) == '1'){%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left" colspan="1">
                            <SPAN CLASS="lista"><B><%=etiquetaExtraordinaria%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="right" colspan="1">
                            <SPAN CLASS="lista"><B><%=df.format(cuotaApo4)%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="center" colspan="2">
                            <input type="text" size="10" name="solCuotaApo4" id="solCuotaApo4" value="<%=solCuotaApo4%>" onkeypress="return numerosyDecimales(event,this);" />
                        </TD>
                    </TR>
                    <%}else{%>
                    <input type="hidden" name="solCuotaApo4" value="0"/>
                    <%}%>
                    
                    
                    <%}else{%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left" colspan="1">
                            <SPAN CLASS="lista"><B>Aportaci&oacute;n empleado </B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="right" colspan="1">
                            <SPAN CLASS="lista"><B><%=df.format(cuotaApo2)%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="center" colspan="2">
                            <input type="text" size="10" name="solCuotaApo2" id="solCuotaApo2" value="<%=solCuotaApo2%>" onkeypress="return numerosyDecimales(event,this);" />
                        </TD>
                    </TR>
                    <input type="hidden" name="solCuotaApo1" value="0"/>
                    <input type="hidden" name="solCuotaApo3" value="0"/>
                    <input type="hidden" name="solCuotaApo4" value="0"/>
                    <%}%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="center" colspan="4">
                            <input type="hidden" name="plan" value="<%=plan%>"/>
                            <input type="image"src="../imagenes/botonEnviar.gif" value="Solicitar Nuevos Descuentos" />
                        </TD>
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