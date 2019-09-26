<%@ page contentType="text/html" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	long hi=new Date().getTime();

	int numeroParticipantes = 0;
	if(request.getParameter("numeroParticipantes")!=null) numeroParticipantes = Integer.parseInt(request.getParameter("numeroParticipantes"));

	String descripcion="";

	long fecha = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaAjuste"));

	Vector participantes = new Vector();

	double intPresActual = 0, intPresNuevo = 0;

//	fecha = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha"));

	for (int i=0; i<numeroParticipantes; i++){
		String montoIntPresActual = request.getParameter("montoIntPresActual"+i);
		String montoIntPresNuevo = request.getParameter("montoIntPresNuevo"+i);
		String idCuenta = request.getParameter("idCuenta"+i);
		if(montoIntPresActual.equals("")) montoIntPresActual = "0.0";
		if(montoIntPresNuevo.equals("")) montoIntPresNuevo = "0.0";

		//	System.out.println("idCuenta: " + idCuenta);
		//	System.out.println("montoIntPresActual: " + montoIntPresActual);
		//	System.out.println("montoIntPresNuevo: " + montoIntPresNuevo);

		//	ObjListaParticipantesInfMov objListPartInfMov = new ObjListaParticipantesInfMov();
		//	ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
		//	osmfa.idCuenta = Integer.parseInt(idCuenta);

		ObjListaParticipantesInfMov objListPartInfMov = new ObjListaParticipantesInfMov();
		ObjSaldosMovimientosFA osmfa = new ObjSaldosMovimientosFA();
		osmfa.setIdCuenta(Integer.parseInt(idCuenta));
		objListPartInfMov.setOsmfa(osmfa);


		objListPartInfMov.setDiferencia(Double.parseDouble(montoIntPresNuevo) - Double.parseDouble(montoIntPresActual));
		//System.out.println("Diferencia: " + objListPartInfMov.getDiferencia() );
                participantes.addElement(objListPartInfMov);

/*
		ObjPrepago objPrepago = new ObjPrepago();
		objPrepago.setIdGrupo(objGrupo.getIdGrupo());
		objPrepago.setClaveParticipante(clave);
		objPrepago.setFecha(fecha);
		objPrepago.setMontoCapital(Double.parseDouble(montoCapital));
		objPrepago.setMontoIntereses(Double.parseDouble(montoIntereses));
*/
	//	participantes.addElement(objPrepago);
	}

	boolean actualiza = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().ajustaIntPrestamoParticipantes(participantes, fecha, objGrupo.getIdGrupo(), plan);
        new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
//	Hashtable verificados = negPrepagos.prepagoPorLista(objGrupo.getIdGrupo(),participantes,plan);


/*	double saldoCapital = 0.0, saldoIntereses = 0.0;
	HerramientasFormato hf				= new HerramientasFormato();
	NumberFormat nf 					= NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df 					= (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");
*/
%>


<script src="../popcalendar.js" ></script>
<script language="javascript">
<!--
function LP_data(){
var key=window.event.keyCode;//codigo de tecla.
if (key < 46 || key > 57){//si no es numero
window.event.keyCode=0;//anula la entrada de texto.
}}
-->
</script>

<BR><BR>
<CENTER>
<form name="listaParticipantesPrepagoConfirmado" method="post" action="../operacionPrepagos/confirmaListaParticipantesPrepago.jsp">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Ajustar Intereses de Préstamo</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
				<CENTER>
				<BR>
				<TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
				<TR><TD class="texto" align="center">La informacón ha sido registrada satisfactoriamente.</TD></TR>
				</TABLE>
				</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
