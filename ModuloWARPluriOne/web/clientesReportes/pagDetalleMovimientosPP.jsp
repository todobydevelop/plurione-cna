<%@ page language="java" import="sis.obj.*,sis.ejb.*,java.util.*,java.text.*,sis.neg.*" errorPage="" %>
<%
	if("xls".equals(request.getParameter("descarga"))){
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
	}else if("doc".equals(request.getParameter("descarga"))){
		response.setContentType("application/msword");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.doc\"");
	}else{
		response.setContentType("text/html");
	}
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Detalle de movimientos</title>
<%if(request.getParameter("descarga")==null){ %>
	<link rel="stylesheet" href="../general.css">
<%}else{ %>
	<style type="text/css">
		<jsp:include flush="" page="../general.css"></jsp:include>
	</style>
<%
}
	char TRUE='1';
	char FALSE='0';
	int TOTAL_APORTACIONES=6;
	int TOTAL_INTERESES=7;
	int TOTAL_PRESTAMOS=25;
	int TOTAL_COMISION=35;
	int INTERESES_SOBRE_PRESTAMOS=9;
	int TOTAL_RETIROS=16;
	int TOTAL_PREPAGOS=13;
	int INTERESES_RECIBIDOS_PRESTAMOS=21;
	String TD_BLANCO="<td>&nbsp;</td>";

	ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
        if(request.getParameter("idGrupo")!=null){
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
        }

    int idUsuario = 0;
	if(request.getParameter("idUsuario") != null)
	idUsuario = Integer.parseInt(request.getParameter("idUsuario"));

	String plan = "";

    if(null != session.getAttribute("plan")){
      plan = (String) session.getAttribute("plan");
    }else{
      plan = (String) request.getParameter("plan");
    }

            long hi = new Date().getTime();

            int tipoMovimiento;
            long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(), plan);
            long fechaSeleccionada2 = fechaSeleccionada;

            Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

            double cuentaVirtual = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(), 1);
            double interesesPorRepartirAlFinalDeFondo = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(), 2);
            double premioAlAhorro = new sis.ejb.AccesoEJB().inicializaEjbCuentas().consultarCuentaEmpresa(objGrupo.getIdGrupo(), 5);

            EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

            String fechaEnCalendario = request.getParameter("fechaSeleccionada");
            String fechaEnCalendario2 = request.getParameter("fechaSeleccionada2");

            if (fechaEnCalendario != null && fechaEnCalendario2 != null) {
                fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
                fechaSeleccionada2 = HerramientasFecha.convierteCadenaALong(fechaEnCalendario2);
            }

            double totalFondo = ejbMovimientos.obtenTotalGrupoPP(objGrupo.getIdGrupo()) + cuentaVirtual + interesesPorRepartirAlFinalDeFondo + premioAlAhorro;
            double saldoAnterior = ejbMovimientos.obtenTotalGrupoPP(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaSeleccionada)-1);

            Vector movimientos = new Vector();
            movimientos = new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosCliente().obtenMovimientosParticipante(objGrupo.getIdGrupo(), HerramientasFecha.obtenInicioDia(fechaSeleccionada), HerramientasFecha.obtenFinDia(fechaSeleccionada2), plan);
            double saldo = 0;
            if (movimientos.size() > 0) {
                saldo = ((ObjMovimiento) movimientos.elementAt(movimientos.size() - 1)).getSaldo();
            }
%>
        <script src="../popcalendar.js"></script>
    </head>
    <body>
        <TABLE width="104%" BGCOLOR="#0089CF">
            <TR>
                <TD CLASS="Subseccion">&nbsp;&nbsp;<B>DETALLE DE MOVIMIENTOS</B></TD>
            </TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <BR>
                    <CENTER>
                    <form name="reporteDeMovimientosFA" action="" method="POST">
                        <table cellspacing="2" cellpadding="1" border="0" width="90%">
                            <% if (request.getParameter("descarga") == null) {%>
                            <tr>
                                <td class="lista" align="center" colspan="2">Inicio:
                                    <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada" readonly="readonly" />
                                    <script> <!--
                                        if (!document.layers) {
                                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDeMovimientosFA.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                        }//-->
                                    </script>
                                </td>
                                <td class="lista" align="center">Fin:
                                    <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>" name="fechaSeleccionada2" readonly="readonly" />
                                    <script> <!--
                                        if (!document.layers) {
                                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDeMovimientosFA.fechaSeleccionada2,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                        }//-->
                                    </script>
                                </td>
                                <td width="10%" class="texto" align="left"><input type="image" src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit" />                          </td>
                            </tr>
                            <%} else {%>
                            <TR>
                                <td  CLASS="lista" align="center">
                                    Inicio: <%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>
                                </td>
                                <TD CLASS="lista" align="center">
                                    Fin: <%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>
                                </TD>
                                <TD colspan="2" class="texto" align="left">&nbsp;</TD>
                            </TR>
                            <%}%>
                            <tr>
                                <td colspan="5" align="right" class="textoAzul">Saldo Anterior </td>
                                <td colspan="1"  align="center" class="home" bgcolor="#C9E0ED" ><%=HerramientasFormato.formatoNumero(saldoAnterior)%></td>
                            </tr>
                            <tr>
                                <td bgcolor="#1369A2" class="Subseccion" align="center" colspan="2">Fecha</td>
                                <td bgcolor="#1369A2" class="Subseccion" align="center">Descripci&oacute;n</td>
                                <td bgcolor="#1369A2" class="Subseccion" align="center">Ingresos</td>
                                <td bgcolor="#1369A2" class="Subseccion" align="center">Egresos</td>
                                <td bgcolor="#1369A2" class="Subseccion" align="center">Saldo</td>
                            </tr>
                            <%
            Hashtable tm = new Hashtable();
            String valoresReporte = (String) parametros.get("11");
            while (valoresReporte.length() <= 44) {
                valoresReporte += "0";
            }

            /* Publicando textos personalizados en los encabezados del Reporte */
            String[] encabezadoReporte = ((String) parametros.get("154")).split(",");
            /* Fin de la publicación de textos personalizados en los encabezados del Reporte */
            tm = new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimientoPPConTextoPorParametro(encabezadoReporte);
            for (int i = 0; i < movimientos.size(); i++) {
                String movimiento = "";
                ObjMovimiento objMovimiento = new ObjMovimiento();
                objMovimiento = (ObjMovimiento) movimientos.elementAt(i);
                tipoMovimiento = objMovimiento.getTipo();
                ObjTipoMovimiento otm = (ObjTipoMovimiento) (tm.get("" + tipoMovimiento));
                movimiento = otm.getTipoMovimiento();
                if(objMovimiento.getMonto() != 0){
                            %>
                            <tr>
                                <td bgcolor="#C9E0ED" class="lista" colspan="2" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%></td>
                                <td bgcolor="#C9E0ED" class="lista"><%=movimiento%></td>
                                <%if((objMovimiento.getSigno()).equals("-")){%>
                                    <td bgcolor="#C9E0ED" class="lista"></td>
                                    <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFormato.formatoNumero(objMovimiento.getMonto())%></td>
                                    <%}else{%>
                                    <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFormato.formatoNumero(objMovimiento.getMonto())%></td>
                                    <td bgcolor="#C9E0ED" class="lista"></td>
                                <%}%>
                                <td bgcolor="#C9E0ED" class="lista"><%=HerramientasFormato.formatoNumero(objMovimiento.getSaldo()+saldoAnterior)%></td>
                            </tr>
                            <%
            }}%>
                        </table>
                    </form>
                    </CENTER>
                    <BR>
                   <table CELLSPACING="5" CELLPADDING="1" BORDER="0" WIDTH="95%" class="lista">
                        <tr>
                            <td width="91%" colspan="5" ><div align="right"><b>Saldo</b></div></td>
                            <%if (totalFondo < 0) {%>
                            <td width="9%" align="center" BGCOLOR="#C9E0ED"><font color="#FF0000"><b><%=HerramientasFormato.formatoNumero(totalFondo)%></b></font></td>
                            <%} else {%>
                            <td width="9%" align="center" BGCOLOR="#C9E0ED"><b><%=HerramientasFormato.formatoNumero(totalFondo)%></b></td>
                            <%}%>
                        </tr>
                        <tr>
                            <td colspan="5">&nbsp;</td>
                        </tr>
                    </table>
                </TD>
            </TR>
        </TABLE>
    </body>
</html>
