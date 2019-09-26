<%@page language="java" import="sis.obj.*,sis.neg.*,sis.ejb.*, java.util.*,java.text.*"%>
<%
            int colSpanApo = Integer.parseInt((String)request.getParameter("colSpanApo"));
            int colSpanInt = Integer.parseInt((String)request.getParameter("colSpanInt"));
            boolean isSolectron = (Boolean.valueOf((String)request.getParameter("isSolectron"))).booleanValue();
            int colSpanTotalRecibido = Integer.parseInt((String)request.getParameter("colSpanTotalRecibido"));
            int colSpanPre = Integer.parseInt((String)request.getParameter("colSpanPre"));
            int colSpanComisiones = Integer.parseInt((String)request.getParameter("colSpanComisiones"));
            int colSpanPrimas = Integer.parseInt((String)request.getParameter("colSpanPrimas"));
            int colSpanRet = Integer.parseInt((String)request.getParameter("colSpanRet"));
            int idGrupo = Integer.parseInt((String)request.getParameter("idGrupo"));
            int colSpanMovs = Integer.parseInt((String)request.getParameter("colSpanMovs"));
            int valorColspan = Integer.parseInt((String)request.getParameter("valorColspan"));
            long fechaSeleccionada = Long.parseLong((String)request.getParameter("fechaSeleccionada"));
            long fechaFinFondo = Long.parseLong((String)request.getParameter("fechaFinFondo"));
            String plan = (String)request.getParameter("plan");
            String validacion = (String)request.getParameter("validacion");
            String op = (String)request.getParameter("op");

            ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
            ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
            if(request.getParameter("idGrupo")!=null){
                    objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
            }

            Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
            String valoresReporte		= (String)parametros.get("11");


            String cadFechaInicio = (String)request.getParameter("cadFechaInicio");
    String cadFechaFin = (String)request.getParameter("cadFechaFin");

            String ap1 = (String)request.getParameter("ap1");
            String ap2 = (String)request.getParameter("ap2");
            String ap3 = (String)request.getParameter("ap3");
            String ap4 = (String)request.getParameter("ap4");

    String paramClasificacion = (String)parametros.get("93");
     String clasificacionActual;
     
     /////String clasificacionActualComprobacion;
     /////String clasificacionActualComprobacionPrevia;
     /////String clasificacionActualComprobacionPrevia2;
     /////String clasificacionActualComprobacionPrevia3;

        String clasificacionPrevia;
        String clasificacionPrevia2;
        String clasificacionPrevia3;
        String cadenaClasificacion;
        int contadorSubtotales = 0;

          sis.ejb.EjbCuentasRemote ecr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

        double fondoDeContingenciaPositivo = ecr.obtenerMontoCuentaEmpresaPorPeriodo(objGrupo.getIdGrupo(),4,sis.neg.NegConstantes.DefinicionMovimientos.Positivo.getValor(),0,fechaSeleccionada);
        double fondoDeContingenciaNegativo = Math.abs(ecr.obtenerMontoCuentaEmpresaPorPeriodo(objGrupo.getIdGrupo(),4,sis.neg.NegConstantes.DefinicionMovimientos.Negativo.getValor(),0,fechaSeleccionada));
        double fondoDeContingencia  = fondoDeContingenciaPositivo - fondoDeContingenciaNegativo;
        double comisionesDispersion    = 0;
        double premioAlAhorro       = ecr.consultarCuentaEmpresa(objGrupo.getIdGrupo(),5);
        double interesSolectron=0;

    String color="";
	String borderColor = "";
	int j=0;

    String tipoArchivoAportacion = (String)parametros.get("59");
    String mostrarComentario = (String)parametros.get("139");
        String comentario=(String)parametros.get("140");
        
        boolean esCajaFlex = tipoArchivoAportacion.equals("3");

        boolean sePublicanExt = false;
        if(objUsuario.getTipo()==3 || objUsuario.getTipo()==4){
             if(((String)parametros.get("164")).equals("No")){//Si no hay confidencialidad
                sePublicanExt=true;
             }
        }else{
            sePublicanExt=true;
        }
        
        
        //if((esCajaFlex && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(23)=='1')&&plan.equals("4"))) colSpanApo++;
        //if((esCajaFlex && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(24)=='1')&&plan.equals("4"))) colSpanInt++;

    	Vector cuentasActivas = null;
	Vector cuentasInactivas = null;
	ObjSaldosMovimientosFA totalesActivos = null;
	ObjSaldosMovimientosFA totalesInactivos = null;

        Hashtable totalesParticipante = null;
        EjbReporteFiniquitoRemote erfr = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito();
	EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

        Hashtable totalesParticipanteDiaDespues = null;
        Vector cuentasActivasDiaDespues = null;
        ObjSaldosMovimientosFA totalesActivosDiaDespues = null;

        Vector tipoDeMovimientos = (Vector)ejbMovimientos.obtieneTipoDeMovimientos(objGrupo.getIdGrupo(),plan);

        String segmentacionTemp = "%";

        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
            segmentacionTemp = (String)session.getAttribute("PatronClasificacion");
        }
        //System.out.println("segmentacionTemp: " + segmentacionTemp);

        totalesParticipante		= new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenSaldosParticipanteAFecha(sis.neg.HerramientasFecha.obtenFinDia(fechaSeleccionada),objGrupo.getIdGrupo(),plan,objUsuario.getTipo(),parametros,cadFechaInicio,cadFechaFin,segmentacionTemp);
	cuentasActivas			= (Vector)totalesParticipante.get("cuentasActivas");
	cuentasInactivas		= (Vector)totalesParticipante.get("cuentasInactivas");
	totalesActivos			= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesActivos");
	totalesInactivos		= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesInactivos");

        /*Adecuacion Infonavit*/
	if(op.equals("real")  ){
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



            /*
            totalesActivos.saldoTotalDelFondo += (totalesActivosDiaDespues.intApoEmpresa +
                    totalesActivosDiaDespues.intApoEmpleado +
                    totalesActivosDiaDespues.intApoVoluntaria +
                    totalesActivosDiaDespues.intAportacionExtraordinaria +
                    totalesActivosDiaDespues.intRecibidosPorPrestamo);
            */
        }

        double aportacionExtraordinaria = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoTipoMovimiento(objGrupo.getIdGrupo(),0,fechaSeleccionada,1026);
	double interesAaportacionExtraordinaria = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoTipoMovimiento(objGrupo.getIdGrupo(),0,fechaSeleccionada,1027);
        boolean acumulaRegion = true;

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
<br><br><p align="center" class="imprimir_movimientos_negrita">RESUMEN POR EMPLEADO</p>

<table  class="tabla_borde" width="100%" cellspacing="0"   >
	<tr>
    <%if(((String)parametros.get("143")).equals("Si")){
        expande++;
        colspanLiq++;
        %>
	<td rowspan="2"  bgcolor="#1369A2" align="center" class="imprimir_titulos">#</td>
    <%}%>
    <td rowspan="2"  bgcolor="#1369A2" align="center" class="imprimir_titulos">N&uacute;mero de Empleado </td>
	<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Nombre del Participante</td>
	<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
	<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Estatus</td>
	<%}%>
    <%if(colSpanApo>0){
    //System.out.println("colSpanApDDDo: " + colSpanApo);
    %>
		<td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">APORTACIONES</td>
    <%}%>

    <%if(colSpanInt>0){	if(valoresReporte.charAt(31)=='1'){colSpanInt--;}%>

	 <% if (isSolectron){ %>
			<td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center"class="imprimir_titulos">INTERESES</td>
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
    <%}if((colSpanComisiones>0)){%>
    <%if(((String)(parametros.get("199"))).equals("No")){%>
		<td colspan="<%=colSpanComisiones%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">COMISIONES</td>
     <%} else {%>
		<td colspan="<%=colSpanComisiones+1%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">COMISIONES</td>
     <%}%>
    <%}if(colSpanPrimas>0){%>
		<td colspan="<%=colSpanPrimas%>" bgcolor="#1369A2" rowspan="2" align="center" class="imprimir_titulos">PRIMA SEGURO DE VIDA</td>
    <%}if(colSpanRet>0){%>
		<td colspan="<%=(plan.equals("3")?colSpanRet:colSpanRet)%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">RETIROS</td>
    <%}if(colSpanMovs>0){%>
    <td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">MOVIMIENTOS EN TRANSITO</td>
    <%}	if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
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
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<%} if(valoresReporte.charAt(2)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<%} if(valoresReporte.charAt(4)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<%} if((esCajaFlex && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(23)=='1')&&plan.equals("4"))){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap4%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%}%>

		 <% if (isSolectron){ %>
		 <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%}else{%>
		<% if(valoresReporte.charAt(1)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<%} if(valoresReporte.charAt(3)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<%} if(valoresReporte.charAt(5)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<%} if((esCajaFlex && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(24)=='1')&&plan.equals("4"))){%>
		<td align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap4%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Intereses recibidos por Prestamos</td>
		<%} if(valoresReporte.charAt(19)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Excedido</td>
		<%} if(valoresReporte.charAt(20)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Interés de Pago Excedido</td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Intereses recibidos por Liquidaciones</td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Premio al Ahorro</td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%} if(valoresReporte.charAt(8)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Prestamos</td>
		<%} if(valoresReporte.charAt(9)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Interés sobre Prestamos</td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Comisión de Préstamo</td>
                    <%}%>
		<%} if(valoresReporte.charAt(11)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Capital</td>
		<%} if(valoresReporte.charAt(12)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Intereses</td>
		<%} if(valoresReporte.charAt(13)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total Pagos</td>
		<%} if(valoresReporte.charAt(25)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%} if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos">Depósito <%=ap4%></td>
		<%valorColspan++; }if(valoresReporte.charAt(37)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("206")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(54)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("207")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(55)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("208")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(56)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("209")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(57)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("210")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(39)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Retiro</td>
                <%valorColspan++; }if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Préstamo</td>
                    <%}%>
		<%valorColspan++; } if(valoresReporte.charAt(35)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%valorColspan++; } if(valoresReporte.charAt(14)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<%} if(valoresReporte.charAt(15)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<%} if(valoresReporte.charAt(22)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
		<%} if(valoresReporte.charAt(43)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Excedido</td>
		<%} if(esCajaFlex && valoresReporte.charAt(32)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=ap4%></td>
		<%valorColspan++; }
                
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
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%}	if(valoresReporte.charAt(17)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Capital</td>
		<%} if(valoresReporte.charAt(18)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Intereses</td>
		<%}%>
	</tr>
	<%
	String estatus = "";

	//Inicializacion de la clasificacion previa
	clasificacionPrevia = " ";
    clasificacionPrevia2 = " ";
    clasificacionPrevia3 = " ";
    
    /////clasificacionActualComprobacion = " ";
    /////clasificacionActualComprobacionPrevia = " ";
    /////clasificacionActualComprobacionPrevia2 = " ";
    /////clasificacionActualComprobacionPrevia3 = " ";

    ObjSaldosMovimientosFA totalesSubActivos = new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA totalesSubInactivos = new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA totalesRegion = new ObjSaldosMovimientosFA();

    ObjSaldosMovimientosFA etiquetasTemp =  new ObjSaldosMovimientosFA();
    String regionAnterior = "";

    int contadorParticipantes = 0;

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
				color="bgcolor=\"#DDDDDD\"";
				borderColor = "#DDDDDD";
			}
	%>


	<%
	if(!"No".equals(paramClasificacion)){
		clasificacionActual = " ";
                /////clasificacionActualComprobacion = " ";

        if(((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
            Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
            cadenaClasificacion = (String)rFinal.get("msgSegmento");
        }
		////////////////////////cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);


                /////clasificacionActualComprobacion = new sis.neg.NegClasificacion().obtieneClasificacionPartiComprobacion(osmfa, paramClasificacion);
                clasificacionActual += cadenaClasificacion;

		if(!clasificacionActual.equals(clasificacionPrevia3)){
            osmfa = new sis.neg.NegClasificacion().completaClasificacionParticipante(osmfa);


			clasificacionPrevia3 = clasificacionActual;
                        /////clasificacionActualComprobacionPrevia3 = clasificacionActualComprobacion;
            contadorSubtotales++;

		%>
	<%  }
	} %>
        <%if(contadorSubtotales>1 & ((String)parametros.get("141")).equals("Si")){

	if(!"No".equals(paramClasificacion)){
		clasificacionActual = " ";
                /////clasificacionActualComprobacion = " ";

        if(((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
            Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
            cadenaClasificacion = (String)rFinal.get("msgSegmento");
        }
		////////////////////////////cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);


                /////clasificacionActualComprobacion = new sis.neg.NegClasificacion().obtieneClasificacionPartiComprobacion(osmfa, paramClasificacion);
                clasificacionActual += cadenaClasificacion;
		if(!clasificacionActual.equals(clasificacionPrevia2)){

			clasificacionPrevia2 = clasificacionActual;
                        /////clasificacionActualComprobacionPrevia2 = clasificacionActualComprobacion;
		%>
<%if(!(totalesSubActivos.sucursal.equals("0"))){%>
<%if(((objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION) ) | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO)){%>
<%

%>
<%@ include file="../clientesReportes/estadoDeCuentaEmpresaFA_FA_1a.jsp" %>
<%}%>
<%}%>
<%if(!regionAnterior.equals(osmfa.region)){%>
<%if(((objUsuario.getTipo() != sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION)) | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO) ){%>
<%@ include file="../clientesReportes/estadoDeCuentaEmpresaFA_FA_1b.jsp" %>
<%}%>
<%}%>
    <%}}}%>
	<%
	if(!"No".equals(paramClasificacion)){
		clasificacionActual = " ";
                /////clasificacionActualComprobacion = " ";

        if(((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
            Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
            cadenaClasificacion = (String)rFinal.get("msgSegmento");
            etiquetasTemp = (ObjSaldosMovimientosFA)rFinal.get("osmfaFinal");
        }
		/////////////////////////////cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);


                /////clasificacionActualComprobacion = new sis.neg.NegClasificacion().obtieneClasificacionPartiComprobacion(osmfa, paramClasificacion);
                clasificacionActual += cadenaClasificacion;
		if(!clasificacionActual.equals(clasificacionPrevia)){
			clasificacionPrevia = clasificacionActual;
                        /////clasificacionActualComprobacionPrevia = clasificacionActualComprobacion;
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
                <%if(((objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION)) | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO)){%>
		<tr>
				<td colspan="30" style="padding-left: 15px">
					<%=clasificacionActual%>
				</td>
			</tr>
                <%}%>
	<%  }
	}
        %>
        <%if(((objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION) ) | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO) ){
    %>
	<tr>
		<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
			if(osmfa.estatus==1){
				estatus = "Activo";
			}else if(osmfa.estatus==312){
				estatus = "Jubilado";
			}

		}contadorParticipantes++;%>
        <%if(((String)parametros.get("143")).equals("Si")){%>
		<td  <%=color%>   ><p align="left"class="imprimir_campos"><%=contadorParticipantes%></td>
		<%}%>
		<td  <%=color%>   ><p align="left"class="imprimir_campos"><%=osmfa.identificadorReporte%></td>
        <td  align="left"  <%=color%>   class="imprimir_campos"><%=osmfa.nombre%></td>
		<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
		<td  <%=color%>   ><p align="left"class="imprimir_campos"><%=estatus%></td>
		<%}%>
		<%if(valoresReporte.charAt(0)=='1'){
            totalesSubActivos.apoEmpresa += osmfa.apoEmpresa;
            if(acumulaRegion)totalesRegion.apoEmpresa += osmfa.apoEmpresa;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpresa)%></td>
		<%}if(valoresReporte.charAt(2)=='1'){
            totalesSubActivos.apoEmpleado += osmfa.apoEmpleado;
            if(acumulaRegion)totalesRegion.apoEmpleado += osmfa.apoEmpleado;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){
            totalesSubActivos.apoVoluntaria += osmfa.apoVoluntaria;
            if(acumulaRegion)totalesRegion.apoVoluntaria += osmfa.apoVoluntaria;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.apoVoluntaria)%></td>
		<%}if((esCajaFlex && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(23)=='1')&&plan.equals("4"))){
            totalesSubActivos.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
            if(acumulaRegion)totalesRegion.aportacionExtraordinaria += osmfa.aportacionExtraordinaria;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoAportaciones())%></td>
		<%}%>
		 <% if (isSolectron){
			 interesSolectron=osmfa.getSaldoIntereses()-osmfa.intPrestamo;
			 %>
		<td   align="center" <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
		<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){
            totalesSubActivos.intApoEmpresa += osmfa.intApoEmpresa;
            if(acumulaRegion)totalesRegion.intApoEmpresa += osmfa.intApoEmpresa;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){
            totalesSubActivos.intApoEmpleado += osmfa.intApoEmpleado;
            if(acumulaRegion)totalesRegion.intApoEmpleado += osmfa.intApoEmpleado;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){
            totalesSubActivos.intApoVoluntaria += osmfa.intApoVoluntaria;
            if(acumulaRegion)totalesRegion.intApoVoluntaria += osmfa.intApoVoluntaria;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intApoVoluntaria)%></td>
		<%}if((esCajaFlex && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(24)=='1')&&plan.equals("4"))){
            totalesSubActivos.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
            if(acumulaRegion)totalesRegion.intAportacionExtraordinaria += osmfa.intAportacionExtraordinaria;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoIntereses())%></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){
            totalesSubActivos.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
            if(acumulaRegion)totalesRegion.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intRecibidosPorPrestamo)%></td>
		<%} if(valoresReporte.charAt(19)=='1'){
            totalesSubActivos.pagoExcedido += osmfa.pagoExcedido;
            if(acumulaRegion)totalesRegion.pagoExcedido += osmfa.pagoExcedido;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){
            totalesSubActivos.intPagoExcedido += osmfa.intPagoExcedido;
            if(acumulaRegion)totalesRegion.intPagoExcedido += osmfa.intPagoExcedido;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){
            totalesSubActivos.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
            if(acumulaRegion)totalesRegion.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){
            totalesSubActivos.premioAlAhorro += osmfa.premioAlAhorro;
            if(acumulaRegion)totalesRegion.premioAlAhorro += osmfa.premioAlAhorro;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getTotalRecibido())%></td>
		<%}%>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoFondo() + osmfa.getTotalRecibido())%></td>
		<%if(valoresReporte.charAt(8)=='1'){
            totalesSubActivos.prestamo += osmfa.prestamo;
            if(acumulaRegion)totalesRegion.prestamo += osmfa.prestamo;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){
            totalesSubActivos.intPrestamo += osmfa.intPrestamo;
            if(acumulaRegion)totalesRegion.intPrestamo += osmfa.intPrestamo;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){
            totalesSubActivos.comision += osmfa.comision;
            if(acumulaRegion)totalesRegion.comision += osmfa.comision;
            if(((String)(parametros.get("199"))).equals("No")){
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision)%></td>
		<%}%>
                <%}if(valoresReporte.charAt(11)=='1'){
            totalesSubActivos.prepagoCapital += osmfa.prepagoCapital;
            if(acumulaRegion)totalesRegion.prepagoCapital += osmfa.prepagoCapital;
            %>
		<td   align="center" <%=color%> class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){
            totalesSubActivos.prepagoIntereses += osmfa.prepagoIntereses;
            if(acumulaRegion)totalesRegion.prepagoIntereses += osmfa.prepagoIntereses;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoPrestamos()-osmfa.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){
            totalesSubActivos.comisionDepositosExtr += osmfa.comisionDepositosExtr;
            if(acumulaRegion)totalesRegion.comisionDepositosExtr += osmfa.comisionDepositosExtr;
            %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){
            totalesSubActivos.comisionAdministracion += osmfa.comisionAdministracion;
            if(acumulaRegion)totalesRegion.comisionAdministracion += osmfa.comisionAdministracion;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){
            totalesSubActivos.comision2 += osmfa.comision2;
            if(acumulaRegion)totalesRegion.comision2 += osmfa.comision2;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){
            totalesSubActivos.comision3 += osmfa.comision3;
            if(acumulaRegion)totalesRegion.comision3 += osmfa.comision3;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){
            totalesSubActivos.comision4 += osmfa.comision4;
            if(acumulaRegion)totalesRegion.comision4 += osmfa.comision4;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){
            totalesSubActivos.comision5 += osmfa.comision5;
            if(acumulaRegion)totalesRegion.comision5 += osmfa.comision5;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){
            totalesSubActivos.comisionRetiro += osmfa.comisionRetiro;
            if(acumulaRegion)totalesRegion.comisionRetiro += osmfa.comisionRetiro;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoComisiones()+osmfa.comision)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){
            totalesSubActivos.comisionSeguro += osmfa.comisionSeguro;
            if(acumulaRegion)totalesRegion.comisionSeguro += osmfa.comisionSeguro;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){
            totalesSubActivos.retiroEmpresa += osmfa.retiroEmpresa;
            if(acumulaRegion)totalesRegion.retiroEmpresa += osmfa.retiroEmpresa;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){
            totalesSubActivos.retiroParticipante += osmfa.retiroParticipante;
            if(acumulaRegion)totalesRegion.retiroParticipante += osmfa.retiroParticipante;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){
            totalesSubActivos.retiroParticipanteVol += osmfa.retiroParticipanteVol;
            if(acumulaRegion)totalesRegion.retiroParticipanteVol += osmfa.retiroParticipanteVol;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){
            totalesSubActivos.retiroPagoExcedido += osmfa.retiroPagoExcedido;
            if(acumulaRegion)totalesRegion.retiroPagoExcedido += osmfa.retiroPagoExcedido;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroPagoExcedido)%></td>
		<%}if(esCajaFlex && valoresReporte.charAt(32)=='1' && ((String)parametros.get("164")).equals("No")){
            totalesSubActivos.retiroExtraordinarias += osmfa.retiroExtraordinarias;
            if(acumulaRegion)totalesRegion.retiroExtraordinarias += osmfa.retiroExtraordinarias;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroExtraordinarias)%></td>
		<%}
                
                
                if(valoresReporte.charAt(47)=='1'){
                    totalesSubActivos.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                    if(acumulaRegion)totalesRegion.retiroIntEmpresa += osmfa.retiroIntEmpresa;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpresa)%></td>
		<%}
                if(valoresReporte.charAt(48)=='1'){
                    totalesSubActivos.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                    if(acumulaRegion)totalesRegion.retiroIntEmpleado += osmfa.retiroIntEmpleado;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleado)%></td>
		<%}
                if(valoresReporte.charAt(49)=='1'){
                    totalesSubActivos.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                    if(acumulaRegion)totalesRegion.retiroIntEmpleadoVol += osmfa.retiroIntEmpleadoVol;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntEmpleadoVol)%></td>
		<%}
                if(valoresReporte.charAt(50)=='1'){
                    totalesSubActivos.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                    if(acumulaRegion)totalesRegion.retiroIntPagoExcedido += osmfa.retiroIntPagoExcedido;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntPagoExcedido)%></td>
		<%}
                if(valoresReporte.charAt(51)=='1'){
                    totalesSubActivos.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                    if(acumulaRegion)totalesRegion.retiroIntRecXPres += osmfa.retiroIntRecXPres;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXPres)%></td>
		<%}
                if(valoresReporte.charAt(52)=='1'){
                    totalesSubActivos.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                    if(acumulaRegion)totalesRegion.retiroIntRecXLiq += osmfa.retiroIntRecXLiq;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroIntRecXLiq)%></td>
		<%}
                if(valoresReporte.charAt(53)=='1'){
                    totalesSubActivos.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                    if(acumulaRegion)totalesRegion.retiroPremioAlAhorro += osmfa.retiroPremioAlAhorro;
                %>
		<td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.retiroPremioAlAhorro)%></td>
		<%}



                if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldoRetiro())%></td>
		<%} if(valoresReporte.charAt(17)=='1'){
            totalesSubActivos.movTransito += osmfa.movTransito;
            if(acumulaRegion)totalesRegion.movTransito += osmfa.movTransito;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){
            totalesSubActivos.intMovTransito += osmfa.intMovTransito;
            if(acumulaRegion)totalesRegion.intMovTransito += osmfa.intMovTransito;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){
            totalesSubActivos.saldoEgresos += osmfa.saldoEgresos;
            if(acumulaRegion)totalesRegion.saldoEgresos += osmfa.saldoEgresos;
            %>
		<td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.saldoPrestamos+osmfa.getSaldoRetiro()+osmfa.getSaldoTransito()-osmfa.recuperacionDePrestamosPorLiquidaciones+osmfa.getSaldoComisiones())%></td>
		<%}%>
                <%if(valoresReporte.charAt(40)=='1'){%>
                <td   align="center" <%=color%>  class="imprimir_campos"><%=HerramientasFormato.formatoNumero(osmfa.getSaldo())%></td>
                <%}%>
                <%if(((String)parametros.get("155")).equals("1") & ((String)parametros.get("178")).equals("Si")){%>
                <td   align="center" <%=color%> bordercolor="<%=borderColor%>" class="imprimir_campos"><%=HerramientasFormato.formatoNumeroS$(osmfa.porcentajeInt)%>%</td>

                <%}%>
	</tr>

        <%}/*MIS PRUEBAS*/%>

	<%}%>


	<%
	if(!"No".equals(paramClasificacion) & ((String)parametros.get("141")).equals("Si")){
		%>
<%if(!(totalesSubActivos.sucursal.equals("0"))){%>
<%if(((objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION) )  | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO)){
    //System.out.println("Entrooo");
    %>
<%@ include file="../clientesReportes/estadoDeCuentaEmpresaFA_FA_1a.jsp" %>
<%}%>
<%}%>
<%if(((objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION) )  | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO)){%>
<%@ include file="../clientesReportes/estadoDeCuentaEmpresaFA_FA_1b.jsp" %>
<%}%>
<%  }
	 %>

        <%if(((objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION) ) | (objUsuario.getTipo() == 3 | objUsuario.getTipo() == 4) | (objUsuario.getTipo() == 2 | objUsuario.getTipo() == 1 | objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CORPORATIVO)){%>
	<tr>
        <%if(!"No".equals(paramClasificacion) & ((String)parametros.get("141")).equals("Si")){%>
		<td   align="left"    bgcolor="#1369A2" colspan="<%=expande%>"class="imprimir_resultados">Total Regionales</td>
		<%}else{%>
        <td   align="left"    bgcolor="#1369A2" colspan="<%=expande%>"class="imprimir_resultados">Totales</td>
        <%}if(valoresReporte.charAt(0)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpresa)%></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoVoluntaria)%></td>
		<%}if((esCajaFlex && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(23)=='1')&&plan.equals("4"))){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.aportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoAportaciones())%></td>
		<%}%>
		 <% if (isSolectron){
		 interesSolectron=totalesActivos.getSaldoIntereses()-totalesActivos.intPrestamo;
		 %>
		 <td  align="center"   bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(interesSolectron)%></td>
		<%}else{ %>
		<%if(valoresReporte.charAt(1)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoEmpresa)%></td>
		<%}if(valoresReporte.charAt(3)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoEmpleado)%></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intApoVoluntaria)%></td>
		<%}if((esCajaFlex && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(24)=='1')&&plan.equals("4"))){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intAportacionExtraordinaria)%></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoIntereses())%></td>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intRecibidosPorPrestamo)%></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.pagoExcedido)%></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intRecPorDifLiquidacion)%></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.premioAlAhorro)%></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getTotalRecibido())%></td>
		<%}%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoFondo())%></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.prestamo)%></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intPrestamo)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoPrestamos())%></td>
                    <%} else {%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoPrestamos()-totalesActivos.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comisionDepositosExtr)%></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comisionAdministracion)%></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision2)%></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision3)%></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision4)%></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision5)%></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comisionRetiro)%></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision)%></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoComisiones())%></td>
                    <%} else {%>
                        <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoComisiones()+totalesActivos.comision)%></td>
                    <%}%>
                <%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comisionSeguro)%></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroEmpresa)%></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroParticipante)%></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroParticipanteVol)%></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroPagoExcedido)%></td>
		<%}if(esCajaFlex && valoresReporte.charAt(32)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroExtraordinarias)%></td>
		<%}
                
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td   align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroIntEmpresa)%></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td   align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroIntEmpleado)%></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td   align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroIntEmpleadoVol)%></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td   align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroIntPagoExcedido)%></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td   align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroIntRecXPres)%></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td   align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroIntRecXLiq)%></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td   align="center" bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.retiroPremioAlAhorro)%></td>
		<%}


                if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoRetiro())%></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.saldoPrestamos+totalesActivos.getSaldoRetiro()+totalesActivos.getSaldoTransito()-totalesActivos.recuperacionDePrestamosPorLiquidaciones+totalesActivos.getSaldoComisiones())%></td>
		<%}if(valoresReporte.charAt(41)=='1'){%>
                <td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldo())%></td>
		<%}%>
	</tr>
        <%}%>
<%if(((String)parametros.get("59")).equals("3") & (objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_CLIENTE_A) ){ %>
	<tr>
		<%if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if((esCajaFlex && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(23)=='1')&&plan.equals("4"))){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if((esCajaFlex && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(24)=='1')&&plan.equals("4"))){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}%>
		<td   align="center" class="imprimir_resultados"></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" class="imprimir_resultados"></td>
                    <%}%>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if((valoresReporte.charAt(33)=='1' & ((String)parametros.get("59")).equals("3") && ((String)parametros.get("164")).equals("No")) | ((valoresReporte.charAt(33)=='1')&&plan.equals("4"))){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center" class="imprimir_resultados"></td>
                    <%}%>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(34)=='1' & (((String)parametros.get("59")).equals("3"))|((String)parametros.get("59")).equals("6")){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if((esCajaFlex && valoresReporte.charAt(32)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(32)=='1')&&plan.equals("4"))){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}
                
                if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}%>
                <%if(valoresReporte.charAt(41)=='1'){%>
                <td   align="center" class="imprimir_resultados"></td>
                <%}%>
                <%if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
                <td   align="left" class="imprimir_movimientos" colspan="5">Total de Aportaciones Extraordinarias más sus intereses<BR>Fondo de Contingencia<BR>Comisiones por Dispersión<BR><%if(valoresReporte.charAt(38)=='1'){%>Premio al Ahorro<BR><%}%><BR>Total</td>
		<td   align="center" class="imprimir_movimientos_negrita" ><BR><%=HerramientasFormato.formatoNumero(aportacionExtraordinaria+interesAaportacionExtraordinaria)%><BR><%=HerramientasFormato.formatoNumero(fondoDeContingencia)%><BR><%=HerramientasFormato.formatoNumero(comisionesDispersion)%><BR><%if(valoresReporte.charAt(38)=='1'){%><%=HerramientasFormato.formatoNumero(premioAlAhorro)%><BR><%}%><BR><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldo() + fondoDeContingencia + comisionesDispersion + aportacionExtraordinaria+interesAaportacionExtraordinaria+premioAlAhorro) %></td>
		<%}%>
	</tr>
	<%}%>
<%if(((String)(parametros.get("153"))).equals("Si")){ %>
	<tr style="border-color:white">
		<td align="left"  colspan="3" class="imprimir_movimientos" style="border-color:white"><BR>Cuenta Reserva<BR>Retiro Cta. Reserva<BR>Saldo Actual Cta. Reserva<BR><BR>Saldo a Liquidar<BR>&nbsp;<BR>&nbsp;</td>
        <td align="right" colspan="2" class="imprimir_movimientos" style="border-color:white"><BR><%=HerramientasFormato.formatoNumero(fondoDeContingenciaPositivo)%><BR><%=HerramientasFormato.formatoNumero(fondoDeContingenciaNegativo)%><BR><%=HerramientasFormato.formatoNumero(fondoDeContingencia)%><BR>_______________<BR><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldo() + fondoDeContingencia)%><BR>________________<BR>________________</td>
		<%if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if((esCajaFlex && valoresReporte.charAt(23)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(23)=='1')&&plan.equals("4"))){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if((esCajaFlex && valoresReporte.charAt(24)=='1' && ((String)parametros.get("164")).equals("No"))|((valoresReporte.charAt(24)=='1')&&plan.equals("4"))){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(21)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(19)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(20)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(26)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(38)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}%>
		<td   align="center" class="imprimir_resultados"></td>
		<%if(valoresReporte.charAt(8)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(9)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td   align="center" class="imprimir_resultados"></td>
                    <%}%>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(37)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(54)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(55)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(56)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(57)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(39)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(10)=='1'){%>
                    <%if(((String)(parametros.get("199"))).equals("Si")){%>
                        <td   align="center" class="imprimir_resultados"></td>
                    <%}%>
                <%}if(valoresReporte.charAt(35)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(14)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(15)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(22)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(43)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(esCajaFlex && valoresReporte.charAt(32)=='1' && ((String)parametros.get("164")).equals("No")){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}
                
                if(valoresReporte.charAt(47)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(48)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(49)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(50)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(51)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(52)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(53)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}
                
                if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center" ></td>
		<td   align="center" class="imprimir_movimientos_negrita" ></td>
		<%}%>
	</tr>
	<%}%>
    <%
    if(mostrarComentario.equals("Si")){%>
        <tr><td style="border: 0px" colspan="<%=valorColspan%>">&nbsp;</td></tr>
        <tr><td style="border: 0px" colspan="<%=valorColspan%>">&nbsp;</td></tr>
        <%
        if(valorColspan<15)valorColspan= 15;
        //System.out.println("valorColspan: " + valorColspan);
        %>

        <tr>
            <td colspan="<%=valorColspan%>" style="border-top: #999999 1px solid"><span class="notaConfirmacion"><%if(!comentario.equals("0")){out.print(comentario);}%></span></td>
        </tr>
    <%}
    if(valoresReporte.charAt(36)=='1') colSpanComisiones++;
    %>
</table>
<jsp:include page="../clientesReportes/estadoDeCuentaEmpresaFA_FA_2.jsp" flush="true" >
    <jsp:param name="colSpanApo" value="<%=colSpanApo%>" />
    <jsp:param name="colSpanInt" value="<%=colSpanInt%>" />
    <jsp:param name="isSolectron" value="<%=isSolectron%>" />
    <jsp:param name="colSpanTotalRecibido" value="<%=colSpanTotalRecibido%>" />
    <jsp:param name="colSpanPre" value="<%=colSpanPre%>" />
    <jsp:param name="colSpanComisiones" value="<%=colSpanComisiones%>" />
    <jsp:param name="colSpanPrimas" value="<%=colSpanPrimas%>" />
    <jsp:param name="colSpanRet" value="<%=colSpanRet%>" />
    <jsp:param name="colSpanMovs" value="<%=colSpanMovs%>" />
    <jsp:param name="valorColspan" value="<%=valorColspan%>" />
    <jsp:param name="fechaSeleccionada" value="<%=fechaSeleccionada%>" />
    <jsp:param name="fechaFinFondo" value="<%=fechaFinFondo%>" />
    <jsp:param name="ap1" value="<%=ap1%>" />
    <jsp:param name="ap2" value="<%=ap2%>" />
    <jsp:param name="ap3" value="<%=ap3%>" />
    <jsp:param name="ap4" value="<%=ap4%>" />
    <jsp:param name="plan" value="<%=plan%>" />
    <jsp:param name="validacion" value="<%=validacion%>" />
    <jsp:param name="cadFechaInicio" value="<%=cadFechaInicio%>" />
    <jsp:param name="cadFechaFin" value="<%=cadFechaFin%>" />
    <jsp:param name="idGrupo" value="<%=objGrupo.getIdGrupo()%>" />
    <jsp:param name="op" value="<%=op%>" />
    <jsp:param name="colspanLiq" value="<%=colspanLiq%>" />
</jsp:include>