<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    
    String plan = "";
    long fechaInicioL = 0, fechaFinL = 0; 
    
    sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    
    if(request.getParameter("plan")!=null)plan = request.getParameter("plan");
    else plan = (String)session.getAttribute("plan");
    
        ObjGrupo objGrupo = null;
        if(request.getParameter("idGrupo")!=null){
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
        }else{
            objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
        }

        long fechaUltimoMovimiento = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);

        fechaInicioL = sis.neg.HerramientasFecha.obtenFinDia(fechaUltimoMovimiento);
        fechaFinL = (sis.neg.HerramientasFecha.obtenUltimoDiaMes(new java.util.Date( fechaUltimoMovimiento))).getTime();


        if((request.getParameter("fechaInicioL")) != null){
           fechaInicioL = sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaInicioL")));
        }
        
        if((request.getParameter("fechaFinL")) != null){
           fechaFinL = sis.neg.HerramientasFecha.obtenInicioDia(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaFinL")));
        }
        
        Vector prestamosActuales = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().getDescuentosProximoPagoTV(objGrupo.getIdGrupo(), fechaInicioL);
        
        Hashtable clasificacionParticipante = ejbParticipantes.traeDatClasificacionParticipante(objGrupo);
        
        StringBuffer url = request.getRequestURL();
        url.delete(url.lastIndexOf("/"),url.length());
        url.delete(url.lastIndexOf("/"),url.length());
        String imagenesurl = url + "/imagenes/";
        imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");
       
        String color="";
        
        sis.ejb.EjbParametrosRemote eparamr         = new sis.ejb.AccesoEJB().inicializaEjbParametros();
        sis.ejb.EjbInteresesRemote eInteres         = new sis.ejb.AccesoEJB().inicializaEjbIntereses();
        sis.ejb.EjbMovimientosRemote eMovimientos   = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        
        sis.neg.NegPrestamos negPrestamos = new sis.neg.NegPrestamos();
        
        Hashtable parametros    = eparamr.obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        double tasaParaAplicarEmpresa  = Double.parseDouble((String)parametros.get("8"));
        double tasaParaAplicarPublicacion  = 0;
        double tasaParaAplicarEmpleado = 0, tasaDiariaEmpleado = 0;
        double tasaDiariaParametroEmpresa       = 0, tasaDiariaCalculo = 0;
        double interesAnualizado = 0;
        double diasPorAnio = Double.parseDouble((String)parametros.get("181"));
        
        try{
            double[] valores = new sis.ejb.AccesoEJB().inicializaEjbIndices().obtenUltimosIndices();
            interesAnualizado = valores[sis.neg.NegConstantes.INDICES_VALORES.TIIE.getValor()];
            tasaParaAplicarEmpresa += interesAnualizado;
            tasaDiariaParametroEmpresa = (tasaParaAplicarEmpresa/100) / diasPorAnio;
        }catch(Exception e){

        }
        
        int numDiasIntereses = sis.neg.HerramientasFecha.diferenciaDeDiasEfectivos(fechaInicioL,fechaFinL) ;
        
        //Se obtienen las Tasas variables de todos los empleados en los que se les registro por archivo
        Hashtable htInformacionParticipantes = ejbParticipantes.traeInformacionParticipantePorGrupo(objGrupo.getIdGrupo());
        
        String descarga = request.getParameter("descarga");
        String nomina = "";
        
        // Que periodo sigue con respecto a la fecha
        // Generar el reporte solo en las fechas
        
        if("xls".equals(request.getParameter("descarga"))){
            response.setContentType("application/vnd.ms-excel");
            response.setHeader("Content-Disposition","attachment; filename=\"reporteDescuentos.xls\"");
        }else{
            response.setContentType("text/html");
        }

%>
<head>
<script src="../popcalendar.js" ></script>
<script type="text/javascript">
    
    function descargaReporte(idGrupo,plan,fechaInicioL,fechaFinL,type){
                
        if(type=="pdf"){
            javascript:window.open('/sistemaFondos/operacionReportes/reporteDescuentosTV.jsp?idGrupo='+idGrupo+'&plan='+plan+'&fechaInicioL='+fechaInicioL+'&fechaFinL='+fechaFinL+'&descarga=pdf',"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        }

        
    }
</script>

    <title>ReporteDescuentos</title>
    <style type="text/css">
        P  {
            font-size : 10px;
            font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
            color : black;
            line-height : 11px;
        }
        .Subseccion {
            font-size : 10px;
            font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
            color: #FFFFFF;
            padding: 3px;
        }
        .lista {
            font-size : 10px;
            font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
            color: #1369A2;
            padding: 3px;
        }
    </style>
</head>
<CENTER>
<BR>
<form name="reporteDescuentos" action="" method="POST">
<%if(null == descarga){%>
<p>
	Fecha inicio
    <INPUT size="10" value="<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaInicioL)%>" name="fechaInicioL" readonly="readonly" id="fechaInicioL">
	<SCRIPT> <!--
            if(!document.layers){
                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaInicioL,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
            }//-->
	</SCRIPT>
        Fecha fin
    <INPUT size="10" value="<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaFinL)%>" name="fechaFinL" readonly="readonly" id="fechaFinL">
	<SCRIPT> <!--
            if(!document.layers){
                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaFinL,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
            }//-->
	</SCRIPT>
</p><input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar"><div align="right"> <A CLASS="lista" HREF="#" onClick="javascript:descargaReporte('<%=objGrupo.getIdGrupo()%>','<%=plan%>','<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaInicioL)%>','<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaFinL)%>','pdf');return false">&nbsp;Generar PDF&nbsp;<img alt="PDF" src="../imagenes/pdf2.gif" border="0" /></A></div>
<%}else{%>
<p>
    Fecha inicio : <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaInicioL)%> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Fecha inicio : <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaFinL)%><br>
Fecha de generación: <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(new Date().getTime())%>
</p>
<%}%>
</form>
<TABLE BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DESCUENTOS - <%=objGrupo.getNombre() %></B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" >
                    <TR>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">#</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Folio</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">N&oacute;mina</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tasa</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">TIIE</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Total</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha Aplicacion</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo insoluto</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Capital</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Interés Nómina</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Trabajador</TD>
			<!--<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Actual Quincenal</TD>-->
                    </TR>
                    <TR>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" colspan="14">Dias a Calcular : <%=numDiasIntereses%></TD>
                    </TR>
                    <%
                    
                    double interesesPorNomina = 0, saldoInsoluto= 0, pagoCapital = 0;
                    double saldoInsolutoTotal = 0, pagoCapitalTotal = 0, interesesPorNominaTotal = 0;
                    int pagoActual = 0;
                    color="bgcolor=\"#C9E0ED\"";
                    
                    boolean prestamoIrregular = false;
                    int consecutivo = 0;
                    double numeroDePagos = 0;
                        
                        for(int i=0; i<prestamosActuales.size(); i++){
                            
                            String tipoNomina = (String)parametros.get("5");
                            
                            prestamoIrregular = false;
                        
                            interesesPorNomina = 0;
                            saldoInsoluto = 0;
                            pagoCapital = 0;
                        
                            ObjInformacionPrestamo oip  = (ObjInformacionPrestamo)prestamosActuales.get(i);
                            ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
                            
                            
                            saldoInsoluto   = oip.getMonto() - eMovimientos.getTotalMovimientoPrestamos(oip.getIdParticipante(), objGrupo.getIdGrupo(), oip.getId(),1018);
                            
                            
                            try{
                                numeroDePagos = Integer.parseInt(oip.getNumeroDePagos());
                            }catch(Exception e){
                                numeroDePagos = 1;
                            }
                            
                            
                         
                                    
                            pagoCapital         = oip.getMonto()/numeroDePagos;
                            
                            
                            sis.dat.DatClasificacionParticipante datClasificacionParticipante = (DatClasificacionParticipante)clasificacionParticipante.get(""+oip.getIdParticipante());
                            
                            if(datClasificacionParticipante != null){
                                //Como estan definidos pagos mensuales, si se tiene nomina quincenal, se multiplica los pagos por 2
                                if(datClasificacionParticipante.getTipoNomina()  == 2){
                                    pagoCapital *=2;
                                    nomina = "Quincenal";
                                }else if(datClasificacionParticipante.getTipoNomina()  == 1){ //si se tiene nomina semanal, se multiplica los pagos por 4
                                    pagoCapital *=4;
                                    nomina = "Semanal";
                                }else if(tipoNomina.equals("Semanal")){//semanal
                                    pagoCapital *=4;
                                    nomina = "Semanal";
                                }else if(tipoNomina.equals("Quincenal")){//Quincenal
                                    pagoCapital *=2;
                                    nomina = "Quincenal";
                                }
                            }
                            
                            
                            
                                tasaParaAplicarEmpleado = Double.parseDouble(oip.getTasa());
                                tasaDiariaCalculo = ((tasaParaAplicarEmpleado+interesAnualizado)/100) / diasPorAnio;

                                
                            if(saldoInsoluto > 0){
                                interesesPorNomina  = saldoInsoluto * tasaDiariaCalculo * numDiasIntereses;
                            }
                            
                            if( Math.abs(saldoInsoluto) > 0.01){
                        
                                saldoInsolutoTotal += saldoInsoluto;
                                pagoCapitalTotal += pagoCapital;
                                interesesPorNominaTotal += interesesPorNomina;
                                consecutivo++;
                    %>
                    <TR>
                        <TD <%=color%> CLASS="lista" align="center"><%=consecutivo%></TD>
                        <TD <%=color%> CLASS="lista" align="center"><%=oip.getId()%></TD>
                        <TD <%=color%> CLASS="lista" align="center"><%=oip.getFolio()%></TD>
                        <TD <%=color%> CLASS="lista" align="left"><%=oip.getClaveParticipante()%></TD>
			<TD <%=color%> CLASS="lista" align="left"><%=oip.getNombreParticipante()%></TD>
                        <TD <%=color%> CLASS="lista" align="left"><%=nomina%></TD>
                        <TD <%=color%> CLASS="lista" align="left"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaParaAplicarEmpleado)%></TD>
                        <TD <%=color%> CLASS="lista" align="left"><%=sis.neg.HerramientasFormato.formatoNumeroS$(interesAnualizado)%></TD>
                        <TD <%=color%> CLASS="lista" align="left"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaParaAplicarEmpleado+interesAnualizado)%></TD>
                        <TD <%=color%> CLASS="lista" align="center"><%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(oip.getFechaAplicacion()) %></TD>
                                                                    <!--Saldo insoluto-->

                        <TD <%=color%> CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(saldoInsoluto)%></TD>
                        
                        <!--Pago Capital-->
			<TD <%=color%> CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(pagoCapital)%></TD>
                                                                    <!--Pago Interes nomina-->
                                                                    
                                          
			<TD <%=color%> CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(interesesPorNomina)%></TD>
                        
			<TD <%=color%> CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(pagoCapital+interesesPorNomina)%></TD>
                                                                    <!--Pago Actual-->


                    </TR>
                    <%}}%>
                    <TR>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" colspan="10" align="center">TOTALES</TD>
                                                                    <!--Saldo insoluto-->
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(saldoInsolutoTotal)%></TD>
                                                                    <!--Pago Capital-->
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(pagoCapitalTotal)%></TD>
                                                                    <!--Pago Interes nomina-->
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(interesesPorNominaTotal)%></TD>
                                                                    <!--Total intereses-->
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(pagoCapitalTotal+interesesPorNominaTotal)%></TD>
                                                                    <!--Pago Actual-->

                    </TR>
                </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>