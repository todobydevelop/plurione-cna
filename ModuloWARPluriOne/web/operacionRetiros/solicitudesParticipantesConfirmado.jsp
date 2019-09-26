<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page import="sis.ejb.EjbParametrosRemote"%>
<%@page import="sis.ejb.EjbRetirosRemote"%>
<%@page import="sis.ejb.EjbMovimientosRemote"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.NumberFormat"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%> 
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>

<%
NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
DecimalFormat df = (DecimalFormat) nf;
df.applyPattern("$###,###,###,##0.00");

EjbRetirosRemote er = new sis.ejb.AccesoEJB().inicializaEjbRetiros();
EjbParametrosRemote eParam = new sis.ejb.AccesoEJB().inicializaEjbParametros();
EjbParticipantesRemote ep = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
EjbMovimientosRemote em = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
long fecha = request.getParameter("fecha")==null?0:HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha"));
String parametro218 = eParam.obtenParametroComercial(objGrupo.getIdGrupo(), 218); // El saldo disponible será con intereses?
String parametro87 = eParam.obtenParametroComercial(objGrupo.getIdGrupo(), 87); // Cobrar comisión?
double comision = 0.0;
boolean cobraComision = false;

Set comisionAplicada = null;
if(parametro87.equals("Si")) {
    comision = Double.parseDouble(eParam.obtenParametroComercial(objGrupo.getIdGrupo(), 88)); // Comisión
    comisionAplicada = new HashSet();
    cobraComision = true;
}

String lista[] = request.getParameterValues("lista");
int aprobadas = 0;
int pendientes = 0;
int rechazadas = 0;
boolean resultado = false;

for(int i = 0;i<lista.length;i++){
    int j = Integer.parseInt(lista[i]);
    int idRetiro = Integer.parseInt(request.getParameter("idRetiro"+j));
    int idCuenta = Integer.parseInt(request.getParameter("idCuenta"+j));
    double monto = Double.parseDouble(request.getParameter("monto"+j));
    int tipo = Integer.parseInt(request.getParameter("tipo"+j));
    int estatus = Integer.parseInt(request.getParameter("estatus"+j));
    
    if(estatus == 1) { //Pendiente
        pendientes++;
        resultado = true;
    } else if(estatus == 2) { //Aceptado 
        aprobadas++;
        resultado = er.modificaSolicitud(idRetiro, estatus, fecha);
        ObjParticipante participante = ep.buscaParticipantePorCuenta(idCuenta);
        ObjSaldosMovimientosFA osmfa = em.obtenSaldosParticipanteFA(participante.getIdParticipante(), objGrupo.getIdGrupo());
        if(tipo==1) { //Aportación 1
            if(parametro218.equals("Si")) { //Si es con intereses, primero descontamos del monto de interés...
                double intereses = osmfa.intApoEmpresa - osmfa.retiroIntEmpresa;
                if(monto >= intereses) {
                    em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_INT_EMPRESA, intereses, 0);
                    monto -= intereses;
                } else {
                    em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_INT_EMPRESA, monto, 0);
                    monto = 0;
                }
            }
            if(monto > 0) { // ... y el resto de la solicitud, lo descontamos del capital
                em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_EMPRESA, monto, 0);
            }
        } else if(tipo==2) { //Aportación 2
            if(parametro218.equals("Si")) { //Si es con intereses, primero descontamos del monto de interés...
                double intereses = osmfa.intApoEmpleado - osmfa.retiroIntEmpleado;
                if(monto >= intereses) {
                    em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO, intereses, 0);
                    monto -= intereses;
                } else {
                    em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_INT_EMPLEADO, monto, 0);
                    monto = 0;
                }
            }
            if(monto > 0) { // ... y el resto de la solicitud, lo descontamos del capital
                em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_PARTICIPANTE, monto, 0);
            }
        } else if(tipo==3) { //Aportación 3
            if(parametro218.equals("Si")) { //Si es con intereses, primero descontamos del monto de interés...
                double intereses = osmfa.intApoVoluntaria - osmfa.retiroIntEmpleadoVol;
                if(monto >= intereses) {
                    em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL, intereses, 0);
                    monto -= intereses;
                } else {
                    em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_INT_EMPLEADOVOL, monto, 0);
                    monto = 0;
                }
            }
            if(monto > 0) { // ... y el resto de la solicitud, lo descontamos del capital
                em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_VOLUNTARIA, monto, 0);
            }
        } else if(tipo==4) { //Aportación 4
            if(parametro218.equals("Si")) { //Si es con intereses, primero descontamos del monto de interés...
                double intereses = osmfa.intAportacionExtraordinaria - osmfa.retiroIntExtraordinaria;
                if(monto >= intereses) {
                    em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA, intereses, 0);
                    monto -= intereses;
                } else {
                    em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_INT_EXTRAORDINARIA, monto, 0);
                    monto = 0;
                }
            }
            if(monto > 0) { // ... y el resto de la solicitud, lo descontamos del capital
                em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_EXTRAORDINARIA, monto, 0);
            }
        } else if(tipo==5) { //Intereses Recibidos por Préstamo
            if(monto > 0) { // La solicitud la descontamos del capital (al único movimiento que hay equivalente a este concepto)
                em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_INT_RECXPRES, monto, 0);
            }
        } else if(tipo==6) { //Pago Excedido
            if(parametro218.equals("Si")) { //Si es con intereses, primero descontamos del monto de interés...
                double intereses = osmfa.intPagoExcedido - osmfa.retiroIntPagoExcedido;
                if(monto >= intereses) {
                    em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO, intereses, 0);
                    monto -= intereses;
                } else {
                    em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_INT_PAGOEXCEDIDO, monto, 0);
                    monto = 0;
                }
            }
            if(monto > 0) { // ... y el resto de la solicitud, lo descontamos del capital
                em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.RETIRO_PAGO_EXCEDIDO, monto, 0);
            }
        }
        //Comisión:
        if(cobraComision) {
            if(!comisionAplicada.contains(new Integer(idCuenta))) { //Si no está esta cuenta, se aplica la comisión (se le aplica una sola vez por participante)
                em.insertaMovimiento(fecha, idCuenta, NegConstantes.movimientosFA.COMISION_RETIRO, comision, 0);
                comisionAplicada.add(new Integer(idCuenta));
            }
        }
    } else if(estatus == 3) { //Rechazado
        rechazadas++;
        resultado = er.modificaSolicitud(idRetiro, estatus, fecha);
    }
}

new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, (String) session.getAttribute("plan"), objUsuario, session);
%>
<BR/><BR/>
<TABLE width="80%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RETIROS SOLICITADOS</B></TD></TR>
    <TR>
    <TD colspanspan="2" BGCOLOR="#FFFFFF">
    <BR/>
    <CENTER>
    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
        <%if(resultado) {%>
            <TR><TD BGCOLOR="#FFFFFF" >&nbsp;</TD></TR>
            <TR><TD BGCOLOR="#FFFFFF" align="center"><SPAN CLASS="listaMensaje"><B><%=aprobadas%> Solicitudes fueron aprobadas, <%=pendientes%> Solicitudes siguen pendientes y <%=rechazadas%> Solicitudes fueron rechazadas.</B></SPAN></TD></TR>
            <TR><TD BGCOLOR="#FFFFFF" >&nbsp;</TD></TR>
        <%} else {%>
            <TR><TD BGCOLOR="#FFFFFF" >&nbsp;</TD></TR>
            <TR><TD BGCOLOR="#FFFFFF" align="center"><SPAN CLASS="listaMensaje"><B>Ocurrió un error en las solicitudes.</B></SPAN></TD></TR>
            <TR><TD BGCOLOR="#FFFFFF" >&nbsp;</TD></TR>
        <%}%>
        <TR>
            <TD BGCOLOR="#FFFFFF" align="center">
            <a href="../operacionRetiros/solicitudesParticipantes.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a>
            </TD>
        </TR>
        <TR><TD BGCOLOR="#FFFFFF" >&nbsp;</TD></TR>
    </TABLE>
        </CENTER>
    </TD>
    </TR>
</TABLE>
<%@ include file="../operacion/base.jsp" %>