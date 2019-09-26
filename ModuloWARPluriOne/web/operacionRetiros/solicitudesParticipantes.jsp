<%@page import="sis.ejb.EjbMovimientosRemote"%>
<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page import="sis.ejb.EjbParametrosRemote"%>
<%@page import="sis.ejb.EjbRetirosRemote"%>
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
Date hoy = new Date();
long fechaInicio = 0;
long fechaFin = HerramientasFecha.obtenFinDia(hoy.getTime());

String aportacion1 = "de la Empresa";
String aportacion2 = "del Empleado";
String aportacion3 = "Voluntaria";
String aportacion4 = "Extraordinaria";

String parametro59 = eParam.obtenParametroComercial(objGrupo.getIdGrupo(), 59);
String parametro218 = eParam.obtenParametroComercial(objGrupo.getIdGrupo(), 218);

if(parametro59.equals("3")){
    Hashtable parametrosEtiquetas = eParam.obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

    if((parametrosEtiquetas.get("1001"))!=null){
        aportacion1 = (String)parametrosEtiquetas.get("1001");
    } else {
        aportacion1 = "Patrimonial";
    }
    if((parametrosEtiquetas.get("1002"))!=null){
        aportacion2 = (String)parametrosEtiquetas.get("1002");
    } else {
        aportacion2 = "Ordinaria";
    }
    if((parametrosEtiquetas.get("1003"))!=null){
        aportacion3 = (String)parametrosEtiquetas.get("1003");
    } else {
        aportacion3 = "Universitaria";
    }
    if((parametrosEtiquetas.get("1026"))!=null){
        aportacion4 = (String)parametrosEtiquetas.get("1026");
    }
}
String[] aportaciones = {"", "Aportación " + aportacion1, "Aportación " + aportacion2, "Aportación " + aportacion3, "Aportación " + aportacion4, "Interés recibido por préstamo", "Pago Excedido", "Total del Saldo disponible"};
    
                                            //Estatus = 1: Solicitados/Pendientes  // Tipo = "": Tomará todos los tipos.
List solicitudes = er.getSolicitudesRetiro(objGrupo.getIdGrupo(), 1, fechaInicio, fechaFin, "");

Hashtable idsRetiro = er.obtenerIdRetiroPorGrupo(objGrupo.getIdGrupo());
%>
<script src="../popcalendar.js" ></script>
<BR/><BR/>
<TABLE width="80%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RETIROS SOLICITADOS</B></TD></TR>
    <%if(solicitudes.size()>0) {%>
    <FORM action="solicitudesParticipantesConfirmado.jsp" method="post" name="forma">
    <TR>
        <TD colspan="2" BGCOLOR="#FFFFFF">
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
            <TR>
                <TD colspan="9">&nbsp;</TD>
            </TR>
            <TR>
                <TD align="left" colspan="1" class="lista"><b>Fecha de aplicación:</b></TD>
                <TD align="left" colspan="1"><input type="text" name="fecha" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date())%>" size="8" readonly="readonly" >
                    <SCRIPT>
                        if (!document.layers) {
                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, forma.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                        }
                    </SCRIPT>
                </TD>
                <TD colspan="7">&nbsp;</TD>
            </TR>
            <TR>
                <TD colspan="9">&nbsp;</TD>
            </TR>
            <TR>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha Solicitud</TD>                
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave del empleado</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Participante</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Solicitado</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Concepto</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aplicar</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Posponer</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Rechazar</TD>
            </TR>
            <%for (int i=0; i<solicitudes.size(); i++){
                ObjRetiro retiro = (ObjRetiro)solicitudes.get(i);
                ObjParticipante participante = ep.buscaParticipantePorCuenta(retiro.getIdCuenta());
                ObjSaldosMovimientosFA osmfa = em.obtenSaldosParticipanteFA(participante.getIdParticipante(), objGrupo.getIdGrupo());
                double saldo = 0.0;
                if(retiro.getTipo()==1) {
                    saldo = osmfa.apoEmpresa - osmfa.retiroEmpresa;
                    if(parametro218.equals("Si")) { // El saldo disponible será con intereses
                        saldo += osmfa.intApoEmpresa - osmfa.retiroIntEmpresa;
                    }
                } else if(retiro.getTipo()==2) {
                    saldo = osmfa.apoEmpleado - osmfa.retiroParticipante;
                    if(parametro218.equals("Si")) { // El saldo disponible será con intereses
                        saldo += osmfa.intApoEmpleado - osmfa.retiroIntEmpleado;
                    }
                } else if(retiro.getTipo()==3) {
                    saldo = osmfa.apoVoluntaria - osmfa.retiroParticipanteVol;
                    if(parametro218.equals("Si")) { // El saldo disponible será con intereses
                        saldo += osmfa.intApoVoluntaria - osmfa.retiroIntEmpleadoVol;
                    }
                } else if(retiro.getTipo()==4) {
                    saldo = osmfa.aportacionExtraordinaria - osmfa.retiroExtraordinarias;
                    if(parametro218.equals("Si")) { // El saldo disponible será con intereses
                        saldo += osmfa.intAportacionExtraordinaria - osmfa.retiroIntExtraordinaria;
                    }
                } else if(retiro.getTipo()==5) {
                    saldo = osmfa.intRecibidosPorPrestamo - osmfa.retiroIntRecXPres; //Éste será igual con o sin intereses
                } else if(retiro.getTipo()==6) {
                    saldo = osmfa.pagoExcedido - osmfa.retiroPagoExcedido;
                    if(parametro218.equals("Si")) { // El saldo disponible será con intereses
                        saldo += osmfa.intPagoExcedido - osmfa.retiroIntPagoExcedido;
                    }
                }
                String idRetiroConsecutivo = (String)idsRetiro.get(""+retiro.getIdRetiro());
                %>
                <TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=HerramientasFecha.convierteLongACadenaCorta(retiro.getFecha())%></TD>                    
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=idRetiroConsecutivo%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=participante.getClave()%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="left"><%=participante.getNombre()%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=df.format(saldo)%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=df.format(retiro.getMonto())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=aportaciones[retiro.getTipo()]%></TD>
                    <TD align="center"><input type="radio" class="textocombo" name="estatus<%=i%>" id="estatus<%=i%>" value="2"></TD>
                    <TD align="center"><input type="radio" class="textocombo" name="estatus<%=i%>" id="estatus<%=i%>" value="1" checked></TD>
                    <TD align="center"><input type="radio" class="textocombo" name="estatus<%=i%>" id="estatus<%=i%>" value="3"></TD>
                    <input type="hidden" name="lista" value='<%=i%>' />
                    <input type="hidden" name="idRetiro<%=i%>" value="<%=retiro.getIdRetiro()%>">
                    <input type="hidden" name="idCuenta<%=i%>" value="<%=retiro.getIdCuenta()%>">
                    <input type="hidden" name="monto<%=i%>" value="<%=retiro.getMonto()%>">
                    <input type="hidden" name="tipo<%=i%>" value="<%=retiro.getTipo()%>">
                </TR>
            <%}%>
            <TR>
                <TD colspan="9">&nbsp;</TD>
            </TR>
            <TR>
                <TD BGCOLOR="#FFFFFF" align="center" colspan="8"><INPUT TYPE="image" SRC="../imagenes/botonAplicar.gif"></TD>
            </TR>
            </TABLE>
            </CENTER>
        </TD>
    </TR>
    </FORM>
    <%} else {%>
    <br/>
    <br/>
    <TR>
        <TD colspan="2" BGCOLOR="#FFFFFF">
            <BR/>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="50%">
            <TR><TD BGCOLOR="#FFFFFF" align="center"><A CLASS="listaMensaje" HREF="#">NO HAY NINGUNA SOLICITUD</A></TD></TR>
            </TABLE>
            </CENTER>
        </TD>
    </TR>
    <br/>
    <br/>
    <%}%>
</TABLE>
<%@ include file="../operacion/base.jsp" %>