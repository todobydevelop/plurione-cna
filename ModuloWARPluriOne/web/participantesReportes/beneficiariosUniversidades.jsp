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

        Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante) session.getAttribute("ObjParticipante")).getIdGrupo());
        String requestTituloFondo = (String) parametrosB.get("99");
        int botMulti = 0;
        int botPres = 0;
        int botRetiro = 0;
        int botDescuento = 0;
        int botDescuentoCuota = 0;

        int bflex1 = 0;
        int bflex2 = 0;
        int bflex3 = 0;
        int bflex4 = 0;

        int reportePrestamos = 0;

        if (((String) parametrosB.get("59")).equals("3")) { //Si es la Caja de Ahorro Multiplan
            botMulti = 1;
        }
        if (((String) parametrosB.get("10")).equals("Si") & ((String) parametrosB.get("190")).equals("Si")) { //Se admiten préstamos
            botPres = 1;
        }
        if (((String) parametrosB.get("217")).equals("Si")) {
            botRetiro = 1;
        }
        if (((String) parametrosB.get("212")).equals("Si")) {//Empresa tipo Jabil
            botDescuento = 1;
        }
        if (((String) parametrosB.get("248")).equals("Si") | ((String) parametrosB.get("212")).equals("Si")) {//Empresa admite descuentos
            botDescuentoCuota = 1;
        }
        if (((String) parametrosB.get("168")).equals("Si")) {
            reportePrestamos = 4;
        }

        if (((String) parametrosB.get("240")).equals("Si")) {
            bflex1 = 1;
        }
        if (((String) parametrosB.get("241")).equals("Si")) {
            bflex2 = 1;
        }
        if (((String) parametrosB.get("242")).equals("Si")) {
            bflex3 = 1;
        }
        if (((String) parametrosB.get("243")).equals("Si")) {
            bflex4 = 1;
        }

        if (plan.equals("1")) {
            request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
        } else if (plan.equals("3") || plan.equals("4")) {
            request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante=" + ((ObjParticipante) session.getAttribute("ObjParticipante")).getIdParticipante() + "&bflex1=" + bflex1 + "&bflex2=" + bflex2 + "&bflex3=" + bflex3 + "&bflex4=" + bflex4 + "&idUsuario=1&botMulti=" + botMulti + "&botPres=" + botPres + "&botRetiro=" + botRetiro + "&botDescuento=" + botDescuento + "&botDescuentoCuota=" + botDescuentoCuota + "&botRepPres=" + reportePrestamos + "&plan=" + plan + "&requestTituloFondo=" + requestTituloFondo + "&idGrupo=" + ((ObjParticipante) session.getAttribute("ObjParticipante")).getIdGrupo());
        }
    %>
    <%@ include file="../participantes/menu.jsp" %>
    <%
        long hi = new Date().getTime();
        NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
        DecimalFormat df = (DecimalFormat) nf;
        df.applyPattern("$###,###,###,##0.00");

        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
        Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
        ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
        String dirWeb = texto.getString("dirWeb");
        String dirInterno = texto.getString("dirInterno");

        Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(objParticipante.getIdParticipante(), plan, "Beneficiario");
        Vector listaBeneficiarios = new Vector();
        for (int i = 0; i < listaObjPC.size(); i++) {
            int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
            ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
            listaBeneficiarios.add(objBeneficiario);
        }
        int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(objParticipante.getIdParticipante(), plan);
        long fechaL = sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal((String) parametros.get("92")));
        //new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(), plan) ;

        double total = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios

        //1.- Aportación Universitaria 2.- Intereses Universitarios 3.- Retiros Universitarios
        double[] valoresUniv = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().getMontosUniversitarios(idCuenta, fechaL);
        valoresUniv[0] = valoresUniv[0] / listaBeneficiarios.size();
        valoresUniv[1] = valoresUniv[1] / listaBeneficiarios.size();
        valoresUniv[2] = valoresUniv[2] / listaBeneficiarios.size();
        String mensaje = request.getParameter("mensaje");

    %>
    <link rel="stylesheet" href="../general.css">
    <TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
        <TR>
            <TD>
                <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
                    <TR>
                        <TD>
                            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                                <TR>
                                    <td align="right" class="imprimir_movimientos_negrita">Fecha de Actualizaci&oacute;n: <%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(fechaL))%></td>
                                </tr>
                            </TABLE>
                        </TD>
                    </TR>
                    <TR>
                        <TD>
                            <form name="estadoDeCuentaParticipanteFA" action="" method="POST">
                                <CENTER>
                                    <BR/>
                                    <BR/>
                                    <TABLE width="80%" BGCOLOR="#0089CF">
                                        <TR>
                                            <TD CLASS="Subseccion">				&nbsp;&nbsp;
                                                <B>Personas Designadas</B>
                                            </TD>
                                        </TR>
                                        <TR>
                                            <TD BGCOLOR="#FFFFFF">
                                                <BR>
                                        <CENTER>
                                            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                                                <%if (listaBeneficiarios.size() > 0) {				%>

                                                <%if (mensaje != null) {%>
                                                <TR>
                                                    <TD COLSPAN="11" CLASS="mensaje"><%=mensaje%></TD>
                                                </TR>
                                                <%}					%>
                                                <TR BGCOLOR="#0089CF" CLASS="Subseccion">
                                                    <TH>NOMBRE</TH>
                                                    <TH>PARENTESCO</TH>
                                                    <TH>FECHA ALTA</TH>
                                                    <TH>EDAD DE ALTA</TH>
                                                    <TH>FECHA DE NACIMIENTO</TH>
                                                    <TH>EDAD ACTUAL</TH>
                                                    <TH>OBJETIVO</TH>
                                                    <TH>CANTIDAD ACUMULADA</TH>
                                                    <TH>INTERESES</TH>
                                                    <TH>RETIROS</TH>
                                                    <TH>SALDO</TH>
                                                </TR>
                                                <%
                                                    double cantidadAcumulada = 0.0, intereses = 0.0, retiros = 0.0;
                                                    for (int i = 0; i < listaBeneficiarios.size(); i++) {
                                                        ObjBeneficiario objBeneficiario = (ObjBeneficiario) listaBeneficiarios.get(i);
                                                        double subTotal = valoresUniv[0] + valoresUniv[1] - valoresUniv[2];
                                                        cantidadAcumulada += valoresUniv[0];
                                                        intereses += valoresUniv[1];
                                                        retiros += valoresUniv[2];
                                                %>
                                                <TR>
                                                    <TD BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <%= objBeneficiario.getNombre()%>
                                                    </TD>
                                                    <TD BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <%= objBeneficiario.getDescripcion()%>
                                                    </TD>
                                                    <%if (objBeneficiario.getFechaAlta() == 0) {%>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        No definida
                                                    </TD>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        No definida
                                                    </TD>
                                                    <%} else {%>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <%= sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(objBeneficiario.getFechaAlta()))%>
                                                    </TD>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <%=Math.abs((int) (((objBeneficiario.getFechaNacimiento() - objBeneficiario.getFechaAlta()) / (1000 * 60 * 60 * 24)) / 365))%>
                                                    </TD>
                                                    <%}%>
                                                    <%if (objBeneficiario.getFechaNacimiento() == 0) {%>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        No definida
                                                    </TD>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        -
                                                    </TD>
                                                    <%} else {%>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <%= sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(objBeneficiario.getFechaNacimiento()))%>
                                                    </TD>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <%= ((int) (((new Date().getTime() - objBeneficiario.getFechaNacimiento()) / (1000 * 60 * 60 * 24)) / 365))%>
                                                        <%/*=(int)(sis.neg.HerramientasFecha.diferenciaDeDiasEfectivos(fechaLong,objBeneficiario.getFechaNacimiento()))/360*/%>
                                                    </TD>
                                                    <%}%>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(objBeneficiario.getObjetivo()))%>
                                                    </TD>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <%=sis.neg.HerramientasFormato.formatoNumero(valoresUniv[0])%>
                                                    </TD>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <%=sis.neg.HerramientasFormato.formatoNumero(valoresUniv[1])%>
                                                    </TD>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <%=sis.neg.HerramientasFormato.formatoNumero(valoresUniv[2])%>
                                                    </TD>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <%=sis.neg.HerramientasFormato.formatoNumero(subTotal)%>
                                                    </TD>
                                                </TR>
                                                <%}%>
                                                <TR>
                                                    <TD BGCOLOR="#EAF4FF">&nbsp;

                                                    </TD>
                                                    <TD BGCOLOR="#EAF4FF">&nbsp;

                                                    </TD>
                                                    <TD BGCOLOR="#EAF4FF">&nbsp;

                                                    </TD>
                                                    <TD BGCOLOR="#EAF4FF">&nbsp;

                                                    </TD>
                                                    <TD BGCOLOR="#EAF4FF">&nbsp;

                                                    </TD>
                                                    <TD BGCOLOR="#EAF4FF">&nbsp;

                                                    </TD>
                                                    <TD BGCOLOR="#EAF4FF" class="campoReporte" >
                                                        <strong>Total</strong>
                                                    </TD>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <strong><%=sis.neg.HerramientasFormato.formatoNumero(cantidadAcumulada)%></strong>
                                                    </TD>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <strong><%=sis.neg.HerramientasFormato.formatoNumero(intereses)%></strong>
                                                    </TD>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <strong><%=sis.neg.HerramientasFormato.formatoNumero(retiros)%></strong>
                                                    </TD>
                                                    <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                        <strong><%=sis.neg.HerramientasFormato.formatoNumero(cantidadAcumulada + intereses - retiros)%></strong>
                                                    </TD>
                                                </TR>
                                                <%} else { //fin del if		%>
                                                <TR>
                                                    <TD COLSPAN="11" CLASS="mensaje">No se han dado de alta personas designadas.</TD>
                                                </TR>
                                                <%}	%>
                                            </TABLE>
                                        </CENTER>
                                        <BR>
                                        </TD>
                                        </TR>
                                    </TABLE>
                                </CENTER>
                            </form>
                        </TD>
                    </TR>
                </TABLE>
            </TD>
        </TR>
    </TABLE>


    <%@ include file="../participantes/base.jsp" %>
