<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
//Obtener contrato especifico de la empresa
String folio    = request.getParameter("folio");
String contratoReq = request.getParameter("elContrato");

Hashtable resultado = new sis.ejb.AccesoEJB().inicializaEjbFahoAportacionExtr().obtenerEstatusDispersiones(Integer.parseInt(folio),contratoReq);

String contrato = (String)resultado.get("contrato");
String fecha = (String)resultado.get("fechaDispersion");
Vector participantes = (Vector)resultado.get("participantes");
%>

<head>
<link rel="stylesheet" href="../general.css">
<script src="../popcalendar.js"></script>
</head>
<body>
<title>Reporte de Dispersiones/Traspasos</title>
<form name="reporteDispersiones" action="reporteDispersiones.jsp" method="POST">
<BR>
<TABLE width="650" ALIGN="center">
    <TR>
        <TD BGCOLOR="#FFFFFF" align="center">Resultado de la Dispersión</TD>
    </TR>
</TABLE>
<TABLE width="650" BGCOLOR="#0089CF" ALIGN="center">
    <%if(participantes.size()>0){%>
    <TR>
        <TD BGCOLOR="#FFFFFF">
                <table   border="0" width="30%" align="left">
                    <tr>
                        <td BGCOLOR="#0089CF" CLASS="Subseccion" align="right">Folio:</td>
                        <td class="texto" colspan="40" align="left"><%=folio%></td>
                    </tr>
                    <tr>
                        <td BGCOLOR="#0089CF" CLASS="Subseccion" align="right">Contrato:</td>
                        <td class="texto" colspan="40" align="left"><%=contrato%></td>
                    </tr>
                    <tr>
                        <td BGCOLOR="#0089CF" CLASS="Subseccion" align="right">Fecha Hora Dispersión:</td>
                        <td class="texto" colspan="40" align="left"><%=fecha%></td>
                    </tr>
                </table>
      </TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
                <table border="0" width="100%">
                    <tr>
                        <td BGCOLOR="#0089CF" class="Subseccion" align="center">Beneficiario</td>
                        <td BGCOLOR="#0089CF" class="Subseccion" align="center">Monto</td>
                        <td BGCOLOR="#0089CF" class="Subseccion" align="center">Cuenta CLABE</td>
                        <td BGCOLOR="#0089CF" class="Subseccion" align="center">Banco</td>
                        <td BGCOLOR="#0089CF" class="Subseccion" align="center">Situación</td>
                        <td BGCOLOR="#0089CF" class="Subseccion" align="center">Descripción</td>
                    </tr>
                    <%for(int i=0; i<participantes.size(); i++){
                         ObjDetalleDispersion odd = (ObjDetalleDispersion)participantes.elementAt(i);
                    %>
                    <tr>
                        <td BGCOLOR="#0089CF" class="Subseccion" align="center"><%=odd.getNombreBeneficiaro()%></td>
                        <td BGCOLOR="#0089CF" class="Subseccion" align="center"><%=sis.neg.HerramientasFormato.formatoNumero(odd.getImporte())%></td>
                        <td BGCOLOR="#0089CF" class="Subseccion" align="center"><%=odd.getCuentaClabe()%></td>
                        <td BGCOLOR="#0089CF" class="Subseccion" align="center"><%=odd.getBanco()%></td>
                        <td BGCOLOR="#0089CF" class="Subseccion" align="center"><%=odd.getSituacion()%></td>
                        <td BGCOLOR="#0089CF" class="Subseccion" align="center"><%=odd.getDescripcion()%></td>
                    </tr>
                    <%}%>
                </table>
        </TD>
    </TR>
    <%}else{%>
        <TR>
        <TD BGCOLOR="#FFFFFF">
                <table   border="0" width="30%" align="left">
                    <tr>
                        <td CLASS="Texto" align="center" colspan="2">No hay información para el folio <%=folio%>.</td>
                    </tr>
                </table>
      </TD>
    </TR>
    <%}%>
</TABLE>
</form>
</body>
</html>