<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
    if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3") || ((String) session.getAttribute("plan")).equals("4")) {
        request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
    }
    if (((String) session.getAttribute("plan")).equals("2")) {
        request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
    }
%>
<%@ include file="../operacion/menu.jsp" %>
<%    if (objGrupo != null) {
        Vector informacion = informacion = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfGralPrestamosNoIdentificados(objGrupo.getIdGrupo(), 2, plan);

        Vector prestamosPagados = new Vector();

        for (int i = 0; i < informacion.size(); i++) {
            ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo) informacion.elementAt(i);

            double saldoPrestamo = oip.getMonto() + oip.getSaldoIntPrestamo() - oip.getSaldoPrepagos();
            if (saldoPrestamo <= 0.01) {
                prestamosPagados.add(oip);
            }
        }
        
new sis.ejb.AccesoEJB().inicializaEjbPrestamos().marcarPrestamosNoIdentificadosComoPagados(prestamosPagados);
%>
<BR><BR>
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Cambio de estatus de préstamos</B></TD></TR>
        <TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <%if (prestamosPagados.size() > 0) {%>
                <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Se cambió el estatus de <%=prestamosPagados.size()%> préstamos a pagado.</TD></TR>
                <%} else {%>
                <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No hay préstamos pagados.</TD></TR>
                <%}%>
            </TABLE>
        </CENTER>
        <BR>
        </TD>
        </TR>
    </TABLE>
</CENTER>
<% }%>
<%@ include file="../operacion/base.jsp"%>
