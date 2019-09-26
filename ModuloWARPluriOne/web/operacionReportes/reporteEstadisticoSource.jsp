<%-- 
    Archivo   : reporteEstadisticoSource
    Creado el : 19/03/2013, 12:20:11 PM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page import="sis.obj.ObjReporteEstadistico"%>
<%@page import="sis.ejb.AccesoEJB"%>
<%@page import="sis.ejb.EjbReporteMovimientosClienteRemote"%>
<%@page import="java.util.Vector"%>
<%@page language="java" session="true" %>
<%
    if ("xls".equals(request.getParameter("descarga")))
    {
        response.setContentType("application/vnd.ms-excel");
        response.setHeader("Content-Disposition", "attachment; filename=\"reporte.xls\"");
    }
    else if ("doc".equals(request.getParameter("descarga")))
    {
        response.setContentType("application/word");
        response.setHeader("Content-Disposition", "attachment; filename=\"reporte.doc\"");
    }
    else
    {
        response.setContentType("text/html");
    }
    String planA = request.getParameter("plan");
    
    String[] planes = {"Fondos de Ahorro","Cajas de Ahorro"};
    String[] meses = {"Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio", "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"};
    int anio = request.getParameter("anio") == null ? 0 : Integer.parseInt(request.getParameter("anio"));
    EjbReporteMovimientosClienteRemote ejbRMC = new AccesoEJB().inicializaEjbReporteMovimientosCliente();
    
    sis.ejb.EjbGruposRemote egr = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
    
    int totalEmpresasFondos     = egr.totalEmpresas("1");
    int totalEmpresasCajas      = egr.totalEmpresas("3");
    int totalEmpresasPensiones  = 0;//egr.totalEmpresas("2");

%>
<html>
    <head>
        <title>Detalle de Movimientos</title>
        <%if (request.getParameter("descarga") == null)
        {%>
            <link rel="stylesheet" href="../general.css">
        <%} else {%>
            <style type="text/css">
                <jsp:include flush="" page="../general.css"></jsp:include>
            </style>
        <%}%>
        <script src="../popcalendar.js" ></script>
    </head>
    <body>
    <BR><BR>
    <CENTER>
        <TABLE width="90%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion" align="center"><strong>REPORTE DE MOVIMIENTOS: <%=anio%></strong></TD></TR>
            <TR>
                <TD BGCOLOR="#FFFFFF" align="center">Total Empresas: <%=(totalEmpresasFondos+totalEmpresasCajas+totalEmpresasPensiones)%></TD>
            </TR>    
            <TR>
                <TD BGCOLOR="#FFFFFF" align="center">
                <TABLE BORDER="0" WIDTH="90%">
                    <%int[] totalPlanes = new int[13];
                    for(int plan=0; plan<planes.length; plan++) {%>
                    <tr><td BGCOLOR="#FFFFFF" align="center" colspan="14"><div  class="TitulosGris"><%=planes[plan]%> - Empresas: &nbsp;
                                    <%if(plan==0){%>
                                    <%=totalEmpresasFondos%>
                                    <%}else if(plan==1){%>
                                    <%=totalEmpresasCajas%>
                                    <%}%>
                                </div></td></tr>
                        <BR>
                        <TR>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Concepto</TD>
                            <%for(int mes=0; mes<meses.length; mes++) {%>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=meses[mes]%></TD>
                            <%}%>
                            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">TOTAL</TD>
                        </TR>
                        <%  int[] totales = new int[13];
                                Vector movimientosEst = ejbRMC.obtieneMovimientosEstadisticos2(sis.neg.HerramientasFecha.obtenAnio(new java.util.Date().getTime()),""+plan);

                        
                            for (int m = 0; m < movimientosEst.size(); m++)
                            {
                                ObjReporteEstadistico objReporteEstadistico = (ObjReporteEstadistico) movimientosEst.elementAt(m);
                                if(objReporteEstadistico.getPlan() == (plan+1)) { // Fondos de Ahorro, Pensiones, Cajas de Ahorro
                                    //System.out.println(objReporteEstadistico.getIdsGrupos());%>
                                <tr>
                                    <td bgcolor="#C9E0ED" class="lista"><strong><%=objReporteEstadistico.getConcepto()%></strong></td>
                                    <%for(int mes=0; mes<objReporteEstadistico.getCantidadesPorMes().length; mes++) {
                                        totales[mes] += objReporteEstadistico.getCantidadesPorMes()[mes];%>
                                        <td bgcolor="#C9E0ED" class="lista" align="right"><%=objReporteEstadistico.getCantidadesPorMes()[mes]%></td>
                                    <%}
                                    totales[12] += objReporteEstadistico.getTotal();%>
                                    <td bgcolor="#C9E0ED" class="lista" align="right"><%=objReporteEstadistico.getTotal()%></td>
                                </tr>
                                <%}%>
                            <%}%>
                        <tr>
                            <td bgcolor="#0089CF" class="Subseccion" align="right">Suma:</td>
                        <%  for (int i = 0; i < totales.length; i++)
                            { totalPlanes[i] += totales[i];%>
                                <td bgcolor="#0089CF" class="Subseccion" align="right"><%=totales[i]%></td>
                            <%}%>
                        </tr>
                    <tr><td BGCOLOR="#FFFFFF" colspan="14">&nbsp;</td></tr>
                <%}%>
                <tr>
                        <td bgcolor="#1369A2" class="Subseccion" align="right"><strong>Total Planes:</strong></td>
                <%for (int i = 0; i < totalPlanes.length; i++){%>
                        <td bgcolor="#1369A2" class="Subseccion" align="right"><strong><%=totalPlanes[i]%></strong></td>
                <%}%>
                </tr>
                <tr><td BGCOLOR="#FFFFFF" colspan="14">&nbsp;</td></tr>
                </TABLE>
                </TD>
                </TR>
        </TABLE>
    </CENTER>
</body>
</html>