<%@ page language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*,sis.dat.*" session="true"%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
        <title>Reporte de Prestamos</title>
        <style type="text/css">
        .SubseccionRep {
	font-size : 14px;
	font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color : white;
	padding: 3px;
        }
        </style>
    </head>
    <body>
        <div align="center">
            <%
                        sis.ejb.EjbParticipantesRemote epr  = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
                        sis.ejb.EjbParametrosRemote eparamr = new sis.ejb.AccesoEJB().inicializaEjbParametros();
                        sis.ejb.EjbGruposRemote egrupos     = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
                        sis.ejb.EjbInteresesRemote eInteres = new sis.ejb.AccesoEJB().inicializaEjbIntereses();

                        int idGrupo = Integer.parseInt((String)request.getParameter("idGrupo"));
                        int idParticipante = Integer.parseInt((String)request.getParameter("idParticipante"));

                        String infoPeriodo = request.getParameter("infoPeriodo");
                        double infoPayments = Double.parseDouble((String)request.getParameter("infoPayments"));
                        double infoDescuento = Double.parseDouble((String)request.getParameter("infoDescuento"));
                        double infoAguinaldo = Double.parseDouble((String)request.getParameter("infoAguinaldo"));
                        double infoFondoAhorro = Double.parseDouble((String)request.getParameter("infoFondoAhorro"));
                        double cantidad = (Double.parseDouble((String)request.getParameter("cantidad"))*-1);

                        double vPinfoDescuento = Double.parseDouble((String)request.getParameter("vPinfoDescuento"))*-1;
                        double vPinfoAguinaldo = Double.parseDouble((String)request.getParameter("vPinfoAguinaldo"))*-1;
                        double vPinfoFondoAhorro = Double.parseDouble((String)request.getParameter("vPinfoFondoAhorro"))*-1;

                        int numeroDePagos = (Integer.parseInt((String)request.getParameter("numeroDePagos")));
                        int periodicidadCrono = 0;
                        int diasFinales = 0;

                        ObjGrupo objGrupo = (ObjGrupo)egrupos.buscaGrupo(idGrupo);
                        ObjParticipante op = (ObjParticipante)epr.buscaParticipante(idParticipante);

                        Hashtable parametros = eparamr.obtenerParametrosDeGrupo(idGrupo);
                        response.setContentType("application/word");
                        response.setHeader("Content-Disposition", "attachment; filename=\"dispersionCargo.doc\"");
                        //Para Obtener la direccion absoluta de las imagenes
                        StringBuffer url = request.getRequestURL();
                        url.delete(url.lastIndexOf("/"), url.length());
                        url.delete(url.lastIndexOf("/"), url.length());
                        String imagenesurl = url + "/imagenes/";
                        ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
                        String dirWeb = texto.getString("dirWeb");
                        String dirInterno = texto.getString("dirInterno");
                        Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();

%>
            <table border="0" cellspacing="2" width="100%">
                <tr>
                    <td><IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>" alt=""></td>
                    <td>&nbsp;</td>
                    <td align="right"><IMG src=<%=dirInterno + nombresImagenes.get(""+idGrupo)%> alt=""></td>
                </tr>
                <tr>
                    <TD align="right" colspan="3">&nbsp;</TD>
                </tr>
                <tr>
                    <TD align="right" colspan="3">&nbsp;</TD>
                </tr>
                <tr>
                    <td colspan="3"><p><strong>Cálculo de Préstamo e Intereses solicitado a la Caja de Ahorro de los empleados de <%=objGrupo.getNombre()%></strong><br></p></td>
                </tr>
                <tr>
                    <td colspan="3">&nbsp;</td>
                </tr>
                <tr>
                    <table border="0" cellspacing="2" width="100%">
                        <tr><td colspan="4">&nbsp;</td></tr>
                        <tr>
                            <td width="100">Socio:</td>
                            <td align="left"><%=op.getClave()%></td>
                            <td align="left" colspan="2"><%=op.getNombre()%></td>
                        </tr>
                        <tr><td colspan="4">&nbsp;</td></tr>
                        <tr><td colspan="4">&nbsp;</td></tr>
                        <tr>
                            <td width="100"><b>Total Autorizado:</b></td>
                            <td align="left" width="70">&nbsp;</td>
                            <td align="right" width="70"><%=sis.neg.HerramientasFormato.formatoNumero(cantidad)%></td>
                            <td width="200">&nbsp;</td>
                        </tr>
                        <tr><td colspan="4">&nbsp;</td></tr>
                        <tr>
                            <td width="100"><b>Descuentos:</b></td>
                            <td align="left" width="70">&nbsp;</td>
                            <td align="left" width="70">&nbsp;</td>
                            <td width="200">&nbsp;</td>
                        </tr>
                        <tr>
                            <td width="100"><%=(String)parametros.get("192")%><%/*=infoPeriodo*/%></td>
                            <td align="right" width="70"><%=sis.neg.HerramientasFormato.formatoNumero(infoPayments)%></td>
                            <td align="right" width="70"><%=sis.neg.HerramientasFormato.formatoNumero(infoDescuento)%></td>
                            <td width="200">&nbsp;</td>
                        </tr>
                        <tr>
                            <td width="100"><%=(String)parametros.get("193")%></td>
                            <td align="left" width="70">&nbsp;</td>
                            <td align="right" width="70"><%=sis.neg.HerramientasFormato.formatoNumero(infoAguinaldo)%></td>
                            <td width="200">&nbsp;</td>
                        </tr>
                        <tr>
                            <td width="100"><%=(String)parametros.get("194")%></td>
                            <td align="left" width="70">&nbsp;</td>
                            <td align="right" width="70"><%=sis.neg.HerramientasFormato.formatoNumero(infoFondoAhorro)%></td>
                            <td width="200">&nbsp;</td>
                        </tr>
                        <tr><td colspan="4">&nbsp;</td></tr>
                        <tr>
                            <td width="100"><b>Total a pagar</b></td>
                            <td align="left" width="70">&nbsp;</td>
                            <td align="right" width="70"><%=sis.neg.HerramientasFormato.formatoNumero(infoDescuento+infoAguinaldo+infoFondoAhorro)%></td>
                            <td width="200">&nbsp;</td>
                        </tr>
                        <tr><td colspan="4">&nbsp;</td></tr>
                        <tr><td colspan="4">&nbsp;</td></tr>
                        <tr><td colspan="4" align="justify"><%=(String)parametros.get("195")%></td></tr>
                        <tr><td colspan="4">&nbsp;</td></tr>
                        <tr><td colspan="4">&nbsp;</td></tr>
                        <tr><td colspan="4">
                        <%
                        out.print("<table width='100%'>");
                        out.print("<tr>");
                        out.print("<td align='center'>");
                        out.print("<br><strong>Acepto de conformidad</strong><br>");
                        out.print("<br><br><br>");
                        out.print("<u>_________________________________________</u>");
                        out.print("<br><strong>"+op.getNombre()+"</strong><br>");
                        out.print("<strong>Socio</strong>");
                        out.print("</td>");
                        out.print("<td align='center'>");
                        out.print("<br><strong>Enterado</strong><br>");
                        out.print("<br><br><br>");
                        out.print("<u>_________________________________________</u>");
                        out.print("<br><strong>"+(String)parametros.get("196")+"</strong><br>");
                        out.print("<strong>&nbsp;</strong>");
                        out.print("</td>");
                        out.print("<tr>");
                        out.print("</table>");
                        %>
                        </td></tr>
                    </table>
                </tr>
                <tr><td colspan="4">&nbsp;</td></tr>
            </table>
<pd4ml:page.break/>
            <%
    long fecha                      = new java.util.Date().getTime();
    double monto                    = vPinfoDescuento;
    double comision                 = Double.parseDouble((String)parametros.get("9"));

    DatValCalculadoraUniversal datValCalculadoraUniversal = epr.obtenerValoresCalculadoraUniversal(op.getIdParticipante());

     if(datValCalculadoraUniversal.getPeriodicidad().equals("Mensual")){
            periodicidadCrono = 6;
        }else{
            periodicidadCrono = 12;
        }

    double tasaParaAplicar = 0;
    double tasaCronograma = 0;
    int diasPorAnio = Integer.parseInt((String)parametros.get("181"));
    tasaParaAplicar = Double.parseDouble((String)parametros.get("8"));

    double tot1 = 0, tot2 = 0, tot3 = 0, tot4 = 0;
    //System.out.println("objParticipante.getIdParticipante(): " + op.getIdParticipante());
    //Primero se toma por default la periodicidad de la aportacion
    String periodicidad = (String)parametros.get("5");
    tasaParaAplicar = Double.parseDouble((String)parametros.get("8"));
    //Se verifica si el participante tiene periodicidad definida
    if(datValCalculadoraUniversal != null){
        if(!datValCalculadoraUniversal.getPeriodicidad().equals("")){
            periodicidad = datValCalculadoraUniversal.getPeriodicidad();
        }
        //System.out.println("datValCalculadoraUniversal.getPeriodicidad(): " + datValCalculadoraUniversal.getPeriodicidad());
        if(datValCalculadoraUniversal.getPeriodicidad().equals("Mensual")){
            tasaParaAplicar = Double.parseDouble((String)parametros.get("8"));
        }else{
            tasaParaAplicar = (Double.parseDouble((String)parametros.get("8"))/2);
        }
    }
    tasaCronograma = Double.parseDouble((String)parametros.get("8"));

    //System.out.println("tasaParaAplicar: " + tasaParaAplicar);

    double tasaDiaria = eInteres.obtenerTasaDiaria(periodicidad,tasaParaAplicar,Double.parseDouble((String)parametros.get("181")));
    int numeroDias = eInteres.numeroDias(periodicidad,diasPorAnio);
    double tasaAnual = tasaDiaria*diasPorAnio*100;

    //System.out.println("tasaDiaria1: " + tasaDiaria);
    //System.out.println("numeroDias1: " + numeroDias);
    //Datos del cronograma
    //Hashtable infoPagos = (Hashtable)new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(-montoQuincenaTemp, totalPeriodos, tasaDiaria, diasPorAnio,numeroDias);
    Hashtable cronograma = new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(monto,periodicidadCrono,tasaDiaria,diasPorAnio,numeroDias,0);
    Vector periodosCrono = (Vector)cronograma.get("periodosCrono");
    Double totalIntereses = (Double)cronograma.get("totalIntereses");
    double pagoFijo = ((Double)cronograma.get("pagoFijo")).doubleValue();

%>

<BR>
<table width="100%" height="1">
<tr>
        <td width="100%" height="1" colspan="3" align="center">
            <font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b>Pagos de Nómina</b></font>

	</td>
    </tr>
<font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">
<table width="100%">
    <tr>
        <td width="70%" valign="top">
        <table border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber2">
          <tr>
          <td width="100%">
        <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Fecha:</td>
            <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(fecha))%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Tasa mensual:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaCronograma)%>%</td>
          </tr>
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Id. Participante:</td>
            <td width="25%" CLASS="lista"><%=op.getClave()%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Capital:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">&nbsp;</td>
            <td width="25%" CLASS="lista">&nbsp;</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Intereses:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(totalIntereses.doubleValue())%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Días del Préstamo:</td>
            <td width="25%" CLASS="lista">180</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Comisión:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(comision)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Monto Solicitado:</td>
                <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(monto)%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Adeudo Total:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto+totalIntereses.doubleValue())%></td>
          </tr>
        </table>
          </td>
          </tr>
        </table>

        </td>
    </tr>
</table>

<BR>
<CENTER>
<TABLE width="100%" BGCOLOR="#0089CF">
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Periodo</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Fecha</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Días</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Capital</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Pago a Capital</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Pago a Intereses</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Pago Fijo</TD>
		</TR>
                <%
                Date fechaBase = new java.util.Date(fecha);

                for(int i=0; i<periodosCrono.size(); i++){
                    ObjCronograma objCronograma = (ObjCronograma)periodosCrono.get(i);
                    tot2 += objCronograma.getPagoACapital();
                    tot3 += objCronograma.getInteresesDelPeriodo();
                    tot4 += objCronograma.getSaldoInsoluto();

                    Date fechaSiguiente = sis.neg.HerramientasFecha.adicionaDiasAFecha(fechaBase, numeroDias);
                    fechaBase = fechaSiguiente;
                %>
    		<TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=(i+1)%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(fechaBase) %></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=numeroDias%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoCapital())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoACapital())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getInteresesDelPeriodo())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(pagoFijo)%></TD>
		</TR>
                <%}%>
                <TR>
                    <TD></TD>
                    <TD></TD>
                    <TD></TD>
                    <TD></TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(tot2)%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(tot3)%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto+totalIntereses.doubleValue())%></TD>
		</TR>
            </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
</font>



            <%
    monto                    = vPinfoAguinaldo;
        diasFinales = sis.neg.HerramientasFecha.calculaDiferenciaDeFechas(new java.util.Date(), new java.util.Date(Long.parseLong((String)parametros.get("2"))));

if(monto>0){
    tasaParaAplicar = 0;
    tasaParaAplicar = Double.parseDouble((String)parametros.get("8"));

    tot1 = 0;
    tot2 = 0;
    tot3 = 0;
    tot4 = 0;
    //System.out.println("objParticipante.getIdParticipante(): " + op.getIdParticipante());
    //Primero se toma por default la periodicidad de la aportacion
    periodicidad = (String)parametros.get("5");
    tasaParaAplicar = Double.parseDouble((String)parametros.get("8"));
    //Se verifica si el participante tiene periodicidad definida
    if(datValCalculadoraUniversal != null){
        if(!datValCalculadoraUniversal.getPeriodicidad().equals("")){
            periodicidad = datValCalculadoraUniversal.getPeriodicidad();
        }
        //System.out.println("datValCalculadoraUniversal.getPeriodicidad(): " + datValCalculadoraUniversal.getPeriodicidad());
        if(datValCalculadoraUniversal.getPeriodicidad().equals("Mensual")){
            tasaParaAplicar = Double.parseDouble((String)parametros.get("8"));
        }else{
            tasaParaAplicar = (Double.parseDouble((String)parametros.get("8"))/2);
        }
    }

    tasaDiaria = eInteres.obtenerTasaDiaria(periodicidad,tasaParaAplicar,Double.parseDouble((String)parametros.get("181")));
    numeroDias = eInteres.numeroDias(periodicidad,diasPorAnio);
    tasaAnual = tasaDiaria*diasPorAnio*100;
    //    System.out.println("numeroDiasAguinaldo: " + numeroDias);

    //System.out.println("VerDias: " + numeroDias*numeroDePagos);
    //System.out.println("numeroDias1: " + numeroDias);
    //Datos del cronograma
    //Hashtable infoPagos = (Hashtable)new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(-montoQuincenaTemp, totalPeriodos, tasaDiaria, diasPorAnio,numeroDias);
    cronograma = new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(monto,1,tasaDiaria,diasPorAnio,diasFinales,0);
    periodosCrono = (Vector)cronograma.get("periodosCrono");
    totalIntereses = (Double)cronograma.get("totalIntereses");

            %>

<BR>
<table width="100%" height="1">
<tr>
        <td width="100%" height="1" colspan="3" align="center">
            <font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b><%=(String)parametros.get("193")%></b></font>

	</td>
    </tr>
<font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">
<table width="100%">
    <tr>
        <td width="70%" valign="top">
        <table border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber2">
          <tr>
          <td width="100%">
        <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Fecha:</td>
            <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(fecha))%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Tasa mensual:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaCronograma)%>%</td>
          </tr>
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Id. Participante:</td>
            <td width="25%" CLASS="lista"><%=op.getClave()%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Capital:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">&nbsp;</td>
            <td width="25%" CLASS="lista">&nbsp;</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Intereses:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(totalIntereses.doubleValue())%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Días del Préstamo:</td>
            <td width="25%" CLASS="lista"><%=diasFinales%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Comisión:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(comision)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Monto Solicitado:</td>
                <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(monto)%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Adeudo Total:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto+totalIntereses.doubleValue())%></td>
          </tr>
        </table>
          </td>
          </tr>
        </table>

        </td>
    </tr>
</table>

<BR>
<CENTER>
<TABLE width="100%" BGCOLOR="#0089CF">
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Periodo</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Fecha</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Días</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Capital</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Pago a Capital</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Pago a Intereses</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Adeudo</TD>
		</TR>
                <%
                fechaBase = new java.util.Date(fecha);

                for(int i=0; i<periodosCrono.size(); i++){
                    ObjCronograma objCronograma = (ObjCronograma)periodosCrono.get(i);
                    tot2 += objCronograma.getPagoACapital();
                    tot3 += objCronograma.getInteresesDelPeriodo();
                    tot4 += objCronograma.getSaldoInsoluto();

                    Date fechaSiguiente = sis.neg.HerramientasFecha.adicionaDiasAFecha(fechaBase, numeroDias);
                    fechaBase = fechaSiguiente;
                %>
    		<TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=(i+1)%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(sis.neg.HerramientasFecha.adicionaDiasAFecha(new java.util.Date(), diasFinales))%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=diasFinales%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoCapital())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoACapital())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getInteresesDelPeriodo())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto+totalIntereses.doubleValue())%></TD>
		</TR>
                <%}%>
                <TR>
                    <TD></TD>
                    <TD></TD>
                    <TD></TD>
                    <TD></TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(tot2)%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(tot3)%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto+totalIntereses.doubleValue())%></TD>
		</TR>
            </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
</font>




            <%}
    monto                    = vPinfoFondoAhorro;

    if(monto>0){

    tasaParaAplicar = 0;
    tasaParaAplicar = Double.parseDouble((String)parametros.get("8"));

    tot1 = 0;
    tot2 = 0;
    tot3 = 0;
    tot4 = 0;
    //System.out.println("objParticipante.getIdParticipante(): " + op.getIdParticipante());
    //Primero se toma por default la periodicidad de la aportacion
    periodicidad = (String)parametros.get("5");
    tasaParaAplicar = Double.parseDouble((String)parametros.get("8"));
    //Se verifica si el participante tiene periodicidad definida
    if(datValCalculadoraUniversal != null){
        if(!datValCalculadoraUniversal.getPeriodicidad().equals("")){
            periodicidad = datValCalculadoraUniversal.getPeriodicidad();
        }
        //System.out.println("datValCalculadoraUniversal.getPeriodicidad(): " + datValCalculadoraUniversal.getPeriodicidad());
        if(datValCalculadoraUniversal.getPeriodicidad().equals("Mensual")){
            tasaParaAplicar = Double.parseDouble((String)parametros.get("8"));
        }else{
            tasaParaAplicar = (Double.parseDouble((String)parametros.get("8"))/2);
        }
    }

    //System.out.println("tasaParaAplicar: " + tasaParaAplicar);

    tasaDiaria = eInteres.obtenerTasaDiaria(periodicidad,tasaParaAplicar,Double.parseDouble((String)parametros.get("181")));
    numeroDias = eInteres.numeroDias(periodicidad,diasPorAnio);
    tasaAnual = tasaDiaria*diasPorAnio*100;

    //System.out.println("tasaDiaria1: " + tasaDiaria);
    //System.out.println("numeroDias1: " + numeroDias);
    //Datos del cronograma
    //Hashtable infoPagos = (Hashtable)new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(-montoQuincenaTemp, totalPeriodos, tasaDiaria, diasPorAnio,numeroDias);
    cronograma = new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(monto,1,tasaDiaria,diasPorAnio,diasFinales,0);
    periodosCrono = (Vector)cronograma.get("periodosCrono");
    totalIntereses = (Double)cronograma.get("totalIntereses");

            %>

<BR>
<table width="100%" height="1">
<tr>
        <td width="100%" height="1" colspan="3" align="center">
            <font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b><%=(String)parametros.get("194")%></b></font>

	</td>
    </tr>
<font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">
<table width="100%">
    <tr>
        <td width="70%" valign="top">
        <table border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber2">
          <tr>
          <td width="100%">
        <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Fecha:</td>
            <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(fecha))%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Tasa mensual:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaCronograma)%>%</td>
          </tr>
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Id. Participante:</td>
            <td width="25%" CLASS="lista"><%=op.getClave()%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Capital:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">&nbsp;</td>
            <td width="25%" CLASS="lista">&nbsp;</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Intereses:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(totalIntereses.doubleValue())%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Días del Préstamo:</td>
            <td width="25%" CLASS="lista"><%=diasFinales%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Comisión:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(comision)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Monto Solicitado:</td>
                <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(monto)%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="SubseccionRep" BGCOLOR="#0089CF">Adeudo Total:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto+totalIntereses.doubleValue())%></td>
          </tr>
        </table>
          </td>
          </tr>
        </table>

        </td>
    </tr>
</table>

<BR>
<CENTER>
<TABLE width="100%" BGCOLOR="#0089CF">
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Periodo</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Fecha</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Días</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Capital</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Pago a Capital</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Pago a Intereses</TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="center">Adeudo</TD>
		</TR>
                <%
                fechaBase = new java.util.Date(fecha);

                for(int i=0; i<periodosCrono.size(); i++){
                    ObjCronograma objCronograma = (ObjCronograma)periodosCrono.get(i);
                    tot2 += objCronograma.getPagoACapital();
                    tot3 += objCronograma.getInteresesDelPeriodo();
                    tot4 += objCronograma.getSaldoInsoluto();

                    Date fechaSiguiente = sis.neg.HerramientasFecha.adicionaDiasAFecha(fechaBase, numeroDias);
                    fechaBase = fechaSiguiente;
                %>
    		<TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=(i+1)%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(sis.neg.HerramientasFecha.adicionaDiasAFecha(new java.util.Date(), diasFinales))%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=diasFinales%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoCapital())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoACapital())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getInteresesDelPeriodo())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto+totalIntereses.doubleValue())%></TD>
		</TR>
                <%}%>
                <TR>
                    <TD></TD>
                    <TD></TD>
                    <TD></TD>
                    <TD></TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(tot2)%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(tot3)%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="SubseccionRep" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto+totalIntereses.doubleValue())%></TD>
		</TR>
            </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
</font>
<%}%>

        </div>
    </body>
</html>

