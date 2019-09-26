<%@page contentType="text/html" import="sis.obj.*,sis.ejb.*,sis.neg.*,java.util.*" session="true" %>
<%if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    double cantidad = Double.parseDouble( request.getParameter("cantidad"));
    int tipoSaldo = Integer.parseInt(request.getParameter("tipoSaldo").toString());
    double saldos = 0.0;
    Date fecha = HerramientasFecha.convierteCadenaADate(request.getParameter("fecha"));
    
    String com = request.getParameter("com")==null?"":request.getParameter("com");
    String comision = "";
    int tipoMovimiento = 0;
    boolean inserta = false;
    
    if(((String) session.getAttribute("plan")).equals("2")){
        
        if(parametrosA!=null) {
            comision = ((String)parametrosA.get("206"));
            tipoMovimiento = sis.neg.NegConstantes.movimientosPP.COMISION_POR_ADMINISTRACION;
        }
        
        
                
        ObjSaldosMovimientosPP objSaldosMovimientosPP = new ObjSaldosMovimientosPP();
        objSaldosMovimientosPP = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPP(objGrupo.getIdGrupo());
        Vector cuentas = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdentificadoresCuentaValidos(objGrupo.getIdGrupo(),plan);
        Vector vectorObjSaldosMovimientosParticipantesGrupoPP = new Vector();
        vectorObjSaldosMovimientosParticipantesGrupoPP = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosMovimientosParticipantesGrupoPP(cuentas);
        /*Verifica el tipo de Saldo a Ingresar y toma los valores correspondientes*/
    
            saldos = objSaldosMovimientosPP.getSaldoFondo() ;

    
        inserta = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().insertaMovimientosACuentasPP(fecha.getTime(), vectorObjSaldosMovimientosParticipantesGrupoPP, cantidad, tipoSaldo, saldos, tipoMovimiento);

        
    }else{
    
        if(parametrosA!=null) { //Este Hashtable viene del menu.jsp, son los parámetros del grupo
            if(com.equals("") || com.equals("1")) {
                comision = ((String)parametrosA.get("206"));
                tipoMovimiento = sis.neg.NegConstantes.movimientosFA.COMISION_ADMINISTRACION;
            } else if(com.equals("2")) {
                comision = ((String)parametrosA.get("207"));
                tipoMovimiento = sis.neg.NegConstantes.movimientosFA.COMISION_2;
            } else if(com.equals("3")) {
                comision = ((String)parametrosA.get("208"));
                tipoMovimiento = sis.neg.NegConstantes.movimientosFA.COMISION_3;
            } else if(com.equals("4")) {
                comision = ((String)parametrosA.get("209"));
                tipoMovimiento = sis.neg.NegConstantes.movimientosFA.COMISION_4;
            } else if(com.equals("5")) {
                comision = ((String)parametrosA.get("210"));
                tipoMovimiento = sis.neg.NegConstantes.movimientosFA.COMISION_5;
            }
        }
        
        ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        objSaldosMovimientosFA = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoFA(objGrupo.getIdGrupo());
        Vector cuentas = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdentificadoresCuentaValidos(objGrupo.getIdGrupo(),plan);
        Vector vectorObjSaldosMovimientosParticipantesGrupoFA = new Vector();
        vectorObjSaldosMovimientosParticipantesGrupoFA = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosMovimientosParticipantesGrupoFA(cuentas);
        /*Verifica el tipo de Saldo a Ingresar y toma los valores correspondientes*/
    
        if (tipoSaldo==1){
            saldos = objSaldosMovimientosFA.getSaldosNetos();
        } else if (tipoSaldo==2){
            saldos = objSaldosMovimientosFA.getSaldosBrutos();
        } else if (tipoSaldo==3){
            saldos = objSaldosMovimientosFA.getSaldosBrutosCompuestos();
        }
    
        inserta = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().insertaMovimientosACuentasFA(fecha.getTime(), vectorObjSaldosMovimientosParticipantesGrupoFA, cantidad, tipoSaldo, saldos, tipoMovimiento);

    }
    
    new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
if(inserta){
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B><%=com%></B></TD></TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
                <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">La Comisión fue cobrada satisfactoriamente.</TD></TR>
                    <TR><TD align="center"><a href="../operacionComisiones/cobroComisionesAcuerdoSaldo.jsp">Regresar</a></TD></TR>
                </TABLE>
                <CENTER>
                <BR>
            </TD>
	</TR>
</TABLE>
</CENTER>
<%}else{%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B><%=com%></B></TD></TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
                <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Error de actualizacion, favor de verificar.</TD></TR>
                    <TR><TD align="center"><a href="../operacionComisiones/cobroComisionesAcuerdoSaldo.jsp">Regresar</a></TD></TR>
                </TABLE>
                <CENTER>
                <BR>
            </TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
