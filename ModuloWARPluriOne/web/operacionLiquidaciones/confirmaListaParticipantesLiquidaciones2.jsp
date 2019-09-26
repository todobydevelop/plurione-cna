<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	long hi=new Date().getTime();
	Hashtable parametros 		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    Date fechaAportacion = HerramientasFecha.convierteCadenaADate(request.getParameter("fechaAportacion"));

	int numParticipantesSI = 0, numParticipantesCI = 0;
	String participantesCI = request.getParameter("participantesCI");
	String participantesSI = request.getParameter("participantesSI");
	String tipoArchivo = request.getParameter("tipoArchivo");

	if(participantesCI != null){
		numParticipantesCI = Integer.parseInt(participantesCI);
	}
	if(participantesSI != null){
		numParticipantesSI = Integer.parseInt(participantesSI);
	}

	Vector participantesOk= new Vector();
	Vector participantesError= new Vector();
	Vector liquidarSeguroOk= new Vector();
	Vector liquidarSeguroError= new Vector();
	long fecha = fechaAportacion.getTime();

	String descripcion = "numeroParticipantes=" + (numParticipantesCI+numParticipantesSI); //Para la bitacora
	double montoAc=0,totalIntRecPrestamo = 0.0;

	double montoResidual=0;

	for (int i=0; i<numParticipantesCI; i++){
		String idCuenta = request.getParameter("idCuentaCI"+i);
		String idParticipante = request.getParameter("idParticipanteCI"+i);
		String nombreParticipante = request.getParameter("nombreParticipanteCI"+i);
		String monto = request.getParameter("montoCI"+i);
		montoAc+=Double.parseDouble(monto);
		String descontarComision = request.getParameter("descontarComisionCI"+i);
		String tipoLiquidacion = request.getParameter("tipoLiquidacionCI"+i);
		String liquidarConIntereses=request.getParameter("liquidarConInteresesCI"+i);
		double intRecibidosPorPrestamo = Double.parseDouble(request.getParameter("intRecibidosPorPrestamo"+i));

////////////////////////////////////////////////////////////////////////////////////////////////
		//Diferencia de interes por participante;
		String difInd=request.getParameter("difIndCI"+i);
		if (difInd==null){
			difInd="0";
		}
		String interesMasDif=request.getParameter("interesMasDifCI"+i);
		if (interesMasDif==null){
			interesMasDif="0";

		}
		// BitCode para registrar los movimientos de Intereses
		//
		int idAuxCuenta=Integer.parseInt(idCuenta);
		ObjSaldosMovimientosFA ofa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipante(idAuxCuenta);
		double intPrestamo=Double.valueOf(interesMasDif).doubleValue();

		if (intPrestamo!=0.00){
			intPrestamo=intPrestamo * -1;
            //System.out.println("intPrestamo: " + intPrestamo);
			new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().insertaMovimientoLquidacionInteres(fecha,idAuxCuenta,1022,Double.toString(intPrestamo),"0.00");
		}

		if (Double.valueOf(difInd).doubleValue()!=0.00){
		int divide=0;
		if (ofa.intApoEmpresa > 0.00){divide++;}
		if (ofa.intApoEmpleado > 0.00) {divide++;}
		if (ofa.intApoVoluntaria > 0.00) {divide++;}
		if (ofa.intAportacionExtraordinaria > 0.00 ) {divide++;}
		double parteProp=Double.parseDouble(difInd);

		if (divide!=0){
		parteProp=parteProp / divide;
		}
		parteProp=parteProp * -1;
		if (ofa.intApoEmpresa > 0.00){new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().insertaMovimientoLquidacionInteres(fecha,idAuxCuenta,1004,Double.toString(parteProp),"0.00");}
		if (ofa.intApoEmpleado > 0.00) {new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().insertaMovimientoLquidacionInteres(fecha,idAuxCuenta,1005,Double.toString(parteProp),"0.00");}
		if (ofa.intApoVoluntaria > 0.00) {new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().insertaMovimientoLquidacionInteres(fecha,idAuxCuenta,1006,Double.toString(parteProp),"0.00");}
		if (ofa.intAportacionExtraordinaria > 0.00 ) {new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().insertaMovimientoLquidacionInteres(fecha,idAuxCuenta,1027,Double.toString(parteProp),"0.00");}
		}
////////////////////////////////////////////////////////////////////////////////////////////////

		double comision = 0;
		if(descontarComision.equals("Si")){
			comision = Double.parseDouble(((String)parametros.get("80")));
		}


		descripcion = descripcion+",idCuenta="+idCuenta+",idParticipante="+idParticipante+",nombreParticipante="+nombreParticipante+",monto="+monto+",tipoLiquidacion="+tipoLiquidacion; // Para la bitacora
		if(tipoLiquidacion.equals("312")){
			new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereTipoMovimientoOrigenDestino(Integer.parseInt(idCuenta),1001,1026,fechaAportacion.getTime());
			new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereTipoMovimientoOrigenDestino(Integer.parseInt(idCuenta),1004,1027,fechaAportacion.getTime());
			new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereTipoMovimientoOrigenDestino(Integer.parseInt(idCuenta),1002,1026,fechaAportacion.getTime());
			new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereTipoMovimientoOrigenDestino(Integer.parseInt(idCuenta),1005,1027,fechaAportacion.getTime());
			new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereTipoMovimientoOrigenDestino(Integer.parseInt(idCuenta),1003,1026,fechaAportacion.getTime());
			new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereTipoMovimientoOrigenDestino(Integer.parseInt(idCuenta),1006,1027,fechaAportacion.getTime());
		}
		else{

			ObjResultadoLiquidacion objResultadoLiquidacion=null;

		if (liquidarConIntereses.equals("Si") | liquidarConIntereses.equals("1")){
          //System.out.println("Si");
          totalIntRecPrestamo += (-intPrestamo);
				objResultadoLiquidacion = new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().liquidarParticipante(Integer.valueOf(idCuenta).intValue(),new Date(fecha), Integer.valueOf(plan).intValue(),Double.parseDouble(monto),comision,true,Integer.parseInt(tipoLiquidacion),objGrupo.getIdGrupo(),parametros);
              }else{
               // System.out.println("No");
                totalIntRecPrestamo += intRecibidosPorPrestamo;
				objResultadoLiquidacion = new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().liquidarParticipante(Integer.valueOf(idCuenta).intValue(),new Date(fecha), Integer.valueOf(plan).intValue(),Double.parseDouble(monto),comision,false,Integer.parseInt(tipoLiquidacion),objGrupo.getIdGrupo(),parametros);
			}



// ObjResultadoLiquidacion objResultadoLiquidacion = new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().liquidarParticipante(Integer.valueOf(idCuenta).intValue(),new Date(fecha), Integer.valueOf(plan).intValue(),monto,true,Integer.parseInt(tipoLiquidacion));

			if(objResultadoLiquidacion.resultado){
				montoResidual += objResultadoLiquidacion.residuo;
				participantesOk.addElement(nombreParticipante);
				if(tipoArchivo.equals("3")||tipoArchivo.equals("4")) liquidarSeguroOk.addElement("1");
				else liquidarSeguroOk.addElement("0");
			}
			else{
				participantesError.addElement(nombreParticipante);
				if(tipoArchivo.equals("3")||tipoArchivo.equals("4")) liquidarSeguroError.addElement("1");
				else liquidarSeguroError.addElement("0");
			}
		}
	}

	for (int i=0; i<numParticipantesSI; i++){
		String idCuenta = request.getParameter("idCuentaSI"+i);
		String idParticipante = request.getParameter("idParticipanteSI"+i);
		String nombreParticipante = request.getParameter("nombreParticipanteSI"+i);
		String monto = request.getParameter("montoSI"+i);
		montoAc+=Double.parseDouble(monto);

		String descontarComision = request.getParameter("descontarComisionSI"+i);
		String tipoLiquidacion = request.getParameter("tipoLiquidacionSI"+i);
		String liquidarConIntereses=request.getParameter("liquidarConInteresesSI"+i);
   		double intRecibidosPorPrestamo = Double.parseDouble(request.getParameter("intRecibidosPorPrestamo"+i));

        String interesMasDif=request.getParameter("interesMasDifSI"+i);
		if (interesMasDif==null){
			interesMasDif="0";

		}
   		double intPrestamo=Double.valueOf(interesMasDif).doubleValue();
		double comision = 0;
		if(descontarComision.equals("Si")){
			comision = Double.parseDouble(((String)parametros.get("80")));
		}


		descripcion = descripcion+",idCuenta="+idCuenta+",idParticipante="+idParticipante+",nombreParticipante="+nombreParticipante+",monto="+monto+",tipoLiquidacion="+tipoLiquidacion; // Para la bitacora

			ObjResultadoLiquidacion objResultadoLiquidacion=null;

			if (liquidarConIntereses.equals("Si") | liquidarConIntereses.equals("1")){
              //System.out.println("Si2");
                totalIntRecPrestamo += (-intPrestamo);
				objResultadoLiquidacion = new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().liquidarParticipante(Integer.valueOf(idCuenta).intValue(),new Date(fecha), Integer.valueOf(plan).intValue(),Double.parseDouble(monto),comision,true,Integer.parseInt(tipoLiquidacion),objGrupo.getIdGrupo(),parametros);
			}else{
              //System.out.println("No2");
                totalIntRecPrestamo += intRecibidosPorPrestamo;
				objResultadoLiquidacion = new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().liquidarParticipante(Integer.valueOf(idCuenta).intValue(),new Date(fecha), Integer.valueOf(plan).intValue(),Double.parseDouble(monto),comision,false,Integer.parseInt(tipoLiquidacion),objGrupo.getIdGrupo(),parametros);
			}

//		ObjResultadoLiquidacion objResultadoLiquidacion = new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().liquidarParticipante(Integer.valueOf(idCuenta).intValue(),new Date(fecha), Integer.valueOf(plan).intValue(),monto,false,Integer.valueOf(tipoLiquidacion).intValue());


		if(objResultadoLiquidacion.resultado){
			montoResidual += objResultadoLiquidacion.residuo;
			participantesOk.addElement(nombreParticipante);
		}
		else{
			participantesError.addElement(nombreParticipante);
		}
	}

	Vector totalesFondo = new sis.ejb.AccesoEJB().inicializaEjbIntereses().obtenTotalesFondoFA(objGrupo.getIdGrupo(),plan,0);

	montoResidual -= totalIntRecPrestamo;
	if(montoResidual > 0){
//		new sis.ejb.AccesoEJB().inicializaEjbIntereses().calcularInteresesFADeLiquidacion(objGrupo.getIdGrupo(), fecha, montoResidual,(String) session.getAttribute("plan"),1028);
	}
	if(totalIntRecPrestamo > 0){
		new sis.ejb.AccesoEJB().inicializaEjbIntereses().calcularInteresesFADeLiquidacion(objGrupo.getIdGrupo(), fecha, totalIntRecPrestamo, (String) session.getAttribute("plan"),1022);
	}


	long hf=new Date().getTime();


    ObjArchivo objArchivo = (ObjArchivo)session.getAttribute("ObjArchivo");

	if(objArchivo != null)
    {
		sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),76,1,objGrupo.getIdGrupo(),hf,montoAc,descripcion,hi,hi,objArchivo.getNombreArchivo(),objArchivo.getArchivo(),plan); //Tipo mov. 76 Operacion. Liquidación de Participantes por Archivo
        session.removeAttribute("ObjArchivo");
	}
    new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
	%>

<BR><BR>
<CENTER>
<form name="listaPrestamos" method="post" action="../operacionLiquidaciones/">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>LIQUIDACIONES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
				<CENTER>
				<BR>
				<TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
				<%if(participantesError.size()==0){%>
				<TR><TD class="texto" align="center">Las liquidaciones han sido procesadas satisfactoriamente.</TD></TR>
				<%}%>
				</TABLE>
				<TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
				<TR><TD class="Titulos" align="center">Los siguientes participantes se liquidaron adecuadamente.</TD></TR><BR>
				<%
						for(int i=0; i<participantesOk.size(); i++){%>
						<TR>
						<TD class="texto"><right><%=participantesOk.elementAt(i)%></right></TD>
						<TD class="texto"><left><b>
						<%if(liquidarSeguroOk.equals("1")){%>
							El participante debe cobrar seguro
						<%}%>
						</left></b></TD>
						</TR>
				<%}%>
				</TABLE>
				<%if(participantesError.size()!=0){%>
				<TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
				<TR><TD class="Titulos" align="center">Los siguientes tuvieron error al realizar su liquidación.</TD></TR><BR>
				<%
						for(int i=0; i<participantesError.size(); i++){%>
						<TR><TD class="texto"><%=participantesError.elementAt(i)%></TD>
						<TD class="texto"><left><b>
						<%if(liquidarSeguroError.equals("1")){%>
							El participante debe cobrar seguro
						<%}%>
						</left></b></TD>
						</TR>
				<%}%>
				</TABLE>
				<%}%>
				</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
