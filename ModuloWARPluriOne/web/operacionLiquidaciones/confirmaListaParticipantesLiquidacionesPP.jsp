<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
Hashtable parametros 		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
long hi=new Date().getTime();
double montoResidual = 0.0, totalIntRecPrestamo = 0.0;

int numeroParticipantes = Integer.valueOf(request.getParameter("numeroParticipantes")).intValue();
	Vector participantesOk= new Vector();
	Vector participantesError= new Vector();
	Vector liquidarSeguroOk= new Vector();
	Vector liquidarSeguroError= new Vector();
	Date fecha = HerramientasFecha.convierteCadenaADate(request.getParameter("fecha"));
	String descripcion = "numeroParticipantes="+numeroParticipantes; //Para la bitacora
	// se calcula el iteres acumulado para los participantes
	String interesAcumulado=request.getParameter("interesAcumulado");

	if (interesAcumulado==null){
		interesAcumulado="0";
	}
	//--------------------------------------

	double montoAc=0;

	for (int i=0; i<numeroParticipantes; i++){
		String idCuenta = request.getParameter("idCuenta"+i);
		String idParticipante = request.getParameter("idParticipante"+i);
		String nombreParticipante = request.getParameter("nombreParticipante"+i);
		String descontarComision = request.getParameter("descontarComision"+i);
		String liquidarConIntereses=request.getParameter("liquidarConIntereses"+i);
        String porcentajeAEBL=request.getParameter("porcentajeAEBL"+i);// Liquidacion Ap Emp Bas
        String porcentajeAEAL=request.getParameter("porcentajeAEAL"+i);// Liquidacion Ap Emp Adi
        String porcentajeIAEBL=request.getParameter("porcentajeIAEBL"+i);// Liquidacion Int Ap Emp Bas
        String porcentajeIAEAL=request.getParameter("porcentajeIAEAL"+i);// Liquidacion Int Ap Emp Adi
        String aportacionesEmpleado=request.getParameter("AportacionesEmpleado"+i);// Liquidacion Ap Empleado
        String interesesEmpleado=request.getParameter("InteresesEmpleado"+i);// Liquidacion Inte Ap Empleado
        double comisionAdministracion = Double.parseDouble(request.getParameter("comisionAdministracion"+i)); 
        
        //double intRecibidosPorPrestamo = Double.parseDouble(request.getParameter("intRecibidosPorPrestamo"+i));

		double comision = 0;
		if(descontarComision.equals("Si")){
			comision = Double.parseDouble(((String)parametros.get("80")));
		}

		String tipoLiquidacion = request.getParameter("tipoLiquidacion"+i);

		//Diferencia de interes por participante;
		String difInd=request.getParameter("difInd"+i);
		if (difInd==null){
			difInd="0";
		}		
		// BitCode para registrar los movimientos de Intereses
		//
		int idAuxCuenta=Integer.parseInt(idCuenta);
		ObjSaldosMovimientosPP ofa = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenTotalesParticipantePP(idAuxCuenta);
		double monto = Double.parseDouble(porcentajeAEBL)+
                Double.parseDouble(porcentajeAEAL)+
                Double.parseDouble(porcentajeIAEBL)+
                Double.parseDouble(porcentajeIAEAL)+
                Double.parseDouble(aportacionesEmpleado)+
                Double.parseDouble(interesesEmpleado);
		montoAc += monto;
		descripcion = descripcion+",idCuenta="+idCuenta+",idParticipante="+idParticipante+",nombreParticipante="+nombreParticipante+",monto="+monto+",tipoLiquidacion="+tipoLiquidacion; // Para la bitacora

			ObjResultadoLiquidacion objResultadoLiquidacion=null;

            objResultadoLiquidacion = new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().liquidarParticipantePensiones(Integer.parseInt(idCuenta),
                                                            fecha,
                                                            Double.parseDouble(porcentajeAEBL),
                                                            Double.parseDouble(porcentajeAEAL),
                                                            Double.parseDouble(porcentajeIAEBL),
                                                            Double.parseDouble(porcentajeIAEAL),
                                                            Double.parseDouble(aportacionesEmpleado),
                                                            Double.parseDouble(interesesEmpleado),
                                                            comision,comisionAdministracion,
                                                            true,
                                                            Integer.parseInt(tipoLiquidacion),
                                                            0,
                                                            parametros);
			if(objResultadoLiquidacion.resultado){
				montoResidual += objResultadoLiquidacion.residuo;
				participantesOk.addElement(nombreParticipante);
				if(tipoLiquidacion.equals("311")||tipoLiquidacion.equals("313")) liquidarSeguroOk.addElement("1");
				else liquidarSeguroOk.addElement("0");
			}
			else{
				participantesError.addElement(nombreParticipante);
				if(tipoLiquidacion.equals("311")||tipoLiquidacion.equals("313")) liquidarSeguroError.addElement("1");
				else liquidarSeguroError.addElement("0");
			}
	}
	long hf=new Date().getTime();

	montoResidual=montoResidual+Double.parseDouble(interesAcumulado);
	montoResidual -= totalIntRecPrestamo;
	if(montoResidual > 0){
        if(((String)parametros.get("138")).equals("Si")){
           boolean inserta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().insertarMovimientoCuentaEmpresa(objGrupo.getIdGrupo(),4,montoResidual,"Por sobrante de Liquidación",fecha.getTime());
		}
    }

	if(totalIntRecPrestamo > 0){
      //System.out.println("totalIntRecPrestamo: " + totalIntRecPrestamo);
		//new sis.ejb.AccesoEJB().inicializaEjbIntereses().calcularInteresesFADeLiquidacion(objGrupo.getIdGrupo(), fecha.getTime(), totalIntRecPrestamo, (String) session.getAttribute("plan"),1022);
		//Para que los reparta con el fondo estos intereses
	}

	//sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 36,1, objGrupo.getIdGrupo(),hf, montoAc, descripcion, hi,hi,plan);//Tipo mov. 36 Operacion. Liquidación de Participantes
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
						<TR><TD class="texto"><center><%=participantesOk.elementAt(i)%></center></TD></TD>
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
				<TR><TD class="Titulos" align="center">Participantes con error al realizar su liquidación.</TD></TR><BR>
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
