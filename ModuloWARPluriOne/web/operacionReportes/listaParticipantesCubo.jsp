<%@page language="java" contentType="text/html" pageEncoding="UTF-8" import="sis.obj.*,sis.neg.*,sis.ejb.*, java.util.*,java.text.*"%>
<%
            ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
            ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");

            String plan = (String) session.getAttribute("plan");
            int idGrupo = objGrupo.getIdGrupo();

            Vector participantes = new Vector();

            String orden = "nombreParticipante ASC";

            String criterioDeBusqueda = "";
            if ((request.getParameter("buscar") != null)) {
                criterioDeBusqueda = request.getParameter("buscar");
            }

            String criterio = "";
            if ((request.getParameter("criterio") != null)) {
                criterio = request.getParameter("criterio").trim().toUpperCase();
            }

            String fechaInicioS = request.getParameter("fechaInicio");
            String fechaFinS = request.getParameter("fechaFin");
            long fechaInicio = 0;
            long fechaFin = 0;
            if (fechaInicioS != null && fechaFinS != null) {
                fechaInicio = HerramientasFecha.convierteCadenaALong(fechaInicioS);
                fechaFin = HerramientasFecha.convierteCadenaALong(fechaFinS);
            }

            String montoMayorA = request.getParameter("montomayora");
            String montoMenorA = request.getParameter("montomenora");
            double montoMinimo = 0;
            double montoMaximo = 0;

            String mensaje = "";
            try {
                montoMinimo = Double.parseDouble(montoMayorA);
                montoMaximo = Double.parseDouble(montoMenorA);
            } catch (NumberFormatException nfe) {
                mensaje += "<p>Debe seleccionar un número en la sección montos.</p>";
            } catch (NullPointerException nfe) {
            }

            String saldoMayorA = request.getParameter("saldomayora");
            String saldoMenorA = request.getParameter("saldomenora");
            double saldoMinimo = 0;
            double saldoMaximo = 0;
            try {
                saldoMinimo = Double.parseDouble(saldoMayorA);
                saldoMaximo = Double.parseDouble(saldoMenorA);
            } catch (NumberFormatException nfe) {
                mensaje += "<p>Debe seleccionar un número en la sección saldos.</p>";
            }
            
            if(saldoMinimo>saldoMaximo) mensaje += "<p>El saldo minimo debe ser menor que el maximo.</p>";

            String[] tiposMov = request.getParameterValues("tipomovimiento");
            
            if(!criterioDeBusqueda.equals("0"))
                participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosParticipantesGrupoSegmentado(idGrupo, plan, criterioDeBusqueda, criterio, orden, fechaInicio, fechaFin, tiposMov, montoMinimo, montoMaximo, saldoMinimo, saldoMaximo);

%>
<table border=0 align=center >
    <%if (criterioDeBusqueda.equals("0")){%>
    <tr>
        <TD colspan="0">Seleccione una opcion</TD>
    </tr>
    <%}else if(criterioDeBusqueda.equals("porNombre") || criterioDeBusqueda.equals("porClave")){%>
    <tr>
        <%if (criterioDeBusqueda.equals("porNombre")){%><TD CLASS="campo" id="porNombre">Nombre:</TD><%}%>
        <%if (criterioDeBusqueda.equals("porClave")){%><TD CLASS="campo" id="porClave">Clave:</TD><%}%>
        <TD><input name="criterio" type="text" size="20" value="<%=criterio%>"></TD>
    </tr>
    <%}%>
    <%if (participantes.size()>0){%>
    <tr>
        <td colspan="2">
            <select name="participante">
                <%	for (int i = 0; i < participantes.size(); i++) {
                ObjListaParticipantes objListaParticipantes = (ObjListaParticipantes) (participantes.elementAt(i));
                %>
                <option value="<%=objListaParticipantes.getClaveParticipante()%>"><%=objListaParticipantes.getNombre()%></option>
                <%}%>
            </select>
        </td>
    </tr>
    <%}else{%>
    <tr>
        <TD colspan="0">La combinaci&oacute;n seleccionada no regresa participantes, pruebe cambiando el rango de fechas, seleccionando m&aacute;s movimientos o cambiando los montos.</TD>
    </tr>
    <%}%>
</table>


