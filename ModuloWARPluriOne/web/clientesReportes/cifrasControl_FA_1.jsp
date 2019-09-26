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
            int colSpanMovs = Integer.parseInt((String)request.getParameter("colSpanMovs"));
            int valorColspan = Integer.parseInt((String)request.getParameter("valorColspan"));
            long fechaSeleccionada = Long.parseLong((String)request.getParameter("fechaSeleccionada"));
            long fechaFinFondo = Long.parseLong((String)request.getParameter("fechaFinFondo"));
            String plan = (String)request.getParameter("plan");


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
        String clasificacionPrevia;
        String clasificacionPrevia2;
        String clasificacionPrevia3;
        String cadenaClasificacion="";
        int contadorSubtotales = 0;

        double fondoDeContingencia  = 0;
	double comisionesDispersion = 0;
	double premioAlAhorro       = 0;

        double interesSolectron=0;

    String color="";
	String borderColor = "";
	int j=0;

    String tipoArchivoAportacion = (String)parametros.get("59");
    String mostrarComentario = (String)parametros.get("139");
        String comentario=(String)parametros.get("140");

    	Vector cuentasActivas = null;
	Vector cuentasInactivas = null;
	ObjSaldosMovimientosFA totalesActivos = null;
	ObjSaldosMovimientosFA totalesInactivos = null;

        Hashtable totalesParticipante = null;
        EjbReporteFiniquitoRemote erfr = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito();
	EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

        Vector tipoDeMovimientos = (Vector)ejbMovimientos.obtieneTipoDeMovimientos(objGrupo.getIdGrupo(),plan);


        //totalesParticipante		= new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenSaldosParticipanteAFecha(fechaSeleccionada,objGrupo.getIdGrupo(),plan,objUsuario.getTipo(),parametros,tipoDeMovimientos);
        
        String segmentacion = "%";

        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
            segmentacion = (String)session.getAttribute("PatronClasificacion");
        }
        totalesParticipante		= new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenSaldosParticipanteAFecha(fechaSeleccionada,objGrupo.getIdGrupo(),plan,objUsuario.getTipo(),parametros,cadFechaInicio,cadFechaFin,segmentacion);
	cuentasActivas			= (Vector)totalesParticipante.get("cuentasActivas");
	cuentasInactivas		= (Vector)totalesParticipante.get("cuentasInactivas");
	totalesActivos			= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesActivos");
	totalesInactivos		= (ObjSaldosMovimientosFA)totalesParticipante.get("totalesInactivos");

        	double aportacionExtraordinaria = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoTipoMovimiento(objGrupo.getIdGrupo(),0,fechaSeleccionada,1026);
	double interesAaportacionExtraordinaria = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldoTipoMovimiento(objGrupo.getIdGrupo(),0,fechaSeleccionada,1027);
        boolean acumulaRegion = true;

    int expande = 0;
	if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
		expande = 3;
	}else{
		expande = 2;
	}
int colspanRegion = 3;
    int colspanLiq = 2;
    if(((String)parametros.get("59")).equals("3") | ((String)parametros.get("59")).equals("4")){
        colspanLiq = 3;
    }

%>
<br><br><p align="center" class="imprimir_movimientos_negrita">RESUMEN POR EMPLEADO</p>

<table  class="tabla_borde" width="100%" cellspacing="0"   >
	<tr>
    <%if(((String)parametros.get("143")).equals("Si")){
                colspanRegion++;
        %>
	<td rowspan="2"  bgcolor="#1369A2" align="center" class="imprimir_titulos"># De Participantes</td>
    <%}%>

	<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
            <td rowspan="2"  bgcolor="#1369A2" align="center" class="imprimir_titulos" colspan="3">Sucursales</td>
	<%}else{%>
            <td rowspan="2"  bgcolor="#1369A2" align="center" class="imprimir_titulos" colspan="2">Sucursales</td>
            <%}%>
    <%if(colSpanApo>0){%>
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
		<td colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">PRESTAMOS</td>
    <%}if((colSpanComisiones>0)){%>
		<td colspan="<%=colSpanComisiones%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">COMISIONES</td>
    <%}if(colSpanPrimas>0){%>
		<td colspan="<%=colSpanPrimas%>" bgcolor="#1369A2" rowspan="2" align="center" class="imprimir_titulos">PRIMA SEGURO DE VIDA</td>
    <%}if(colSpanRet>0){%>
		<td colspan="<%=(plan.equals("3")?colSpanRet:colSpanRet)%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">RETIROS</td>
    <%}if(colSpanMovs>0){%>
    <td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center" class="imprimir_titulos">MOVIMIENTOS EN TRANSITO</td>
    <%}	if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
	<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO FINAL EGRESOS</td>
	<td rowspan="2"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO</td>
		<%}%>
   	</tr>
	<tr>
		<%if(valoresReporte.charAt(0)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap1%></td>
		<%} if(valoresReporte.charAt(2)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap2%></td>
		<%} if(valoresReporte.charAt(4)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=ap3%></td>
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
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Comisión de Préstamo</td>
		<%} if(valoresReporte.charAt(11)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Capital</td>
		<%} if(valoresReporte.charAt(12)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Pago Intereses</td>
		<%} if(valoresReporte.charAt(13)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total Pagos</td>
		<%} if(valoresReporte.charAt(25)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Total</td>
		<%} if(valoresReporte.charAt(37)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("206")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(54)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("207")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(55)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("208")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(56)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("209")%></td>
		<%valorColspan++; } if(valoresReporte.charAt(57)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos"><%=(String)parametros.get("210")%></td>
		<%valorColspan++; }if(valoresReporte.charAt(39)=='1'){%>
		<td  align="center"  bgcolor="#1369A2"class="imprimir_titulos">Retiro</td>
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
		<%} if(valoresReporte.charAt(16)=='1'){%>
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
    ObjSaldosMovimientosFA totalesSubActivos = new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA totalesSubInactivos = new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA totalesRegion = new ObjSaldosMovimientosFA();
    ObjSaldosMovimientosFA etiquetasTemp =  new ObjSaldosMovimientosFA();
    String regionAnterior = "";

    int contadorParticipantes = 0;
    int contadorParticipantesRegiones = 0;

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


    //System.out.println("cuentasActivas: " + cuentasActivas.size());
    for(int i=0;i<cuentasActivas.size();i++){

		ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)cuentasActivas.elementAt(i);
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


                if(((String)parametros.get("185")).equals("No")){
            cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);
        }else{
            Hashtable rFinal = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfa,paramClasificacion,objGrupo.getIdGrupo(),parametros,numeroSegmentosS);
            cadenaClasificacion = (String)rFinal.get("msgSegmento");
        }


                clasificacionActual += cadenaClasificacion;

		if(!clasificacionActual.equals(clasificacionPrevia3)){
            osmfa = new sis.neg.NegClasificacion().completaClasificacionParticipante(osmfa);


			clasificacionPrevia3 = clasificacionActual;
            contadorSubtotales++;

		%>
	<%  }
	} %>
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
<%@ include file="../clientesReportes/cifrasControl_FA_1a.jsp" %>
<%}%>
<%if(!regionAnterior.equals(osmfa.region)){%>
<%@ include file="../clientesReportes/cifrasControl_FA_1b.jsp" %>
<%}%>
    <%}}}%>
	<%
	if(!"No".equals(paramClasificacion)){
		clasificacionActual = " ";
		
                
                //    cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfa,paramClasificacion);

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
                              contadorParticipantesRegiones = 0;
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
                <%if(!(HerramientasStrings.contains(clasificacionActual, "ucursal"))){%>
		<tr>
				<td colspan="30" style="padding-left: 15px">
					<%=clasificacionActual%>
				</td>
			</tr>
	<%  }}
	} %>

		<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
			if(osmfa.estatus==1){
				estatus = "Activo";
			}else if(osmfa.estatus==312){
				estatus = "Jubilado";
			}

		}contadorParticipantes++;
                 contadorParticipantesRegiones++;
%>
        <%if(((String)parametros.get("143")).equals("Si")){%>
		<%}%>
		<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
		<%}%>
		<%if(valoresReporte.charAt(0)=='1'){
            totalesSubActivos.apoEmpresa += osmfa.apoEmpresa;
            if(acumulaRegion)totalesRegion.apoEmpresa += osmfa.apoEmpresa;
            %>
		<%}if(valoresReporte.charAt(2)=='1'){
            totalesSubActivos.apoEmpleado += osmfa.apoEmpleado;
            if(acumulaRegion)totalesRegion.apoEmpleado += osmfa.apoEmpleado;
            %>
		<%}if(valoresReporte.charAt(4)=='1'){
            totalesSubActivos.apoVoluntaria += osmfa.apoVoluntaria;
            if(acumulaRegion)totalesRegion.apoVoluntaria += osmfa.apoVoluntaria;
            %>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<%}%>
		 <% if (isSolectron){
			 interesSolectron=osmfa.getSaldoIntereses()-osmfa.intPrestamo;
			 %>
		<%}else{%>
		<%if(valoresReporte.charAt(1)=='1'){
            totalesSubActivos.intApoEmpresa += osmfa.intApoEmpresa;
            if(acumulaRegion)totalesRegion.intApoEmpresa += osmfa.intApoEmpresa;
            %>
		<%}if(valoresReporte.charAt(3)=='1'){
            totalesSubActivos.intApoEmpleado += osmfa.intApoEmpleado;
            if(acumulaRegion)totalesRegion.intApoEmpleado += osmfa.intApoEmpleado;
            %>
		<%}if(valoresReporte.charAt(5)=='1'){
            totalesSubActivos.intApoVoluntaria += osmfa.intApoVoluntaria;
            if(acumulaRegion)totalesRegion.intApoVoluntaria += osmfa.intApoVoluntaria;
            %>
		<%}if(valoresReporte.charAt(7)=='1'){%>
		<%}%>
		<%}%>

		<%if(valoresReporte.charAt(21)=='1'){
            totalesSubActivos.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
            if(acumulaRegion)totalesRegion.intRecibidosPorPrestamo += osmfa.intRecibidosPorPrestamo;
            %>
		<%} if(valoresReporte.charAt(19)=='1'){
            totalesSubActivos.pagoExcedido += osmfa.pagoExcedido;
            if(acumulaRegion)totalesRegion.pagoExcedido += osmfa.pagoExcedido;
            %>
		<%}if(valoresReporte.charAt(20)=='1'){
            totalesSubActivos.intPagoExcedido += osmfa.intPagoExcedido;
            if(acumulaRegion)totalesRegion.intPagoExcedido += osmfa.intPagoExcedido;
            %>
		<%}if(valoresReporte.charAt(26)=='1'){
            totalesSubActivos.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
            if(acumulaRegion)totalesRegion.intRecPorDifLiquidacion += osmfa.intRecPorDifLiquidacion;
            %>
		<%}if(valoresReporte.charAt(38)=='1'){
            totalesSubActivos.premioAlAhorro += osmfa.premioAlAhorro;
            if(acumulaRegion)totalesRegion.premioAlAhorro += osmfa.premioAlAhorro;
            %>
		<%}if(valoresReporte.charAt(27)=='1'){%>
		<%}%>
		<%if(valoresReporte.charAt(8)=='1'){
            totalesSubActivos.prestamo += osmfa.prestamo;
            if(acumulaRegion)totalesRegion.prestamo += osmfa.prestamo;
            %>
		<%}if(valoresReporte.charAt(9)=='1'){
            totalesSubActivos.intPrestamo += osmfa.intPrestamo;
            if(acumulaRegion)totalesRegion.intPrestamo += osmfa.intPrestamo;
            %>
		<%}if(valoresReporte.charAt(10)=='1'){
            totalesSubActivos.comision += osmfa.comision;
            if(acumulaRegion)totalesRegion.comision += osmfa.comision;
            %>
		<%}if(valoresReporte.charAt(11)=='1'){
            totalesSubActivos.prepagoCapital += osmfa.prepagoCapital;
            if(acumulaRegion)totalesRegion.prepagoCapital += osmfa.prepagoCapital;
            %>
		<%}if(valoresReporte.charAt(12)=='1'){
            totalesSubActivos.prepagoIntereses += osmfa.prepagoIntereses;
            if(acumulaRegion)totalesRegion.prepagoIntereses += osmfa.prepagoIntereses;
            %>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<%}if(valoresReporte.charAt(37)=='1'){
            totalesSubActivos.comisionAdministracion += osmfa.comisionAdministracion;
            if(acumulaRegion)totalesRegion.comisionAdministracion += osmfa.comisionAdministracion;
            %>
		<%}if(valoresReporte.charAt(54)=='1'){
            totalesSubActivos.comision2 += osmfa.comision2;
            if(acumulaRegion)totalesRegion.comision2 += osmfa.comision2;
            %>
		<%}if(valoresReporte.charAt(55)=='1'){
            totalesSubActivos.comision3 += osmfa.comision3;
            if(acumulaRegion)totalesRegion.comision3 += osmfa.comision3;
            %>
		<%}if(valoresReporte.charAt(56)=='1'){
            totalesSubActivos.comision4 += osmfa.comision4;
            if(acumulaRegion)totalesRegion.comision4 += osmfa.comision4;
            %>
		<%}if(valoresReporte.charAt(57)=='1'){
            totalesSubActivos.comision5 += osmfa.comision5;
            if(acumulaRegion)totalesRegion.comision5 += osmfa.comision5;
            %>
		<%}if(valoresReporte.charAt(39)=='1'){
            totalesSubActivos.comisionRetiro += osmfa.comisionRetiro;
            if(acumulaRegion)totalesRegion.comisionRetiro += osmfa.comisionRetiro;
            %>
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<%}if((valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("3"))|(valoresReporte.charAt(34)=='1' & ((String)parametros.get("59")).equals("6"))){
            totalesSubActivos.comisionSeguro += osmfa.comisionSeguro;
            if(acumulaRegion)totalesRegion.comisionSeguro += osmfa.comisionSeguro;
            %>
		<%}if(valoresReporte.charAt(14)=='1'){
            totalesSubActivos.retiroEmpresa += osmfa.retiroEmpresa;
            if(acumulaRegion)totalesRegion.retiroEmpresa += osmfa.retiroEmpresa;
            %>
		<%}if(valoresReporte.charAt(15)=='1'){
            totalesSubActivos.retiroParticipante += osmfa.retiroParticipante;
            if(acumulaRegion)totalesRegion.retiroParticipante += osmfa.retiroParticipante;
            %>
		<%}if(valoresReporte.charAt(22)=='1'){
            totalesSubActivos.retiroParticipanteVol += osmfa.retiroParticipanteVol;
            if(acumulaRegion)totalesRegion.retiroParticipanteVol += osmfa.retiroParticipanteVol;
            %>
		<%}if(valoresReporte.charAt(43)=='1'){
            totalesSubActivos.retiroPagoExcedido += osmfa.retiroPagoExcedido;
            if(acumulaRegion)totalesRegion.retiroPagoExcedido += osmfa.retiroPagoExcedido;
            %>
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<%} if(valoresReporte.charAt(17)=='1'){
            totalesSubActivos.movTransito += osmfa.movTransito;
            if(acumulaRegion)totalesRegion.movTransito += osmfa.movTransito;
            %>
		<%}if(valoresReporte.charAt(18)=='1'){
            totalesSubActivos.intMovTransito += osmfa.intMovTransito;
            if(acumulaRegion)totalesRegion.intMovTransito += osmfa.intMovTransito;
            %>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){
            totalesSubActivos.saldoEgresos += osmfa.saldoEgresos;
            if(acumulaRegion)totalesRegion.saldoEgresos += osmfa.saldoEgresos;
            %>
		<%}%>
	<%}%>


	<%
	if(!"No".equals(paramClasificacion) & ((String)parametros.get("141")).equals("Si")){
		%>
<%if(!(totalesSubActivos.sucursal.equals("0"))){%>
<%@ include file="../clientesReportes/cifrasControl_FA_1a.jsp" %>
<%}%>
<%@ include file="../clientesReportes/cifrasControl_FA_1b.jsp" %>
	<%  }
	 %>


	<tr>
        <%if(!"No".equals(paramClasificacion) & ((String)parametros.get("141")).equals("Si")){%>
		<td   align="left"    bgcolor="#1369A2" colspan="<%=(expande)%>"class="imprimir_resultados">Total Regionales</td>
		<%}else{%>
        <td   align="left"    bgcolor="#1369A2" colspan="<%=expande%>"class="imprimir_resultados">Totales</td>
        <%}if(valoresReporte.charAt(0)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpresa)%></td>
		<%}if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoEmpleado)%></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.apoVoluntaria)%></td>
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
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.comision)%></td>
		<%}if(valoresReporte.charAt(11)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.prepagoCapital)%></td>
		<%}if(valoresReporte.charAt(12)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.prepagoIntereses)%></td>
		<%}if(valoresReporte.charAt(13)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoPrepago())%></td>
		<%}if(valoresReporte.charAt(25)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoPrestamos())%></td>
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
		<%}if(valoresReporte.charAt(35)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoComisiones())%></td>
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
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldoRetiro())%></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.movTransito)%></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.intMovTransito)%></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.saldoPrestamos+totalesActivos.getSaldoRetiro()+totalesActivos.getSaldoTransito()-totalesActivos.recuperacionDePrestamosPorLiquidaciones+totalesActivos.getSaldoComisiones())%></td>
		<td   align="center"    bgcolor="#1369A2"class="imprimir_resultados"><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldo())%></td>
		<%}%>
	</tr>
	<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){ %>
	<tr>
		<td   align="left" class="imprimir_movimientos" colspan="6">Total de Aportaciones Extraordinarias más sus intereses<BR>Fondo de Contingencia<BR>Comisiones por Dispersión<BR><%if(valoresReporte.charAt(38)=='1'){%>Premio al Ahorro<BR><%}%><BR>Total</td>
		<%if(valoresReporte.charAt(2)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(4)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(6)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(5)=='1'){%>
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
		<td   align="center" class="imprimir_resultados"></td>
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
		<%}if(valoresReporte.charAt(16)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%} if(valoresReporte.charAt(17)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
                <%} if(((String)parametros.get("143")).equals("Si")){%>
		<td   align="center" ></td>
		<%}if(valoresReporte.charAt(18)=='1'){%>
		<td   align="center" class="imprimir_resultados"></td>
		<%}if(valoresReporte.charAt(8)=='1' || valoresReporte.charAt(11)=='1' || valoresReporte.charAt(12)=='1' || valoresReporte.charAt(14)=='1' || valoresReporte.charAt(15)=='1' || valoresReporte.charAt(22)=='1' || valoresReporte.charAt(16)=='1' || valoresReporte.charAt(17)=='1'){%>
		<td   align="center" ></td>
		<td   align="center" class="imprimir_movimientos_negrita" ><BR><%=HerramientasFormato.formatoNumero(aportacionExtraordinaria+interesAaportacionExtraordinaria)%><BR><%=HerramientasFormato.formatoNumero(fondoDeContingencia)%><BR><%=HerramientasFormato.formatoNumero(comisionesDispersion)%><BR><%if(valoresReporte.charAt(38)=='1'){%><%=HerramientasFormato.formatoNumero(premioAlAhorro)%><BR><%}%><BR><%=HerramientasFormato.formatoNumero(totalesActivos.getSaldo() + fondoDeContingencia + comisionesDispersion + aportacionExtraordinaria+interesAaportacionExtraordinaria+premioAlAhorro) %></td>
		<%}%>
	</tr>
	<%}%>
    <%
    if(mostrarComentario.equals("Si")){%>
        <tr><td style="border: 0px" colspan="<%=valorColspan%>">&nbsp;</td></tr>
        <tr><td style="border: 0px" colspan="<%=valorColspan%>">&nbsp;</td></tr>
        <tr>
            <td colspan="<%=valorColspan%>" style="border-top: #999999 1px solid"><span class="notaConfirmacion"><%if(!comentario.equals("0")){out.print(comentario);}%></span></td>
        </tr>
    <%}%>
</table>
<%@ include file="../clientesReportes/cifrasControl_FA_2.jsp" %>