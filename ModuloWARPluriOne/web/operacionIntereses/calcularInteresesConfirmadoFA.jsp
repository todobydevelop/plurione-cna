<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*,java.math.*,java.io.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    long timeInit=System.currentTimeMillis();
	if(objGrupo != null){
		long hi=new Date().getTime();
		String parametroMensajeMin=null;
		String parametroMensajeMax=null;
		String radiobuttonMaximaVariacion=request.getParameter("radiobutton");
		String radiobuttonMaximaVariacionNegativa=request.getParameter("radiobutton2");
		Hashtable parametrosFinancieros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametrosFinancieros();
		Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
                double diasPorAnio = Double.parseDouble((String)parametros.get("181"));

                String segmentarPrestamos = (String)parametros.get("168");

		double saldoAnterior = ((ObjSaldosMovimientosFA)new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoFA(objGrupo.getIdGrupo())).getSaldoConLiquidacion();

        
		double montoEscrito = 0.0, saldoMovimientosDia = 0.0, saldoIntereses = 0.0;
		double cuentaVirtual = Double.parseDouble(request.getParameter("cuentaVirtual"));
		double interesesPorRepartirAlFinalDeFondo = Double.parseDouble(request.getParameter("interesesPorRepartirAlFinalDeFondo"));
		double comisionesDispersion = Double.parseDouble(request.getParameter("comisionesDispersion"));
		double fondoDeContingencia = Double.parseDouble(request.getParameter("fondoDeContingencia"));
		double premioAlAhorro = Double.parseDouble(request.getParameter("premioAlAhorro"));
		double saldoActual = 0.0;
		String mensaje = "";
		String fondoAnterior ="";
		String estatus = request.getParameter("estatus");
		String divisor = request.getParameter("divisor");

		long fechaActualIntereses = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaIntereses"));
		long fechaActualInteresesTemp = 0;
		long fechaAnteriorIntereses = new sis.ejb.AccesoEJB().inicializaEjbIntereses().obtenUltimaFechaDeCalculoDeIntereses(objGrupo.getIdGrupo(),plan);

		int diferenciaDias = HerramientasFecha.diferenciaDeDiasEfectivos(fechaActualIntereses,fechaAnteriorIntereses);
		if(diferenciaDias == 0){%>
		<jsp:forward page="../operacionIntereses/calcularInteresesFA.jsp">
				<jsp:param name="mensajeIntereses" value="Ya se habian calculado intereses para esta fecha"/>
		</jsp:forward>
			<%}
		if(diferenciaDias < 0){%>
			<jsp:forward page="../operacionIntereses/calcularInteresesFA.jsp">
				<jsp:param name="mensajeIntereses" value="La fecha no es v&aacute;lida"/>
			</jsp:forward>
			<%}

		if(fechaAnteriorIntereses==0){
			fechaAnteriorIntereses = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
			diferenciaDias = HerramientasFecha.diferenciaDeDiasEfectivos(fechaActualIntereses,fechaAnteriorIntereses);
		}

		boolean existenMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().verificaMovimientosDia(objGrupo.getIdGrupo(),plan,fechaActualIntereses);
		if(existenMovimientos) {
			fechaActualInteresesTemp = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan)+1;
		}

		if(fechaActualIntereses<fechaActualInteresesTemp){
			fechaActualIntereses = fechaActualInteresesTemp;
		}

		int maximaVariacionPositiva = Integer.parseInt((String)parametrosFinancieros.get("3"));
		int maximaVariacionNegativa = Integer.parseInt((String)parametrosFinancieros.get("4"));

		Vector totalesFondo = new sis.ejb.AccesoEJB().inicializaEjbIntereses().obtenTotalesFondoFA(objGrupo.getIdGrupo(),plan,0);

//if((plan.equals("1"))&&((String)parametros.get("59")).equals("5")){


	if(((String)parametros.get("59")).equals("4")){

		String [] elFondo = request.getParameterValues("fondo");
		String datFondos = "";
		for(int i=0; i<elFondo.length; i++){
			datFondos+=","+elFondo[i];
		}

		fondoAnterior = request.getParameter("fondoAnterior");
		String [] fondosAnteriores = request.getParameterValues("fondoAnterior");
		String datFondosAnteriores = "";
		for(int i=0; i<fondosAnteriores.length; i++){
			datFondosAnteriores+=","+fondosAnteriores[i];
		}

		mensaje = new sis.ejb.AccesoEJB().inicializaEjbIntereses().calcularInteresesFAPLSQL(objGrupo.getIdGrupo(), fechaActualIntereses, totalesFondo, diferenciaDias,plan,datFondos,divisor,(String)request.getParameter("fondo"));
if(mensaje == null)mensaje = "";
	}else{

		for (int i = 0; i < totalesFondo.size(); i++) {
			ObjDetalleFondo detalleFondo = (ObjDetalleFondo) totalesFondo.elementAt(i);

			String fondo = request.getParameter("fondo" + detalleFondo.objFondo.getIdFondo());
			fondoAnterior = request.getParameter("fondoAnterior" + detalleFondo.objFondo.getIdFondo());
			detalleFondo.totalActual = Double.parseDouble(fondo);
			montoEscrito = detalleFondo.totalActual;

			detalleFondo.totalActual -= (cuentaVirtual + interesesPorRepartirAlFinalDeFondo + comisionesDispersion + fondoDeContingencia + premioAlAhorro);


			double diferencia = Math.pow((detalleFondo.totalActual - detalleFondo.totalAnterior)/detalleFondo.totalAnterior+1,diasPorAnio/diferenciaDias)-1;
			if(diferencia > 0 && diferencia > maximaVariacionPositiva){
				mensaje += "El límite de intereses no es válido (max. pos. " + maximaVariacionPositiva + ")<BR>";
				if(radiobuttonMaximaVariacion!=null){
					if(radiobuttonMaximaVariacion.equals("Si")){
					mensaje="";//ejecuta el calculo de interes
					}else{
					mensaje = "El límite de intereses no es válido (max. pos. " + maximaVariacionPositiva + ")<BR>";
					}
			}
				parametroMensajeMax="1";
			}else{
				parametroMensajeMax="0";
			}
			if(diferencia < 0 && diferencia > maximaVariacionNegativa){
				mensaje += "El límite de intereses no es válido (max. neg. " + maximaVariacionNegativa + ")<BR>";
				if(radiobuttonMaximaVariacionNegativa!=null){
					if(radiobuttonMaximaVariacionNegativa.equals("Si")){
					mensaje="";//ejecuta el calculo de interes
					}else{
					mensaje = "El límite de intereses no es válido (max. neg. " + maximaVariacionNegativa + ")<BR>";
					}
			}
				parametroMensajeMin="1";
			}else{
				parametroMensajeMin="0";
			}
			if(mensaje.equals("")){
				if(Double.parseDouble((String)parametros.get("74"))>0.0){
					boolean inserta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().insertarMovimientoCuentaEmpresa(objGrupo.getIdGrupo(),4,((detalleFondo.totalActual - detalleFondo.totalAnterior)*Double.parseDouble((String)parametros.get("74")))/100.0, "Por intereses ganados del fondo",fechaActualIntereses);
				}

				saldoActual = ((ObjSaldosMovimientosFA)new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoFA(objGrupo.getIdGrupo())).getSaldoConLiquidacion();
				if( Integer.parseInt((String)parametros.get("34")) == 4 ){ //Si es Tasa variable sobre saldos insolutos
					saldoMovimientosDia = (new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivos(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaActualIntereses),HerramientasFecha.obtenFinDia(fechaActualIntereses))).getSaldoConLiquidacion();
				}

				new sis.ejb.AccesoEJB().inicializaEjbIntereses().calcularInteresesFA(objGrupo.getIdGrupo(), fechaActualIntereses, totalesFondo,diferenciaDias,(String) session.getAttribute("plan"),segmentarPrestamos);


/////////////////
if(mensaje == null)mensaje = "";

		double tasaInteresDelDia= (montoEscrito/((Double.parseDouble(fondoAnterior)+saldoMovimientosDia) + (cuentaVirtual + interesesPorRepartirAlFinalDeFondo + comisionesDispersion + fondoDeContingencia + premioAlAhorro) )   )-1;

		try{
		saldoIntereses =(double)Math.pow(1+tasaInteresDelDia,diasPorAnio/(double)(diferenciaDias))-1;
		if(new Double(saldoIntereses).isNaN() | new Double(saldoIntereses).isInfinite()){
			saldoIntereses=0.0;
		}
		}catch(Exception e){
		saldoIntereses=0.0;
		System.out.print(e.getMessage());
		}
		//System.out.println(saldoIntereses+","+tasaInteresDelDia+","+diferenciaDias+","+fondoAnterior+","+montoEscrito);
		
                if(! ((String)parametros.get("49")).equals("Tasa TIIE Anualizada mas N puntos")){

                if(estatus.equals("No se habian calculado Intereses<BR>")){
			new sis.ejb.AccesoEJB().inicializaEjbIntereses().insertaMontoIntereses(objGrupo.getIdGrupo(),plan,fechaActualIntereses,Math.abs(saldoIntereses));
		}else{
			new sis.ejb.AccesoEJB().inicializaEjbIntereses().insertaMontoIntereses(objGrupo.getIdGrupo(),plan,fechaActualIntereses,saldoIntereses);
		}

                }


	}
		}
		}




	// A Bitacora
	int idUsuario = objUsuario.getIdUsuario();
	String descripcion = "fechaActualIntereses="+fechaActualIntereses+",fechaAnteriorIntereses="+fechaAnteriorIntereses+",montoAnterior="+saldoAnterior+",montoActual="+saldoActual+",montoEscrito"+montoEscrito;
	long hf=new Date().getTime();
	sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 6, 1, objGrupo.getIdGrupo(),new Date().getTime(),montoEscrito,descripcion,-999,-999,plan);
        new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
        System.out.println("Calculo de intereses terminado en:"+(System.currentTimeMillis()-timeInit)/1000+" seg");
%>
			<link href="../general.css" rel="stylesheet" type="text/css" />

<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INTERESES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF" align="center">
			<BR>
			<%if( mensaje.equals("")){%>
				<p>Intereses Calculados Adecuadamente</p>
				<%}else{%>
				<%if(((String)parametros.get("59")).equals("4")){%>
				<p>Intereses Calculados Adecuadamente</p>
				<%}else{%>
				<p>No se han calculado los intereses...</p>
				<jsp:forward page="calcularInteresesFA.jsp">
				<jsp:param name="mensajeIntereses" value="<%=mensaje%>"/>
				<jsp:param name="parametroMensajeMax" value="<%=parametroMensajeMax%>"/>
				<jsp:param name="parametroMensajeMin" value="<%=parametroMensajeMin%>"/>
				</jsp:forward>
				<%}%>
			<%}%>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp"%>
