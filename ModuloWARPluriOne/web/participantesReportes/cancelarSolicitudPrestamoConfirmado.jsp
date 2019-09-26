<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
    int folio = Integer.parseInt(request.getParameter("folio"));
    int idPrestamo = Integer.parseInt(request.getParameter("idPrestamo"));
    long fecha = Long.parseLong(request.getParameter("fecha"));
    double monto = Double.parseDouble(request.getParameter("monto"));
    String plan =request.getParameter("plan");
    
    ObjCuenta objCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().traerDatosDeCuenta(idParticipante, plan);
    
    new sis.ejb.AccesoEJB().inicializaEjbPrestamos().cancelarSolicitudPrestamo(objCuenta.getIdCuenta() ,folio,idPrestamo,fecha);
%>
<jsp:forward page="reporteDePrestamosSolicitados.jsp"><jsp:param name="idParticipante" value="<%=idParticipante%>"/><jsp:param name="plan" value="<%=plan%>"/></jsp:forward>