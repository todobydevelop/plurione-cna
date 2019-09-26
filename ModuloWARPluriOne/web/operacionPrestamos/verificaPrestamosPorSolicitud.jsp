<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%

int numParticipantesAceptados  = 0;
int numParticipantesRechazados = 0;
if(null != request.getParameter("numParticipantesAceptados")){
    numParticipantesAceptados = Integer.parseInt(request.getParameter("numParticipantesAceptados"));
}
if(null != request.getParameter("numParticipantesRechazados")){
    numParticipantesRechazados =Integer.parseInt(request.getParameter("numParticipantesRechazados"));
}

sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
sis.ejb.EjbCuentasRemote ecr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();

Hashtable cuentasEmpresa = ecr.traerDatosDeCuentas(objGrupo.getIdGrupo(),plan);

Vector solicitudes = new Vector();
Vector solicitudesR = new Vector();
if(numParticipantesAceptados>0){

    for(int i=0; i<numParticipantesAceptados; i++){
            Vector prestamos = new Vector();
            String monto = request.getParameter("monto"+i);
    		String tasa = request.getParameter("tasa"+i);
            String comision = request.getParameter("comision"+i);
            String idParticipante = request.getParameter("idParticipante"+i);
            String idPrestamo = request.getParameter("idPrestamo"+i);
            String fechaSolicitud = request.getParameter("fechaSolicitud"+i);
            %>
            <script>
                console.log("<%=i%>"+")@@@ monto:"+"<%=monto%>"+" idPart:"+"<%=idParticipante%>"+" idPre:"+"<%=idPrestamo%>");
            </script>
                
            <%

            
			ObjPrestamo op = new ObjPrestamo();
                        op.setFecha(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha"+i))+i);
                        op.setFechaSolicitud(Long.parseLong(fechaSolicitud));
			op.setIdCuenta(((ObjCuenta)cuentasEmpresa.get(idParticipante)).getIdCuenta());
			op.setMonto(Double.parseDouble(monto));
			op.setComision(Double.parseDouble(comision));
			op.setTasa(Double.parseDouble(tasa));
                        op.setIdPrestamo(Integer.parseInt(idPrestamo));
			prestamos.addElement(op);
            solicitudes.addElement(op);

            epr.insertarPrestamosEnMovimientos(prestamos,objGrupo.getIdGrupo(),op.getFecha(),""+plan);
       }
            epr.procesaSolicitudesDePrestamo(solicitudes,sis.neg.NegConstantes.SolicitudPrestamos.APROBADA);
}
if(numParticipantesRechazados>0){
    for(int i=0; i<numParticipantesRechazados; i++){

            String idParticipante = request.getParameter("idParticipanteR"+i);
            String fechaSolicitud = request.getParameter("fechaSolicitudR"+i);

			ObjPrestamo op = new ObjPrestamo();
            op.setFecha(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaR"+i))+i);
            op.setFechaSolicitud(Long.parseLong(fechaSolicitud));
			op.setIdCuenta(((ObjCuenta)cuentasEmpresa.get(idParticipante)).getIdCuenta());
            solicitudesR.addElement(op);
       }
    epr.procesaSolicitudesDePrestamo(solicitudesR,sis.neg.NegConstantes.SolicitudPrestamos.RECHAZADA);
}
new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
%>
<BR><BR>
<CENTER>
<form name="listaPrestamos" method="post" action="../operacionPrestamos/">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITUD DE PRESTAMOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
				<CENTER>
				<BR>
				<TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
				<TR><TD class="texto" align="center">El pr&eacute;stamo fue procesado satisfactoriamente.</TD></TR>
				</TABLE>
				</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%@ include file="../operacion/base.jsp" %>