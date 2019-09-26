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
<title>Detalle de Movimientos</title>
<%if(request.getParameter("descarga")==null){%>
<link rel="stylesheet" href="../general.css">
<%}else{%>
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
    
    String TD_BLANCO="<td>&nbsp;</td>";

    ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
    if(request.getParameter("idGrupo")!=null){
        objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
    }

    int idUsuario = 0;
    if(request.getParameter("idUsuario") != null)
    idUsuario = Integer.parseInt(request.getParameter("idUsuario"));

    String plan = "";

    if(session.getAttribute("plan") != null){
        plan = (String) session.getAttribute("plan");
    }else{
        plan = (String) request.getParameter("plan");
    }

    long hi=new Date().getTime();
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");
    int tipoMovimiento;

    sis.ejb.EjbParametrosRemote epar = new sis.ejb.AccesoEJB().inicializaEjbParametros();
    
    Hashtable parametros		= epar.obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    long parametroFechaFinDia=HerramientasFecha.convierteCadenaALong((String)parametros.get("92"));
    long fechaSeleccionada =parametroFechaFinDia;
    long fechaSeleccionadaCalendario=new Date(fechaSeleccionada).getTime();
    long fechaSeleccionada2 =fechaSeleccionada;

    ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");

    double cuentaVirtual = 0;
    double interesesPorRepartirAlFinalDeFondo = 0;
    double premioAlAhorro = 0;
    double totalFondo = 0;

    EjbMovimientosRemote ejbMovimientos = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

    String fechaEnCalendario = request.getParameter("fechaSeleccionada");
    String fechaEnCalendario2 = request.getParameter("fechaSeleccionada2");

    if (fechaEnCalendario != null && fechaEnCalendario2 != null) {
            fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
            fechaSeleccionada2 = HerramientasFecha.convierteCadenaALong(fechaEnCalendario2);
    }

    Vector tipoDeMovimientos = (Vector)ejbMovimientos.obtieneTipoDeMovimientos(objGrupo.getIdGrupo(),plan);
    
    StringBuffer url = request.getRequestURL();
    url.delete(url.lastIndexOf("/"),url.length());
    url.delete(url.lastIndexOf("/"),url.length());
    String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);
    ResourceBundle texto    = ResourceBundle.getBundle("sis.pro.rutas");
    String dirInterno       = texto.getString("dirInterno");
    Hashtable nombresImagenes = epar.obtenerNombresImagenes();


    ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
    Vector movimientos = new Vector();
    double saldoAnterior = 0;

    String patronClasificacion = "";
    if(null != session.getAttribute("PatronClasificacion")){
        patronClasificacion = (String)session.getAttribute("PatronClasificacion");
    }else if(null != request.getParameter("PatronClasificacion")){
        patronClasificacion = (String)request.getParameter("PatronClasificacion");
    }

    if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION | !patronClasificacion.equals("")){
        objSaldosMovimientosFA=ejbMovimientos.obtenSaldosGrupoPorPeriodoFATodosSeg(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaSeleccionada),HerramientasFecha.obtenFinDia(fechaSeleccionada2),tipoDeMovimientos,patronClasificacion);
        movimientos = new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosCliente().obtenMovimientosParticipanteSeg(objGrupo.getIdGrupo(), HerramientasFecha.obtenInicioDia(fechaSeleccionada),HerramientasFecha.obtenFinDia(fechaSeleccionada2),plan,patronClasificacion);
        saldoAnterior = ejbMovimientos.obtenTotalGrupoFAFechaDefinidaModClasificacion(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaSeleccionada)-1,(String) session.getAttribute("plan"),patronClasificacion);
        totalFondo = (new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenSaldosGrupoPorPeriodoFAActivosSegReporte(objGrupo.getIdGrupo(),0,fechaSeleccionada2,patronClasificacion)).getSaldo();
    }else{
        objSaldosMovimientosFA=ejbMovimientos.obtenSaldosGrupoPorPeriodoFATodos(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaSeleccionada),HerramientasFecha.obtenFinDia(fechaSeleccionada2),tipoDeMovimientos);
        totalFondo = ejbMovimientos.obtenTotalGrupoFA(objGrupo.getIdGrupo());
        movimientos = new sis.ejb.AccesoEJB().inicializaEjbReporteMovimientosCliente().obtenMovimientosParticipante(objGrupo.getIdGrupo(), HerramientasFecha.obtenInicioDia(fechaSeleccionada),HerramientasFecha.obtenFinDia(fechaSeleccionada2),plan);
        saldoAnterior = ejbMovimientos.obtenTotalGrupoFAFechaDefinidaMod(objGrupo.getIdGrupo(),HerramientasFecha.obtenInicioDia(fechaSeleccionada)-1,(String) session.getAttribute("plan"));
    }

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
            }
        }
    
        String valoresReporte  = (String)parametros.get("11");
        double totalIngresos = 0, totalEgresos = 0;
        
        Hashtable etiquetasC = new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtenerEtiquetaPatronSegmentacionSinTitulo(objGrupo.getIdGrupo(), objUsuario.getIdUsuario());
        String etiqueta1 = (String)etiquetasC.get("1");
        String etiqueta2 = (String)etiquetasC.get("2");
    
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
</TABLE>
    
    <table width="100%">
    <tr>
        <td width="70%" valign="top">
            <table align="center" border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="96%" id="AutoNumber2">
          <tr>
          <td width="100%">
        <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="96%" id="AutoNumber1">
          <tr>
            <td width="25%" CLASS="lista"><%=etiqueta1%></td>
            <td width="20%" CLASS="lista"></td>
            <td width="10%">&nbsp;</td>
            <td width="25%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha de inicio - <%=planAMostrarRecuadro%>:</td>
            <td width="20%" CLASS="lista" align="right"><%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String)parametros.get("3")))%></td>
          </tr>
          <tr>
            <td width="25%" CLASS="lista"><%=etiqueta2%></td>
            <td width="20%" CLASS="lista"></td>
            <td width="10%">&nbsp;</td>
            <td width="25%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha de fin - <%=planAMostrarRecuadro%>:</td>
            <td width="20%" CLASS="lista" align="right"><%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String)parametros.get("2")))%></td>
          </tr>
          <tr>
            <td width="25%" CLASS="lista"></td>
            <td width="20%" CLASS="lista"></td>
            <td width="10%">&nbsp;</td>
            <td width="25%" CLASS="Subseccion" BGCOLOR="#0089CF">Estatus:</td>
            <td width="20%" CLASS="lista" align="right"><%=estatus%></td>
          </tr>
        </table>
          </td>
          </tr>
        </table>

        </td>
    </tr>
</table>    
    
          <table width="400px" align="center">
                <form name="reporteDeMovimientosFA" action="pagDetalleMovimientosFA.jsp?plan=<%=plan%>&idUsuario=<%=idUsuario%>" method="POST">    
                    <input type="hidden" name="idGrupo" value="<%=objGrupo.getIdGrupo()%>" />
                    <% if(request.getParameter("descarga")==null){ %>
                <TR>
                    
                    <td  CLASS="lista" align="center" colspan="2">Inicio:
                        <span class="lista">
                        <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada" id="fechaSeleccionada" readonly="readonly" />
			<script type="text/javascript"> <!--
                            if (!document.layers) {
                                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionada\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                            }//-->
			</script>
                        </span>
                    </td>
                    
                    <TD CLASS="lista" align="center">Fin:
                        <span class="lista">
                        <INPUT size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>" name="fechaSeleccionada2" id="fechaSeleccionada2" readonly="readonly">
			<SCRIPT type="text/javascript"> <!--
                            if (!document.layers) {
                                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionada2\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                            }//-->
			</SCRIPT>
                        </span>
                    </TD>
                    <TD width="10%" class="texto" align="left">
                        <input type="image" src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit">
                    </TD>
		</TR>
            <%}else{%>
		<TR>
                    <td CLASS="lista" align="center">
                        Inicio: <%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>
                    </td>
                    <TD CLASS="lista" align="center">
                        Fin: <%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>
                    </TD>
                    <TD colspan="2" class="texto" align="left">
                        &nbsp;
                    </TD>
		</TR>
            <%}%>
                        </form>
          </table>
            
                                    <%@ include file="../operacionReportes/pagRecuadroDetalleMovimientos.jsp" %> 
            <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>

            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
      

            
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
            while(valoresReporte.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) valoresReporte+="0";

            //Se hará una consulta previa para saber que tipos de movimientos tiene activo un grupo y reducir el número de consultas
            String tipoArchivoAportacion = (String)parametros.get("59");

            if(plan.equals("3")||plan.equals("4")){
                tm= new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento("1");
            }else tm= new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento(plan);

            for(int i = 0; i < movimientos.size(); i++){
                String movimiento = "";
		ObjMovimiento objMovimiento = new ObjMovimiento();
		objMovimiento = (ObjMovimiento) movimientos.elementAt(i);
		tipoMovimiento = objMovimiento.getTipo();
		ObjTipoMovimiento otm=(ObjTipoMovimiento)(tm.get(""+tipoMovimiento));
		movimiento=otm.getTipoMovimiento();
                if(objMovimiento.getMonto()!=0){
                    
                    fechaAplicacion = objMovimiento.getFechaAplicacion();
                                
                    if(fechaAplicacion == 0){
                        fechaAplicacionMostrar = "-";
                    }else{
                        fechaAplicacionMostrar = HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFechaAplicacion()));
                    }
                    
                if((plan.equals("3") & tipoArchivoAportacion.equals("3"))|plan.equals("4")){
                  Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

                  movimiento=movimiento.replaceAll(" de la Empresa",(String)parametrosEtiquetas.get("1001"));
                  movimiento=movimiento.replaceAll(" del Empleado",(String)parametrosEtiquetas.get("1002"));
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
                    <td bgcolor="#C9E0ED" class="lista" align="center"><%=movimiento%></td>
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
                <%if(objMovimiento.getSaldo()<0){%>
                    <td bgcolor="#C9E0ED" class="lista" align="right"><font color="#FF0000"><%=df.format(objMovimiento.getSaldo()+saldoAnterior)%></font></td>
                <%}else{%>
                    <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getSaldo()+saldoAnterior)%></td>
                </tr>
                <%}
		}else{%>
                <tr>
                    <td bgcolor="#C9E0ED" class="lista" align="center"><%=fechaAplicacionMostrar%></td>
                    <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objMovimiento.getFecha()))%></td>
                    <td bgcolor="#C9E0ED" class="lista" align="center"><%=movimiento%></td>
                    <%if(objMovimiento.getSigno().equals("+")) {
                        totalIngresos += objMovimiento.getMonto();
                    %>
                        <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getMonto())%></td>
                        <td bgcolor="#C9E0ED" class="lista"></td>
                    <%} else if(objMovimiento.getSigno().equals("-")) {
                            totalEgresos += objMovimiento.getMonto();
                    %>
                        <td bgcolor="#C9E0ED" class="lista"></td>
                        <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getMonto())%></td>
                    <%}%>
                    <td bgcolor="#C9E0ED" class="lista" align="right"><%=df.format(objMovimiento.getSaldo())%></td>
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

            <CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</body>
</html>