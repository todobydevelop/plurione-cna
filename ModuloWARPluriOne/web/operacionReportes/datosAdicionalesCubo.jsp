<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%><%

            String[] tiposMov = request.getParameterValues("tipomovimiento");
            boolean publicarFormaPrestamos = false;
            if (tiposMov != null) {
                for (int i = 0; i < tiposMov.length; i++) {
                    if (tiposMov[i].equals("1007") || tiposMov[i].equals("1041") || tiposMov[i].equals("1042") || tiposMov[i].equals("1040")) {
                        publicarFormaPrestamos = true;
                        break;
                    }
                }
             }
                    if (publicarFormaPrestamos) {
                        ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
                        Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
%>
<TD COLSPAN="4">
    <table>
    <tr>
        <TD COLSPAN="4" BGCOLOR="#1369A2" CLASS="Subseccion" align="center">
        Par&aacute;metros del pr&eacute;stamo:</TD>
    </tr> 
    <tr>
        <td CLASS="campo"><p>Tasa mayor a:</p></td>
        <td BGCOLOR="#DDDDDD" align="left"> <input type="text" name="tasamayora" value="0"/>%</td>
        <td CLASS="campo"><p>Tasa menor a:</p></td>
        <td BGCOLOR="#DDDDDD" align="left"><input type="text" name="tasamenora" value="10"/>%</td>
    </tr>
    <tr>
        <td CLASS="campo"><p>N&uacute;mero de pagos:</p></td>
        <td BGCOLOR="#DDDDDD" align="left"><input type="text" name="numpagos" size="3" value="0"/><p>(0 para cualquier cantidad)</p></td>
        <td CLASS="campo"><p>Forma de dep&oacute;sito:</p></td>
        <td BGCOLOR="#DDDDDD" align="left">
            <select name="formadeposito">
                <%
                        StringTokenizer listaDeOpciones = new StringTokenizer((String) parametrosB.get("132"), ",");
                        int h = 0;
                        while (listaDeOpciones.hasMoreElements()) {
                            String nombre = (String) listaDeOpciones.nextToken();
                            if ((((String) parametrosB.get("133")).charAt(h)) == '1') {
                %>
                <OPTION value="<%=nombre%>"><%=nombre%></OPTION>
                <%
                            }
                            h++;
                        }%>
                 <option value="CHEQUE">CHEQUE</option>
                 <option value="DEPOSITO">DEPOSITO</option>
                 <option value="1000">Cualquiera</option>
        </select></td>
    </tr>
    <tr>
        <td CLASS="campo"><p>Estatus:</p></td>
        <td BGCOLOR="#DDDDDD" align="left">
            <select name="estatus">
                <option value="<%=""+NegConstantes.SolicitudPrestamos.PENDIENTE%>">PENDIENTE</option>
                <option value="<%=""+NegConstantes.SolicitudPrestamos.APROBADA%>">APROBADA</option>
                <option value="<%=""+NegConstantes.SolicitudPrestamos.RECHAZADA%>">RECHAZADA</option>
                <option value="1000">Cualquiera</option>
        </select></td>
        <td CLASS="campo"><p>Tipo de N&oacute;mina:</p></td>
        <td BGCOLOR="#DDDDDD" align="left">
            <select name="tiponomina">
                <option value="-1">No tiene</option>
                <%for (int j = 0; j < NegConstantes.TIPO_DE_NOMINA.length; j++) {%>
                <option value="<%="" + j%>"><%=NegConstantes.TIPO_DE_NOMINA[j]%></option>
                <%}%>
                <option value="1000">Cualquiera</option>
        </select></td>
    </tr>
    <tr>
        <td COLSPAN="2">&nbsp;</td>
        <td COLSPAN="2">&nbsp;</td>
    </tr>
<table></td>
<%}%>

