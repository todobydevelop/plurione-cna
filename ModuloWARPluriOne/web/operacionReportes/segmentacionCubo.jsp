<%@page language="java" contentType="text/html" pageEncoding="UTF-8" import="sis.obj.*,sis.neg.*,sis.ejb.*, java.util.*,java.text.*"%>
<%
            String mensaje = "";
            int anchoCol = 0;
            String fechaInicioS = request.getParameter("fechaInicio");
            String fechaFinS = request.getParameter("fechaFin");
            long fechaInicio = HerramientasFecha.convierteCadenaALong(fechaInicioS);
            long fechaFin = HerramientasFecha.convierteCadenaALong(fechaFinS);

            if (fechaInicio > fechaFin) {
                mensaje += "<p>La fecha Inicial debe de ser menor a la fecha final.</p>";
            }

            String montoMayorA = request.getParameter("montomayora");
            String montoMenorA = request.getParameter("montomenora");
            double montoMinimo = 0;
            double montoMaximo = 0;
            try {
                montoMinimo = Double.parseDouble(montoMayorA);
                montoMaximo = Double.parseDouble(montoMenorA);
            } catch (NumberFormatException nfe) {
                mensaje += "<p>Debe seleccionar un número en la sección montos.</p>";
            }

            if (montoMinimo > montoMaximo) {
                mensaje += "<p>El monto minimo debe ser menor que el maximo.</p>";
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

            if (saldoMinimo > saldoMaximo) {
                mensaje += "<p>El saldo minimo debe ser menor que el maximo.</p>";
            }

            String[] tiposMov = request.getParameterValues("tipomovimiento");

            ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
            ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");

            String plan = (String) session.getAttribute("plan");
            int idGrupo = objGrupo.getIdGrupo();

            Hashtable tiposMovimiento = new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento(plan, idGrupo);

            String numPartic = request.getParameter("numPartic");

            Vector movimientosParticipante = new Vector();
            try {
                if (numPartic.equals("0")) {
                    movimientosParticipante = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenMovimientosPorParticipanteYTipo(fechaInicio, fechaFin, tiposMov, montoMinimo, montoMaximo, saldoMinimo, saldoMaximo, idGrupo, plan);
                } else {
                    String claveParticipante = request.getParameter("participante");
                    movimientosParticipante = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenMovimientosPorParticipanteYTipo(fechaInicio, fechaFin, tiposMov, montoMinimo, montoMaximo, idGrupo, plan, claveParticipante);
                }
            } catch (Exception npe) {
                npe.printStackTrace();
                mensaje += "<p>Debe seleccionar al menos un tipo de movimiento.</p>";
            }
            
            String descripcionSegmentacion = "Reporte de movimientos del "+fechaInicioS+" al "+fechaFinS+", con monto de $"+montoMayorA+" a $"+montoMenorA+", para saldos de $"+saldoMayorA+" a $"+saldoMenorA;

//Solo en caso de prestamo
            boolean publicarFormaPrestamos = false;
            if (tiposMov != null) {
                for (int i = 0; i < tiposMov.length; i++) {
                    if (tiposMov[i].equals("1007") || tiposMov[i].equals("1041") || tiposMov[i].equals("1042") || tiposMov[i].equals("1040")) {
                        publicarFormaPrestamos = true;
                        break;
                    }
                }
             }
            Vector prestamosParticipante = new Vector();
            if (publicarFormaPrestamos) {
                String tasaMayorA = request.getParameter("tasamayora");
                String tasaMenorA = request.getParameter("tasamenora");
                String numPagos = request.getParameter("numpagos");
                double tasaMinima = 0;
                double tasaMaxima = 0;
                int pagos = 0;
                try {
                    tasaMinima = Double.parseDouble(tasaMayorA);
                    tasaMaxima = Double.parseDouble(tasaMenorA);
                    pagos = Integer.parseInt(numPagos);
                } catch (NumberFormatException nfe) {
                    mensaje += "<p>Debe seleccionar un número en la sección de tasas.</p>";
                }
                String formaDeposito = request.getParameter("formadeposito");
                String estatus = request.getParameter("estatus");
                String tipoNomina = request.getParameter("tiponomina");
                String claveParticipante = request.getParameter("participante");
                
                try {
                    prestamosParticipante = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenPrestamosPorParticipanteYTipo(fechaInicio, fechaFin, montoMinimo, montoMaximo, saldoMinimo, saldoMaximo, tasaMinima, tasaMaxima, pagos, formaDeposito, estatus, tipoNomina, idGrupo, plan, claveParticipante);
                } catch (Exception npe) {
                    npe.printStackTrace();
                    mensaje += "<p>Debe seleccionar al menos un tipo de movimiento.</p>";
                }
            }
%>

<html>
    <link rel="stylesheet" href="../general.css">
    <link rel="stylesheet" href="../screen.css">
    <head>
        <script type="text/javascript" src="../resources/tiny_mce/tiny_mce.js"></script>
        <script type="text/javascript">
            tinyMCE.init({
                mode : "textareas",
                theme : "advanced",
                theme_advanced_resizing : true,
                auto_resize: true,
                height: "100",
                content_css : "../resources/css/word.css",
                readonly : true
            });
        </script>
        <script type="text/javascript">
            <!--
            function imprSelec(){
                var panel = document.getElementById("panel");
                panel.style.display = "none";
                window.print();
            }
            //-->
        </script>
        <title>
            Estado de Cuenta 
        </title>
        
        
        
    </head>
    <body >
        <%if (mensaje.equals("")) {
            
            Hashtable nombresImagenes	= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 		= ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 				= texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");
        
            %>

<table width="100%" height="1">
			<TR>
					<TD align="left">
						<IMG src="<%=dirWeb+"logoPluri.gif"%>"  alt="">
					</TD>
                                         <TD align="left"><%=descripcionSegmentacion%></TD>
                    <TD >&nbsp;</TD>
					<TD align="right"><IMG src=<%=dirWeb + nombresImagenes.get(""+objGrupo.getIdGrupo())%> alt=""></TD>
                </TR>
</table>        

        <!--Sección de movimientos-->
        <table class="tabla_borde" border="0" width="100%" cellspacing="0" >
            
            <tr>
                <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Clave</td>
                <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Participante</td>
                <%for (int i = 0; i < tiposMov.length; i++) {
        ObjTipoMovimiento objTipoMovimiento = (ObjTipoMovimiento) tiposMovimiento.get(tiposMov[i]);
                %>
                <td bgcolor="#1369A2" align="center" class="imprimir_titulos"><%=objTipoMovimiento.getTipoMovimiento()%></td>
                <%}%>
                <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Total</td>
            </tr>
            <%
            anchoCol = tiposMov.length + 3;
    int tam = movimientosParticipante.size();
    if (numPartic.equals("0")) {
        tam = tam - 1;
    }
    for (int i = 0; i < tam; i++) {
        String[] filaParticipante = (String[]) movimientosParticipante.elementAt(i);
        String color = "#C9E0ED";
        if(i%2==0) color="#dddddd";
            %>
            <tr>
                <td align="left" bgcolor="<%=color%>" bordercolor="<%=color%>" class="imprimir_campos"><%=filaParticipante[0]%></td>
                <td align="left" bgcolor="<%=color%>" bordercolor="<%=color%>" class="imprimir_campos"><%=filaParticipante[1]%></td>
                <%for (int j = 2; j < filaParticipante.length; j++) {%>
                <td align="center" bgcolor="<%=color%>" bordercolor="<%=color%>" class="imprimir_campos"><%=filaParticipante[j]%></td>
                <%}%>
            </tr>
            <%}%>
            <%if (numPartic.equals("0") && tam > 0) {%>
            <tr>
                <td>&nbsp;</td>
                <td bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados">Total</td>
                <%
    String[] filaParticipante = (String[]) movimientosParticipante.elementAt(tam);
    for (int j = 2; j < filaParticipante.length; j++) {%>
                <td align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=filaParticipante[j]%></td>
                <%}%>
            </tr>
            <%}%>
                                    
                                    <tr>
                                        <td COLSPAN="<%=""+anchoCol%>">&nbsp;</td>
                                    </tr>
        </table>
        
        <!--Sección de prestamos en caso de existir-->
        <%if (publicarFormaPrestamos) {
            if(prestamosParticipante.size()>0) {
                %>
        <table class="tabla_borde" border="0" width="30%" cellspacing="0" align="center">
            <tr>
                <td bgcolor="#1369A2" colspan="3" align="center" class="imprimir_titulos">Lista de Pr&eacute;stamos</td>
            </tr>
            <tr>
                <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Clave</td>
                <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Participante</td>
                <td bgcolor="#1369A2" align="center" class="imprimir_titulos">Monto</td>
            </tr>
            <%
            anchoCol = 3;
    tam = prestamosParticipante.size();
    if (numPartic.equals("0")) {
        tam = tam - 1;
    }
    for (int i = 0; i < tam; i++) {
        String[] filaParticipante = (String[]) prestamosParticipante.elementAt(i);
        String color = "#C9E0ED";
        if(i%2==0) color="#dddddd";
            %>
            <tr>
                <td align="left" bgcolor="<%=color%>" bordercolor="<%=color%>" class="imprimir_campos"><%=filaParticipante[0]%></td>
                <td align="left" bgcolor="<%=color%>" bordercolor="<%=color%>" class="imprimir_campos"><%=filaParticipante[1]%></td>
                <td align="center" bgcolor="<%=color%>" bordercolor="<%=color%>" class="imprimir_campos"><%=filaParticipante[2]%></td>
            </tr>
            <%}%>
            <%if (numPartic.equals("0") && tam > 0) {%>
            <tr>
                <td>&nbsp;</td>
                <td bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados">Total</td>
                <%
    String[] filaParticipante = (String[]) prestamosParticipante.elementAt(tam);%>
                <td align="center" bordercolor="#1369A2" bgcolor="#1369A2" class="imprimir_resultados"><%=filaParticipante[2]%></td>
            </tr>
            <%}%>
        <%}else{%>
            <tr>
                <td bgcolor="#1369A2" colspan="3" align="center" class="imprimir_titulos">No hay pr&eacute;stamos que cumplan con esta segmentaci&oacute;n</td>
            </tr>
        <%}%>
        </table>
        <%} // Fin de la publicación de prestamos%>
        
        <!--Pie de pàgina para impresiòn-->
        <table>
            <tr>
                <td class="texto"  align="center">
                    <DIV id="panel" style ="display: block" align="center">
                        <input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" value="Imprimir" onClick="imprSelec();">
                        <br>
                        Imprimir
                    </DIV>
                </td>
            </tr>
        </table>
        <%} else {%>
        <table>
            <tr>
                <td class="texto" align="center">
                    <%=mensaje%>
                </td>
            </tr>
        </table>
        <%}%>
    </body>
</html>
