<%@ page language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*,java.sql.*,javax.naming.NamingException,java.rmi.RemoteException" session="true"%>
<%
            ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
            if (objUsuario != null) {
                ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
                if(request.getParameter("idGrupo")!=null){
                    objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
                }

                String plan = (String) request.getParameter("plan");
                Vector listaParticipantes = new sis.neg.NegPrestamos().generarReporteDePrepagos(objGrupo.getIdGrupo(), plan, new java.util.Date().getTime(),(String)session.getAttribute("PatronClasificacion"));

                Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
                response.setContentType("application/vnd.ms-excel");
                response.setHeader("Content-Disposition", "attachment; filename=\"reporte.xls\"");


%>
<TABLE>
    <%if (listaParticipantes.size() > 0) {
    %>
    <TR>
        <TD BGCOLOR="#1369A2" align="center">Num. Empleado</TD>
        <TD BGCOLOR="#1369A2" align="center">Nombre del Empleado</TD>
        <TD BGCOLOR="#1369A2" align="center">Fecha de Solicitud</TD>
        <%//Si es monto por anticipado
        if(((String) parametros.get("34")).equals("3")){//Si es monto por anticipado
        %>
        <TD BGCOLOR="#1369A2" align="center">Pr&eacute;stamo Solicitado</TD>
        <TD BGCOLOR="#1369A2" align="center">Inter&eacute;s</TD>
        <%
        }else{
        %>
        <TD BGCOLOR="#1369A2" align="center">Monto Solicitado</TD>
        <%}%>
        <TD BGCOLOR="#1369A2" align="center">Fecha de Aplicación</TD>
        <TD BGCOLOR="#1369A2" align="center">Pago Actual</TD>
        <TD BGCOLOR="#1369A2" align="center">Pago Total</TD>
        <TD BGCOLOR="#1369A2" align="center">Capital</TD>
        <TD BGCOLOR="#1369A2" align="center">Intereses</TD>
    </TR>
    <%
        for (int i = 0; i < listaParticipantes.size(); i++) {
            ObjReporteCronogramaPrepagos orcp = (ObjReporteCronogramaPrepagos) listaParticipantes.get(i);
    %>
    <TR>
        <TD BGCOLOR="#C9E0ED" align="center"><%=orcp.getClaveParticipante()%></TD>
        <TD BGCOLOR="#DDDDDD" align="center"><%=orcp.getNombreParticipante()%></TD>
        <TD BGCOLOR="#DDDDDD" align="center"><%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(orcp.getFechaSolicitud())%></TD>
        <TD BGCOLOR="#DDDDDD" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(orcp.getMontoSolicitado())%></TD>
        <%//Si es monto por anticipado
        if(((String) parametros.get("34")).equals("3")){//Si es monto por anticipado
        %>
        <TD BGCOLOR="#DDDDDD" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(orcp.getInteresTotal())%></TD>
        <%}%>
        <TD BGCOLOR="#DDDDDD" align="center"><%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(orcp.getFechaAplicacion())%></TD>
        <TD BGCOLOR="#DDDDDD" align="center"><%=orcp.getPagoActual()%></TD>
        <TD BGCOLOR="#DDDDDD" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(orcp.getSaldo())%></TD>
        <TD BGCOLOR="#DDDDDD" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(orcp.getCapital())%></TD>
        <TD BGCOLOR="#DDDDDD" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(orcp.getInteres())%></TD>
    </TR>
    <%}
                                }%>
</TABLE>
<%}%>