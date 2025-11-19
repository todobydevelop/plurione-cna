<%@ page contentType="charset=iso-8859-1" language="java" import="sis.ejb.*,sis.obj.*,java.util.*,java.text.*,sis.neg.*" errorPage="" %>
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
<title>Detalle de Movimientos</title>
<%if(request.getParameter("descarga")==null){ %>
    <link rel="stylesheet" href="../general.css">
<%}else{ %>
    <style type="text/css">
        <jsp:include flush="" page="../general.css"></jsp:include>
</style>
<%
}
    char TRUE='1';
    int TOTAL_APORTACIONES=6;
    int TOTAL_INTERESES=7;
    int TOTAL_RECBIDO=27;
    int TOTAL_PRESTAMOS=25;
    int TOTAL_COMISION=35;
    int TOTAL_RETIROS=16;

    ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
    ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");

    if(objGrupo!=null&&objUsuario!=null){
	long hi=new Date().getTime();
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");
        
        sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        sis.ejb.EjbParametrosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParametros();
        sis.ejb.EjbCuentasRemote ecr = new sis.ejb.AccesoEJB().inicializaEjbCuentas();
        sis.ejb.EjbReporteMovimientosClienteRemote ermc = new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosCliente();
        sis.ejb.EjbTipoMovimientosRemote etm = new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos();
        
        StringBuffer url = request.getRequestURL();
        url.delete(url.lastIndexOf("/"),url.length());
        url.delete(url.lastIndexOf("/"),url.length());
        String imagenesurl = url + "/imagenes/";
        imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);
        ResourceBundle texto    = ResourceBundle.getBundle("sis.pro.rutas");
        String dirInterno       = texto.getString("dirInterno");
        Hashtable nombresImagenes = epr.obtenerNombresImagenes();
        
	int tipoMovimiento;
	long fechaSeleccionada = emr.fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
	long fechaSeleccionada2 =fechaSeleccionada;
        fechaSeleccionada = new Date(new Date(fechaSeleccionada).getYear(), 0, 1).getTime();

	Hashtable parametros		= epr.obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        
        Hashtable saldosCuentaEmpresa   = ecr.obtenerSaldosCuentasEmpresa(objGrupo.getIdGrupo());
        

	String fechaEnCalendario = request.getParameter("fechaSeleccionada");
	String fechaEnCalendario2 = request.getParameter("fechaSeleccionada2");

	if(fechaEnCalendario != null && fechaEnCalendario2 != null){
            fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
            fechaSeleccionada2 = HerramientasFecha.convierteCadenaALong(fechaEnCalendario2);
	}

        String patronClasificacion = "";
        if(null != session.getAttribute("PatronClasificacion")){
            patronClasificacion = (String)session.getAttribute("PatronClasificacion");
        }else if(null != request.getParameter("patronClasificacion")){
            patronClasificacion = (String)request.getParameter("patronClasificacion");
        }
        
        Vector tipoDeMovimientos = (Vector)emr.obtieneTipoDeMovimientos(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"));
        ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
        double saldoAnterior = 0, totalFondo = 0;
        Vector movimientos = new Vector();
        
        /*------------------------------------------------------------------------*/
        if(!patronClasificacion.equals("")){
            objSaldosMovimientosFA = emr.obtenSaldosGrupoPorPeriodoFATodosSeg(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaSeleccionada),HerramientasFecha.obtenFinDia(fechaSeleccionada2),tipoDeMovimientos,patronClasificacion);
            movimientos = ermc.obtenMovimientosParticipanteSeg(objGrupo.getIdGrupo(), HerramientasFecha.obtenInicioDia(fechaSeleccionada),HerramientasFecha.obtenFinDia(fechaSeleccionada2),(String) session.getAttribute("plan"),patronClasificacion);
            saldoAnterior = emr.obtenTotalGrupoFAFechaDefinidaModClasificacion(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaSeleccionada)-1,(String) session.getAttribute("plan"),patronClasificacion);
            totalFondo = (new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivosSegReporte(objGrupo.getIdGrupo(),0,fechaSeleccionada2,patronClasificacion)).getSaldo();
        }else{
            objSaldosMovimientosFA = emr.obtenSaldosGrupoPorPeriodoFATodos(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaSeleccionada),HerramientasFecha.obtenFinDia(fechaSeleccionada2),tipoDeMovimientos);
            totalFondo = emr.obtenTotalGrupoFAFechaDefinidaMod(objGrupo.getIdGrupo(),fechaSeleccionada2,(String) session.getAttribute("plan"));
            movimientos = ermc.obtenMovimientosParticipante(objGrupo.getIdGrupo(), HerramientasFecha.obtenInicioDia(fechaSeleccionada),HerramientasFecha.obtenFinDia(fechaSeleccionada2),(String) session.getAttribute("plan"));
            saldoAnterior = emr.obtenTotalGrupoFAFechaDefinidaMod(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaSeleccionada)-1,(String) session.getAttribute("plan"));
        }
        /*------------------------------------------------------------------------*/

        Hashtable parametrosEtiquetas = null;
        long fechaAplicacion = 0;
        String fechaAplicacionMostrar = "";
        
        String planAMostrar = "";
        String planAMostrarRecuadro = "";
        String estatus = "";
        
        if(((String)parametros.get("163")).equals("No")){
            estatus = "Activa";
        }else{
            estatus = "Liquidada";
        }
        
        if(null != parametros.get("99")){
            planAMostrar = ((String)parametros.get("99")).toUpperCase();
            planAMostrarRecuadro = (String)parametros.get("99");
        }else{
            if(((String) session.getAttribute("plan")).equals("1")){
                planAMostrar = "FONDO DE AHORRO";
                planAMostrarRecuadro = "Fondo de Ahorro";
            }else if(((String) session.getAttribute("plan")).equals("3")){
                planAMostrar = "CAJA DE AHORRO";
                planAMostrarRecuadro = "Caja de Ahorro";
            }else if(((String) session.getAttribute("plan")).equals("2")){
                planAMostrar = "PENSIONES";
                planAMostrarRecuadro = "Pensiones";
            }else if(((String) session.getAttribute("plan")).equals("4")){
                planAMostrar = "PLAN EDUCACIONAL";
                planAMostrarRecuadro = "Plan Educacional";
            }
        }
        
        String valoresReporte  = (String)parametros.get("11");
        double totalIngresos = 0, totalEgresos = 0;
        
        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
        
        String etiqueta1 = request.getParameter("etiqueta1");
        String etiqueta2 = request.getParameter("etiqueta2");
%>
<script src="../popcalendar.js"></script>
</head>
<body>
<TABLE width="100%">
    <TR>
        <TD  height="130">
            <IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>" alt="">
	</TD>
	<TD align="right" ><IMG src=<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%> alt=""></TD>
    </TR>
    <TR>
    <TR>
        <TD align="center" colspan="2"><b><%=planAMostrar%> <%=objGrupo.getNombre()%></b></TD>
    </TR>
    <TR><TD colspan="2">&nbsp;</TD></TR>
    <TR>
        <TD align="center" colspan="2"><b>DETALLE DE MOVIMIENTOS</b></TD>
    </TR>
    <TR><TD colspan="2">&nbsp;</TD></TR>
</TABLE>
    <table width="100%">
    <tr>
        <td width="70%" valign="top">
        <table align="center" border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="96%" id="AutoNumber2">
          <tr>
          <td width="100%">
        <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="96%" id="AutoNumber1">
          <tr>
            <td width="25%" CLASS="lista"><%if(null != etiqueta1){%><%=etiqueta1%><%}%></td>
            <td width="20%" CLASS="lista"></td>
            <td width="10%">&nbsp;</td>
            <td width="30%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha de inicio - <%=planAMostrarRecuadro%>:</td>
            <td width="15%" CLASS="lista" align="right"><%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String)parametros.get("3")))%></td>
          </tr>
          <tr>
            <td width="25%" CLASS="lista"><%if(null != etiqueta2){%><%=etiqueta2%><%}%></td>
            <td width="20%" CLASS="lista"></td>
            <td width="10%">&nbsp;</td>
            <td width="30%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha de fin - <%=planAMostrarRecuadro%>:</td>
            <td width="15%" CLASS="lista" align="right"><%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String)parametros.get("2")))%></td>
          </tr>
          <tr>
            <td width="25%" CLASS="lista"></td>
            <td width="20%" CLASS="lista"></td>
            <td width="10%">&nbsp;</td>
            <td width="30%" CLASS="Subseccion" BGCOLOR="#0089CF">Estatus:</td>
            <td width="15%" CLASS="lista" align="right"><%=estatus%></td>
          </tr>
        </table>
          </td>
          </tr>
        </table>

        </td>
    </tr>
</table>
    <form name="reporteDeMovimientosFA" action="" method="POST">          
        <table width="500px" align="center">
                    <%if(request.getParameter("descarga")==null){%>
                    <tr>
                        <td class="lista" align="center" colspan="2">Inicio:
                            <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(new Date(fechaSeleccionada).getYear(), 0, 1))%>" name="fechaSeleccionada" readonly="readonly" />
                            <script> <!--
                                if(!document.layers){
                                    document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDeMovimientosFA.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
				}//-->
                            </script>
                        </td>
                        <td class="lista" align="center">Fin:
                            <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>" name="fechaSeleccionada2" readonly="readonly" />
                            <script> <!--
                                if(!document.layers){
                                    document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDeMovimientosFA.fechaSeleccionada2,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
				}//-->
                            </script>                          </td>
                        <td width="10%" class="texto" align="left"><input type="image" src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit" />                          </td>
                    </tr>
                    <%}else{%>
                    <TR>
                        <td CLASS="lista" align="center">
                            Inicio: <%=HerramientasFecha.fechaDiaMesAnio(new Date(new Date(fechaSeleccionada).getYear(), 0, 1))%>
			</td>
			<TD CLASS="lista" align="center">
                            Fin: <%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>
			</TD>
			<TD colspan="2" ="texto" align="left">
                            &nbsp;
			</TD>
                    </TR>
                    <%}%>            
          </table>
    </form>
<%@ include file="../operacionReportes/pagRecuadroDetalleMovimientos.jsp" %>           

    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
                <table cellspacing="2" cellpadding="1" border="0" width="90%">

                    <tr>
                        <td colspan="5" align="right" class="textoAzul">Saldo Anterior </td>
                        <td colspan="1"  align="center" class="home" bgcolor="#C9E0ED" ><%=df.format(saldoAnterior)%></td>
                    </tr>
                    <tr>
                        <td bgcolor="#1369A2" class="Subseccion" align="center" colspan="2">Fecha</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center" rowspan="2">Tipo de Operación</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center" rowspan="2">Ingresos</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center" rowspan="2">Egresos</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center" rowspan="2">Saldo</td>
                    </tr>
                    <tr>
                        <td bgcolor="#1369A2" class="Subseccion" align="center">Operación</td>
                        <td bgcolor="#1369A2" class="Subseccion" align="center">Aplicación</td>
                    </tr>
                    <%

                    Hashtable tm= new Hashtable();
                    String plan=(String) session.getAttribute("plan");
		
                    while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";

                        String tipoArchivoAportacion = (String)parametros.get("59");
                        if(plan.equals("3")||plan.equals("4")){
                            tm= etm.obtenTiposMovimiento("1");
                        }else tm= etm.obtenTiposMovimiento(plan);
                            
                        for(int i=0; i<movimientos.size(); i++){
                                String movimiento = "";
				ObjMovimiento objMovimiento = new ObjMovimiento();
				objMovimiento = (ObjMovimiento) movimientos.elementAt(i);
				tipoMovimiento = objMovimiento.getTipo();
                                
                                fechaAplicacion = objMovimiento.getFechaAplicacion();
                                
                                if(fechaAplicacion == 0){
                                    fechaAplicacionMostrar = "-";
                                }else{
                                    fechaAplicacionMostrar = HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFechaAplicacion()));
                                }
				
                                ObjTipoMovimiento otm=(ObjTipoMovimiento)(tm.get(""+tipoMovimiento));
				movimiento=otm.getTipoMovimiento();
                                
                                if(objMovimiento.getMonto()!=0){
                                    if((plan.equals("3") & tipoArchivoAportacion.equals("3"))|plan.equals("4")){
                                    movimiento=movimiento.replaceAll(" de la Empresa"," " + (String)parametrosEtiquetas.get("1001"));
                                    movimiento=movimiento.replaceAll(" del Empleado"," " + (String)parametrosEtiquetas.get("1002"));
                                    movimiento=movimiento.replaceAll("Voluntaria",(String)parametrosEtiquetas.get("1003"));
                                    movimiento=movimiento.replaceAll("Extraordinaria",(String)parametrosEtiquetas.get("1026"));
                                }
                                if(tipoArchivoAportacion.equals("4")){
                                    movimiento=movimiento.replaceAll(" de la Empresa"," Trabajador");
                                    movimiento=movimiento.replaceAll(" del Empleado"," Sindicato");
                                    movimiento=movimiento.replaceAll("Voluntaria","Gobierno");
                                    movimiento=movimiento.replaceAll("Aportacion Extraordinaria","CAPITALIZABLE EJERCICIOS ANTERIORES");
                                    movimiento=movimiento.replaceAll("Intereses Recibidos por Préstamos","CAPITALIZABLES GOBIERNO FEDERAL: Inicial");
                                    movimiento=movimiento.replaceAll("Interes Recibido por Diferencia en Liquidacion","CAPITALIZABLES GOBIERNO FEDERAL: Aportaciones en Exceso");
                                    movimiento=movimiento.replaceAll("Total recibido","CAPITALIZABLES GOBIERNO FEDERAL: Quincenales (.25SN1)");
                                    movimiento=movimiento.replaceAll("Pago Excedido","CAPITALIZABLES EJERCICIO ACTUAL");
                                    movimiento=movimiento.replaceAll("Intereses Pago Excedido","CAPITALIZABLES GOBIERNO FEDERAL: Total");
                                }
				if(tipoArchivoAportacion.equals("3")||tipoArchivoAportacion.equals("2")){//cuando es monex y monex multiplan
			%>
                        <tr>
                            <td bgcolor="#C9E0ED" class="lista" align="center"><%=fechaAplicacionMostrar%></td>
                            <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%></td>
                            <td bgcolor="#C9E0ED" class="lista"><%=movimiento%></td>
                        <%
                            if((objMovimiento.getSigno()).equals("-")){
                                totalEgresos += objMovimiento.getMonto();
                            %>
                            <td bgcolor="#C9E0ED" class="lista"></td>
                            <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getMonto())%></td>
                            <%}else{
                                totalIngresos += objMovimiento.getMonto();
                            %>
                            <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getMonto())%></td>
                            <td bgcolor="#C9E0ED" class="lista"></td>
                            <%}%>
                          <%
                          if(objMovimiento.getSaldo()<0){%>
                            <td bgcolor="#C9E0ED" class="lista" align="right"><font color="#FF0000"><%=df.format(objMovimiento.getSaldo()+saldoAnterior)%></font></td>
                          <%}else{%>
                            <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getSaldo()+saldoAnterior)%></td>
                        </tr>
                        <%}
                            }else{%>
                        <tr>
                            <td bgcolor="#C9E0ED" class="lista" align="center"><%=fechaAplicacionMostrar%></td>
                            <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%></td>
                            <td bgcolor="#C9E0ED" class="lista"><%=movimiento%></td>
                          <%if(objMovimiento.getSigno().equals("+")) {
                              totalIngresos += objMovimiento.getMonto();
                          %>
                            <td bgcolor="#C9E0ED" align="right" class="lista"><%=df.format(objMovimiento.getMonto())%></td>
                            <td bgcolor="#C9E0ED" class="lista"></td>
                          <%} else if(objMovimiento.getSigno().equals("-")) {
                              totalEgresos += objMovimiento.getMonto();
                          %>
                            <td bgcolor="#C9E0ED" class="lista"></td>
                            <td bgcolor="#C9E0ED" align="right" class="lista"><%=df.format(objMovimiento.getMonto())%></td>
                          <%}%>
                          <td bgcolor="#C9E0ED" align="right" class="lista"><%=df.format(objMovimiento.getSaldo()+saldoAnterior)%></td>
                        </tr>
                        <%}
                        }
			}%>
                        <tr>
                            <td bgcolor="#1369A2" class="Subseccion" align="right" colspan="3">Suma</td>
                            <td bgcolor="#1369A2" class="Subseccion" align="right"><%=df.format(totalIngresos)%></td>
                            <td bgcolor="#1369A2" class="Subseccion" align="right"><%=df.format(totalEgresos)%></td>
                            <td bgcolor="#1369A2" class="Subseccion" align="right"><%=df.format(totalFondo)%></td>
                        </tr>
                      </table>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
<%
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 67, 1, objGrupo.getIdGrupo(), hi, plan);
}else{
    out.print("<script>window.close ();</script>");
}
%>
</body>
</html>