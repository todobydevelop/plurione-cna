<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	long hi=new Date().getTime();
	String descripcion="";
	double prAc=0;
	Vector participantesValidos = new Vector();
	sis.neg.NegValidacionPrestamo negValidacionPrestamo = new sis.neg.NegValidacionPrestamo();

	int numeroParticipantes = Integer.parseInt(request.getParameter("numeroParticipantes"));
	long fecha = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaPrestamo"));

	for (int i=0; i<numeroParticipantes; i++){
		String idParticipante = request.getParameter("idParticipante"+i);
		String monto = request.getParameter("monto"+i);
		String tasa = request.getParameter("tasa"+i);
		String comision = request.getParameter("comision"+i);

		if(monto.equals("")) monto = "0.0";
		if(tasa.equals("")) tasa = "0.0";
		if(comision.equals("")) comision = "0.0";

		ObjPrestamo objPrestamo = new ObjPrestamo();
		objPrestamo.setIdCuenta(new sis.ejb.AccesoEJB().inicializaEjbCuentas().buscaIdCuentaPorId(Integer.parseInt(idParticipante), objGrupo.getIdGrupo(),plan));
		objPrestamo.setDireccionCorreo("");
		objPrestamo.setTelefono("");
		objPrestamo.setFecha(fecha);
		objPrestamo.setMonto(Double.parseDouble(monto));
		objPrestamo.setTasa(Double.parseDouble(tasa));
		objPrestamo.setComision(Double.parseDouble(comision));
		objPrestamo.setNumeroDePagos(request.getParameter("numeroDePagos"+i));
		objPrestamo.setFormaDeposito(request.getParameter("formaDeDeposito"+i).toUpperCase());
		objPrestamo.setEstatus(2);
		objPrestamo.setTipo(1);
		participantesValidos.addElement(objPrestamo);
	}

	for(int i=0; i<participantesValidos.size(); i++){
		ObjPrestamo op= (ObjPrestamo)participantesValidos.elementAt(i);
		new sis.ejb.AccesoEJB().inicializaEjbPrestamos().insertarPrestamos(op);
		prAc+=op.getMonto();
		descripcion+="idCuenta["+op.getIdCuenta()+"]="+op.getMonto()+" (tasa: "+op.getTasa()+",comision: "+op.getComision()+",numeroDePagos: "+op.getNumeroDePagos()+",formaDeposito: "+op.getFormaDeposito()+") ";
	}
	new sis.ejb.AccesoEJB().inicializaEjbPrestamos().insertarPrestamosEnMovimientos(participantesValidos,objGrupo.getIdGrupo(),fecha,plan);
	long hf=new Date().getTime();
	sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 9,1, objGrupo.getIdGrupo(),hf, prAc, descripcion, fecha,hi,plan);
%>

<BR><BR>
<CENTER>
<form name="listaPrestamos" method="post" action="../operacionPrestamos/">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<CENTER>
				<BR>
					<TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
						<TR><TD class="texto" align="center">El pr&eacute;stamo ha sido solicitado satisfactoriamente.</TD></TR>
					</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
