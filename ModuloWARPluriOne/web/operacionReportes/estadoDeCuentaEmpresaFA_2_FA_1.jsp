<%@page language="java" import="sis.obj.*,sis.neg.*,sis.ejb.*, java.util.*,java.text.*"%>
<%
    ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
    ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
    Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    String valoresReporte		= (String)parametros.get("11");

    int colSpanApo = Integer.parseInt((String)request.getParameter("colSpanApo"));
    int colSpanInt = Integer.parseInt((String)request.getParameter("colSpanInt"));
    boolean isSolectron = (Boolean.valueOf((String)request.getParameter("isSolectron"))).booleanValue();
    int colSpanTotalRecibido = Integer.parseInt((String)request.getParameter("colSpanTotalRecibido"));
    int colSpanPre = Integer.parseInt((String)request.getParameter("colSpanPre"));
    int colSpanComisiones = Integer.parseInt((String)request.getParameter("colSpanComisiones"));
    int colSpanPrimas = Integer.parseInt((String)request.getParameter("colSpanPrimas"));
    int colSpanRet = Integer.parseInt((String)request.getParameter("colSpanRet"));
    int colSpanMovs = Integer.parseInt((String)request.getParameter("colSpanMovs"));
    int valorColspan = Integer.parseInt((String)request.getParameter("valorColspan"));
    long fechaSeleccionada = Long.parseLong((String)request.getParameter("fechaSeleccionada"));
    long fechaFinFondo = Long.parseLong((String)request.getParameter("fechaFinFondo"));
    String origenFecha = (String)request.getParameter("origenFecha");

    String op = (String)request.getParameter("op");

    String cadFechaInicio = (String)request.getParameter("cadFechaInicio");
    String cadFechaFin = (String)request.getParameter("cadFechaFin");

    String ap1 = (String)request.getParameter("ap1");
    String ap2 = (String)request.getParameter("ap2");
    String ap3 = (String)request.getParameter("ap3");
    String ap4 = (String)request.getParameter("ap4");

    String paramClasificacion = (String)parametros.get("93");
    String clasificacionActual;
    String clasificacionPrevia;
    String clasificacionPrevia2;
    String clasificacionPrevia3;

    String clasificacionPreviaS3;
    String clasificacionPreviaS4;
    String clasificacionPreviaS5;
    String clasificacionPreviaS6;

    String cadenaClasificacion="";
    int contadorSubtotales = 0;

    sis.ejb.EjbCuentasRemote ecr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

    double fondoDeContingenciaPositivo  = ecr.obtenerMontoCuentaEmpresaPorPeriodo(objGrupo.getIdGrupo(),4,sis.neg.NegConstantes.DefinicionMovimientos.Positivo.getValor(),0,fechaSeleccionada);
    double fondoDeContingenciaNegativo  = Math.abs(ecr.obtenerMontoCuentaEmpresaPorPeriodo(objGrupo.getIdGrupo(),4,sis.neg.NegConstantes.DefinicionMovimientos.Negativo.getValor(),0,fechaSeleccionada));
    double fondoDeContingencia          = fondoDeContingenciaPositivo - fondoDeContingenciaNegativo;
    double comisionesDispersion         = 0;
    double premioAlAhorro               = ecr.consultarCuentaEmpresa(objGrupo.getIdGrupo(),5);

    double interesSolectron=0;

    String color="";
    String borderColor = "";
    int j=0;

    String tipoArchivoAportacion = (String)parametros.get("59");
    String mostrarComentario = (String)parametros.get("139");
    String comentario=(String)parametros.get("140");

    Vector cuentasActivas = null;
    Vector cuentasActivasDiaDespues = null;
    Vector cuentasInactivas = null;
    ObjSaldosMovimientosFA totalesActivos = null;
    ObjSaldosMovimientosFA totalesActivosDiaDespues = null;
    ObjSaldosMovimientosFA totalesInactivos = null;

    Hashtable totalesParticipante = null;
    Hashtable totalesParticipanteDiaDespues = null;

    EjbReporteFiniquitoRemote erfr = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito();
    EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
    //sis.ejb.EjbCuentasRemote rcr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
    /////////Vector tipoDeMovimientos = (Vector)ejbMovimientos.obtieneTipoDeMovimientos(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));

    totalesParticipante		= erfr.obtenSaldosParticipanteAFecha(sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada),objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),objUsuario.getTipo(),parametros,cadFechaInicio,cadFechaFin,"%");
    //System.out.println("....................fechaSeleccionada: " + fechaSeleccionada);
    //System.out.println("....................cadFechaInicio: " + cadFechaInicio);
    //System.out.println("....................cadFechaFin: " + cadFechaFin);

    cuentasActivas		= (Vector)totalesParticipante.get("cuentasActivas");
    cuentasInactivas		= (Vector)totalesParticipante.get("cuentasInactivas");
    totalesActivos		= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesActivos");
    totalesInactivos		= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesInactivos");

    /*Adecuacion Infonavit*/
    if(op.equals("real")){
        /////System.out.println("SSSSSSSSSSSSSSSs");
        long fechaMasDesfase = (sis.neg.HerramientasFecha.adicionaDiasAFecha(new Date(fechaSeleccionada),1)).getTime();
        String cadFechaInicio1 = "" + sis.neg.HerramientasFecha.obtenInicioDia(fechaMasDesfase) + ",";
        String cadFechaInicio2 = "" + sis.neg.HerramientasFecha.obtenFinDia(fechaMasDesfase) + ",";
        //System.out.println("DDcadFechaInicio1a: "+sis.neg.HerramientasFecha.convierteLongACadenaCorta(sis.neg.HerramientasFecha.obtenInicioDia(fechaMasDesfase)));
        //System.out.println("DDcadFechaInicio2a: "+sis.neg.HerramientasFecha.convierteLongACadenaCorta(sis.neg.HerramientasFecha.obtenFinDia(fechaMasDesfase)));
        //System.out.println("DDfechaMasDesfase: "+sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaMasDesfase));
        totalesParticipanteDiaDespues   = erfr.obtenSaldosParticipanteInfo(sis.neg.HerramientasFecha.obtenFinDia(fechaMasDesfase),sis.neg.HerramientasFecha.obtenInicioDia(fechaMasDesfase),objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),objUsuario.getTipo(),parametros,cadFechaInicio1,cadFechaInicio2);
        cuentasActivasDiaDespues = (Vector)totalesParticipanteDiaDespues.get("cuentasActivas");
        totalesActivosDiaDespues = (ObjSaldosMovimientosFA)totalesParticipanteDiaDespues.get("totalesActivos");

        /////System.out.println("Valor: "+totalesActivosDiaDespues.intPrestamo);

        totalesActivos.intPrestamo += totalesActivosDiaDespues.intPrestamo;
        totalesActivos.saldoEgresos += totalesActivosDiaDespues.intPrestamo;
           
        totalesActivos.intApoEmpresa += totalesActivosDiaDespues.intApoEmpresa;
        totalesActivos.intApoEmpleado += totalesActivosDiaDespues.intApoEmpleado;
        totalesActivos.intApoVoluntaria += totalesActivosDiaDespues.intApoVoluntaria;
        totalesActivos.intAportacionExtraordinaria += totalesActivosDiaDespues.intAportacionExtraordinaria;
        totalesActivos.intRecibidosPorPrestamo += totalesActivosDiaDespues.intRecibidosPorPrestamo;

        ///System.out.println("totalesActivosDiaDespues.intPrestamo: " + totalesActivosDiaDespues.intPrestamo);
        ///System.out.println("totalesActivosDiaDespues.intApoEmpresa " + totalesActivosDiaDespues.intApoEmpresa);
        ///System.out.println("totalesActivosDiaDespues.intApoEmpleado " + totalesActivosDiaDespues.intApoEmpleado);
        ///System.out.println("totalesActivosDiaDespues.intApoVoluntaria " + totalesActivosDiaDespues.intApoVoluntaria);
        ///System.out.println("totalesActivosDiaDespues.intAportacionExtraordinaria " + totalesActivosDiaDespues.intAportacionExtraordinaria);
        ///System.out.println("totalesActivosDiaDespues.intRecibidosPorPrestamo " + totalesActivosDiaDespues.intRecibidosPorPrestamo);
    }

    int expande = 0;
    if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
        expande = 3;
    }else{
	expande = 2;
    }

    int colspanLiq = 2;
    if(((String)parametros.get("59")).equals("3") | ((String)parametros.get("59")).equals("4")){
        colspanLiq = 3;
    }
%>
<p align="center" class="imprimir_movimientos_negrita">RESUMEN POR EMPLEADO</p>
<table  class="tabla_borde" width="100%" cellspacing="0">
    <tr>
    <%if(((String)parametros.get("143")).equals("Si")){
        expande++;
        colspanLiq++;
    %>
        <td rowspan="2"   bgcolor="#1369A2" align="center" class="imprimir_titulos">#</td>
    <%}%>
	<td rowspan="2"   bgcolor="#1369A2" align="center" class="imprimir_titulos">N&uacute;mero de Empleado </td>
	<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Nombre del Participante</td>
	<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
	<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Estatus</td>
	<%}%>
        <%if(colSpanApo>0){%>
	<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">APORTACIONES</td>
        <%}%>
        <%if(colSpanInt>0){ if(valoresReporte.charAt(31)=='1'){colSpanInt--;}%>
	<% if (isSolectron){ %>
			<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">INTERESES</td>
			<%}else{%>
			<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">INTERESES DEVENGADOS</td>
		<%}%>
		<%}if(colSpanTotalRecibido>0){%>
		<td colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">TOTAL RECIBIDO</td>
		<%}%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO FINAL INGRESOS</td>
		<%if(colSpanPre>0){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">PRESTAMOS</td>
                    <%} else {%>
                        <td colspan="<%=colSpanPre-1%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">PRESTAMOS</td>
                    <%}%>
		<%}if(colSpanComisiones>0){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td colspan="<%=colSpanComisiones%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">COMISIONES</td>
                    <%} else {%>
                        <td colspan="<%=colSpanComisiones+1%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">COMISIONES</td>
                    <%}%>
		<%}if(colSpanPrimas>0){%>
		<td colspan="<%=colSpanPrimas%>" bgcolor="#1369A2" rowspan="2" align="center" class="imprimir_titulos">PRIMA SEGURO DE VIDA</td>
		<%}if(colSpanRet>0){%>
		<td colspan="<%=colSpanRet%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">RETIROS</td>
		<%}if(colSpanMovs>0){%>
		<td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">MOVIMIENTOS EN TRANSITO</td>
		<%}	if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(43)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO FINAL EGRESOS</td>
                
	<%}%>
        <%if(valoresReporte.charAt(40)=='1'){%>
		<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO</td>
                <%}%>
        <%if(((String)parametros.get("155")).equals("1") & ((String)parametros.get("178")).equals("Si")){%>
                <td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">PORCENTAJE DE INVERSION</td>
                <%}%>
	</tr>
	<tr>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap1%></td>
		<%} if(valoresReporte.charAt(2)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap2%></td>
		<%} if(valoresReporte.charAt(4)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap3%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(23)=='1')|((tipoArchivoAportacion).equals("6")&&valoresReporte.charAt(23)=='1')){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap4%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%}%>
		 <% if (isSolectron){ %>
		 <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap1%></td>
		<%} if(valoresReporte.charAt(3)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap2%></td>
		<%} if(valoresReporte.charAt(5)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap3%></td>
		<%}if(((tipoArchivoAportacion).equals("3") && valoresReporte.charAt(24)=='1')|((tipoArchivoAportacion).equals("6") && valoresReporte.charAt(24)=='1')){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap4%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses recibidos por Prestamos</td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Excedido</td>
		<%} if(valoresReporte.charAt(20)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Interés de Pago Excedido</td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses recibidos por Liquidaciones</td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Premio al Ahorro</td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%} if(valoresReporte.charAt(8)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Prestamos</td>
		<%} if(valoresReporte.charAt(9)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Interés sobre Prestamos</td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Comisión de Préstamo</td>
                    <%}%>
		<%} if(valoresReporte.charAt(11)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Capital</td>
		<%} if(valoresReporte.charAt(12)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Intereses</td>
		<%} if(valoresReporte.charAt(13)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total Pagos</td>
		<%} if(valoresReporte.charAt(25)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%} if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Depósito <%=ap4%></td>
		<%valorColspan++; }if(valoresReporte.charAt(37)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("206")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(54)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("207")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(55)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("208")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(56)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("209")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(57)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=(String)parametros.get("210")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(39)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Retiro</td>
                <%valorColspan++; }if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Préstamo</td>
                    <%}%>
		<%valorColspan++; } if(valoresReporte.charAt(35)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%valorColspan++; } if(valoresReporte.charAt(14)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap1%></td>
		<%} if(valoresReporte.charAt(15)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap2%></td>
		<%} if(valoresReporte.charAt(22)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap3%></td>
		<%} if(valoresReporte.charAt(43)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Pago Excedido</td>
		<%} if((valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(32)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap4%></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap1%></td>
		<%} if(valoresReporte.charAt(48)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap2%></td>
		<%} if(valoresReporte.charAt(49)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses <%=ap3%></td>
		<%} if(valoresReporte.charAt(50)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses Pago Excedido</td>
		<%} if(valoresReporte.charAt(51)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses Rec. por Pr&eacute;stamos</td>
		<%} if(valoresReporte.charAt(52)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses Rec. por Liquidaci&oacute;n</td>
		<%} if(valoresReporte.charAt(53)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Premio al Ahorro</td>
		<%}
                
                if(valoresReporte.charAt(16)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Total</td>
		<%}	if(valoresReporte.charAt(17)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Capital</td>
		<%} if(valoresReporte.charAt(18)=='1'){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Intereses</td>
		<%}%>
	</tr>
<%
    String estatus = "";
    //Inicializacion de la clasificacion previa
    clasificacionPrevia = " ";
    clasificacionPrevia2 = " ";
    clasificacionPrevia3 = " ";

    clasificacionPreviaS3 = " ";
    clasificacionPreviaS4 = " ";
    clasificacionPreviaS5 = " ";
    clasificacionPreviaS6 = " ";

    ObjSaldosMovimientosFA totalesSubActivos = new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA totalesSubInactivos = new ObjSaldosMovimientosFA();

    ObjSaldosMovimientosFA totalesSeg3 = new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA totalesSeg4 = new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA totalesSeg5 = new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA totalesSeg6 = new ObjSaldosMovimientosFA();

    ObjSaldosMovimientosFA etiquetasTemp =  new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA osmfaTempRegion = new ObjSaldosMovimientosFA();

    ObjSaldosMovimientosFA totalesRegion = new ObjSaldosMovimientosFA();
    boolean acumulaRegion = true;

    boolean segmento3 = true;
    boolean segmento4 = true;
    boolean segmento5 = true;
    boolean segmento6 = true;
    
    int contadorParticipantes = 0;

    String regionAnterior = "";

        //Numero de segmentos
            String segmentosS = "";
            int numeroSegmentosS = 0;

            if(!parametros.get("93").equals("No")){
            segmentosS = (String)parametros.get("93");
            for(int g=0; g<segmentosS.length(); g++){
                if(segmentosS.charAt(g) == '1'){
                    numeroSegmentosS++;
                }
            }
            }

    for(int i=0;i<cuentasActivas.size();i++){
        ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)cuentasActivas.elementAt(i);

        /*Adecuacion Infonavit*/
        if(op.equals("real") ){
            ObjSaldosMovimientosFA osmfaDiaDespues =  (ObjSaldosMovimientosFA)cuentasActivasDiaDespues.elementAt(i);
            osmfa.intApoEmpresa += osmfaDiaDespues.intApoEmpresa;
            osmfa.intApoEmpleado += osmfaDiaDespues.intApoEmpleado;
            osmfa.intApoVoluntaria += osmfaDiaDespues.intApoVoluntaria;
            osmfa.intAportacionExtraordinaria += osmfaDiaDespues.intAportacionExtraordinaria;
            osmfa.intRecibidosPorPrestamo += osmfaDiaDespues.intRecibidosPorPrestamo;
            osmfa.saldoEgresos += osmfaDiaDespues.intPrestamo;
            osmfa.intPrestamo += osmfaDiaDespues.intPrestamo;
        }

        if(i%2==0){
            color="bgcolor=\"#C9E0ED\"";
            borderColor = "#C9E0ED";
	}else{
            color="bgcolor=\"#dddddd\"";
            borderColor = "#dddddd";
	}
%>
<%
    if(!"No".equals(paramClasificacion)){
        clasificacionActual = " ";
        
        if(((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
            Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
            cadenaClasificacion = (String)rFinal.get("msgSegmento");
        }

        //if((osmfa.nombre).equals("Nombre Participante3")){
        //    String verificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
        //    System.out.println("verificacion: " + verificacion);
        //}

	clasificacionActual += cadenaClasificacion;

	if(!clasificacionActual.equals(clasificacionPrevia3)){
            osmfa = new sis.neg.NegClasificacion().completaClasificacionParticipante(osmfa);
            clasificacionPrevia3 = clasificacionActual;
            contadorSubtotales++;
        }
    }
%>
<%if(contadorSubtotales>1 & ((String)parametros.get("141")).equals("Si")){

    if(!"No".equals(paramClasificacion)){
        clasificacionActual = " ";

	if(((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
            Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
            cadenaClasificacion = (String)rFinal.get("msgSegmento");
        }

        clasificacionActual += cadenaClasificacion;
	if(!clasificacionActual.equals(clasificacionPrevia2)){
            clasificacionPrevia2 = clasificacionActual;
%>
<%if(!(totalesSubActivos.sucursal.equals("0"))){%>
<%@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_1a.jsp" %>
<%}%>
<%if(!regionAnterior.equals(osmfa.region)){%>
<%@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_1b.jsp" %>
<%}%>
<%}}}%>
<%
    if(!"No".equals(paramClasificacion)){
        clasificacionActual = " ";

	if(((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
            Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
            cadenaClasificacion = (String)rFinal.get("msgSegmento");
            etiquetasTemp = (ObjSaldosMovimientosFA)rFinal.get("osmfaFinal");
        }

        clasificacionActual += cadenaClasificacion;
	if(!clasificacionActual.equals(clasificacionPrevia)){
            clasificacionPrevia = clasificacionActual;
            totalesSubActivos = new ObjSaldosMovimientosFA();
            contadorParticipantes = 0;

            if(!regionAnterior.equals(osmfa.region)){
                totalesRegion = new ObjSaldosMovimientosFA();
            }

            regionAnterior = osmfa.region;
            if(((String)parametros.get("185")).equals("No")){
                totalesSubActivos.sucursal = osmfa.sucursal;
                totalesRegion.region =   osmfa.region;
            }else{
                totalesSubActivos.sucursal = etiquetasTemp.sucursal;
                totalesRegion.region =   etiquetasTemp.region;
            }
            
%>
        <tr>
            <td colspan="30" style="padding-left: 15px">
                <%=clasificacionActual%>
            </td>
	</tr>
<%}}%>
<%
//En esta seccion del reporte se muestran los participantes
%>
<%@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_PA.jsp" %>
	<%}%>
	<%
	if(!"No".equals(paramClasificacion) & ((String)parametros.get("141")).equals("Si")){
		%>
<%if(!(totalesSubActivos.sucursal.equals("0"))){
    %>
<%@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_1a.jsp" %>
<%}
%>
<%@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_1b.jsp" %>
<%}%>
<%
//En esta seccion del reporte se muestran los TOTALES
%>
<%@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_TPA.jsp" %>
</table>
<%@ include file="../operacionReportes/estadoDeCuentaEmpresaFA_2_FA_2.jsp" %>