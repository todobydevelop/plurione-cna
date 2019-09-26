<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%

	String nombreArchivo = request.getParameter("nombreArchivo");
	long hi=new Date().getTime();

	int numeroParticipantesN = 0;

	if(request.getParameter("numeroParticipantesN")!=null) numeroParticipantesN = Integer.parseInt(request.getParameter("numeroParticipantesN"));

	String descripcion="";

	Vector participantesN = new Vector();

	double prAc=0;
	long fecha = 0;
	fecha = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha"));


	for (int i=0; i<numeroParticipantesN; i++){
		String montoCapital = request.getParameter("montoNCapital"+i);
		String montoIntereses = request.getParameter("montoNIntereses"+i);
		String idCuenta = request.getParameter("idCuentaN"+i);
                String idReferencia = request.getParameter("idReferenciaN"+i);
                String idParticipante = request.getParameter("idParticipanteN"+i);
                long fechaIngreso = Long.parseLong(request.getParameter("fechaIngresoN"+i));

		String saldoPrestamo = request.getParameter("saldoPrestamoN"+i);
		if(montoCapital.equals("")) montoCapital = "0.0";
		if(montoIntereses.equals("")) montoIntereses = "0.0";

		ObjPrepago objPrepago = new ObjPrepago();
		objPrepago.setIdGrupo(objGrupo.getIdGrupo());
		objPrepago.setIdCuenta(Integer.parseInt(idCuenta));
		objPrepago.setFecha(fecha);
		objPrepago.setMontoCapital(Double.parseDouble(montoCapital));
		objPrepago.setMontoIntereses(Double.parseDouble(montoIntereses));
		objPrepago.setSaldoPrestamo(Double.parseDouble(saldoPrestamo));
                objPrepago.setIdParticipante(Integer.parseInt(idParticipante));
                objPrepago.setFechaIngresoAlPlan(fechaIngreso);
                if(idReferencia != null){
                    objPrepago.setIdReferencia(Integer.parseInt(idReferencia));
                }else{
                    objPrepago.setIdReferencia(0);
                }
		participantesN.addElement(objPrepago);
		prAc+=objPrepago.getMontoCapital() + objPrepago.getMontoIntereses();
		descripcion+="claveParticipante["+objPrepago.getClaveParticipante()+"]=Monto Capital:"+objPrepago.getMontoCapital()+",Monto Intereses:"+objPrepago.getMontoIntereses()+", ";
	}

	if(numeroParticipantesN>0){
		new sis.ejb.AccesoEJB().inicializaEjbPrepagos().insertarPrepagosEnMovimientosNormalesDefiniendoId(participantesN,objGrupo.getIdGrupo(),plan);
	}

%>
<BR><BR>
<CENTER>
<form name="listaPrestamos" method="post" action="../operacionPrepagos/">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PREPAGOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<CENTER>
			<%
			long hf=new Date().getTime();
			if((nombreArchivo != null)&&(!nombreArchivo.equals("")))
			{
              File nuevoArchivo = new File(nombreArchivo);
              byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
			  nuevoArchivo.delete();
              //sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 78, 1, objGrupo.getIdGrupo(),hf, prAc, descripcion, fecha,hi,nuevoArchivo.getName(),archivoEnBytes,plan); //Tipo mov. 78 Operacion. Prepago por Archivo
			}
			else
			{
				//sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 77, 1, objGrupo.getIdGrupo(),hf, prAc, descripcion, fecha,hi,plan); //Tipo mov. 77 Operacion. Prepago
			}
			%>
				<BR>
					<TABLE border="0" cellpadding="0" cellspacing="0" width="90%">
						<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Prepago Registrado Correctamente</TD></TR>
				<TR><TD align="center"><a href="../operacionPrepagos/menuPrepagos.jsp">Regresar</a></TD></TR>
					</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
