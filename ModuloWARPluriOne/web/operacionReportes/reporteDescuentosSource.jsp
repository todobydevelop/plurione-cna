<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    
    String plan = "";
    if(request.getParameter("plan")!=null)plan = request.getParameter("plan");
    else plan = (String)session.getAttribute("plan");
    
        ObjGrupo objGrupo = null;
        if(request.getParameter("idGrupo")!=null){
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
        }else{
            objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
        }

       long fechaActual    = sis.neg.HerramientasFecha.obtenFinDia(new Date().getTime());


        if((request.getParameter("fechaSeleccionada")) != null){
           fechaActual = sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaSeleccionada")));
        }
        
        sis.ejb.EjbParametrosRemote eparamr         = new sis.ejb.AccesoEJB().inicializaEjbParametros();
        sis.ejb.EjbInteresesRemote eInteres         = new sis.ejb.AccesoEJB().inicializaEjbIntereses();
        sis.ejb.EjbMovimientosRemote eMovimientos   = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        
        sis.neg.NegPrestamos negPrestamos = new sis.neg.NegPrestamos();
        
        Hashtable parametros    = eparamr.obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        String periodicidad     = (String)parametros.get("69");
        double tasaParaAplicar  = Double.parseDouble((String)parametros.get("8"));
        double tasaDiaria       = eInteres.obtenerTasaDiaria(periodicidad,tasaParaAplicar,Double.parseDouble((String)parametros.get("181")));

    //Obteniendo las fechas de Mancera de los parámetros
    String fechaInicialMancera = (String)parametros.get("268");
    String fechasQuincenalesMancera = (String)parametros.get("269");
    ObjFechasMancera objFechasMancera = new ObjFechasMancera();
    objFechasMancera.setFechas(fechaInicialMancera, fechasQuincenalesMancera);
    
        fechaActual = new sis.neg.NegPrestamos().siguienteQuicenaManceraReporte(fechaActual,objFechasMancera);


        Vector prestamosActuales = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().getDescuentosProximoPago(objGrupo.getIdGrupo(), fechaActual);

        StringBuffer url = request.getRequestURL();
        url.delete(url.lastIndexOf("/"),url.length());
        url.delete(url.lastIndexOf("/"),url.length());
        String imagenesurl = url + "/imagenes/";
        imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");
       
        String color="";
        int numDiasIntereses = new sis.neg.NegPrestamos().numeroDeDiasParaIntereses(fechaActual,objFechasMancera);
        
        String descarga = request.getParameter("descarga");
        
                if("xls".equals(request.getParameter("descarga"))){
            response.setContentType("application/vnd.ms-excel");
            response.setHeader("Content-Disposition","attachment; filename=\"reporteDescuentos.xls\"");
        }else{
            response.setContentType("text/html");
        }
        // Que periodo sigue con respecto a la fecha
        // Generar el reporte solo en las fechas
%>
<head>
<script src="../popcalendar.js" ></script>
<script type="text/javascript">
    
    function descargaReporte(idGrupo,plan,fechaActual,type){
                
        if(type=="pdf"){
            javascript:window.open('/sistemaFondos/operacionReportes/reporteDescuentos.jsp?idGrupo='+idGrupo+'&plan='+plan+'&fechaSeleccionada='+fechaActual+'&descarga=pdf',"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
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
	Fecha a generar
    <INPUT size="10" value="<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaActual)%>" name="fechaSeleccionada" readonly="readonly" id="fechaActual">
	<SCRIPT> <!--
            if(!document.layers){
                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
            }//-->
	</SCRIPT>
</p><input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar"><div align="right"> <A CLASS="lista" HREF="#" onClick="javascript:descargaReporte('<%=objGrupo.getIdGrupo()%>','<%=plan%>','<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaActual)%>','pdf');return false">&nbsp;Generar PDF&nbsp;<img alt="PDF" src="../imagenes/pdf2.gif" border="0" /></A></div>
<%}else{%>
<p>
Fecha de generación: <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaActual)%>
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
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha Aplicacion</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo insoluto</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Capital</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Interés Nómina</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Interés Liquidación</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Total Intereses</TD>
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Actual Quincenal</TD>
                    </TR>
                    <TR>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" colspan="12">Dias a Calcular : <%=numDiasIntereses%></TD>
                    </TR>
                    <TR>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" colspan="12">Quincena a mostrar : <%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaActual)%></TD>
                    </TR>
                    <%
                    
                    double interesesPorNomina = 0, interesesPorLiquidacion = 0, saldoInsoluto= 0, pagoCapital = 0;
                    double saldoInsolutoTotal = 0, pagoCapitalTotal = 0, interesesPorNominaTotal = 0, interesesPorLiquidacionTotal = 0;
                    int pagoActual = 0;
                    color="bgcolor=\"#C9E0ED\"";
                    
                    boolean prestamoIrregular = false;
                    int consecutivo = 0;
                        
                        for(int i=0; i<prestamosActuales.size(); i++){
                            
                            prestamoIrregular = false;
                        
                            interesesPorNomina = 0;
                            interesesPorLiquidacion = 0;
                            saldoInsoluto = 0;
                            pagoCapital = 0;
                        
                            ObjInformacionPrestamo oip = (ObjInformacionPrestamo)prestamosActuales.get(i);
                            ObjPrestamoComplemento objPrestamoComplemento = (ObjPrestamoComplemento)oip.getObjPrestamoComplemento();
                        
                            //if( oip.getFechaAplicacion() >  )
                            //Verifica si se encuentra en el segundo periodo de cobro
                            //if( oip.getFechaAplicacion() > fechas[i]   )
                        
                            //obtiene información a partir de la segunda quincena
                            //cual es la siguiente quincena
                        
                            /*
                            if(oip.getFolio().equals("143")){
                                System.out.println("1 : " + sis.neg.HerramientasFecha.convierteLongACadenaCorta(fechaActual));
                                System.out.println("2 : " + sis.neg.HerramientasFecha.convierteLongACadenaCorta(oip.getFechaAplicacion()));
                                System.out.println("3 : " + sis.neg.HerramientasFecha.convierteLongACadenaCorta(negPrestamos.siguienteQuicenaMancera(oip.getFechaAplicacion())));
                            }
                            */
                            
                            if(fechaActual >= negPrestamos.siguienteQuicenaMancera(oip.getFechaAplicacion(),objFechasMancera)){
                            
                                pagoActual = negPrestamos.getQuincenaPagoActualMancera(negPrestamos.siguienteQuicenaMancera(oip.getFechaAplicacion(),objFechasMancera),fechaActual,objFechasMancera);
                        
                                /*System.out.println("pagoActual : " + pagoActual);*/
                                
                                ObjSaldosMovimientosFA objSaldosMovimientosFA = new ObjSaldosMovimientosFA();
                                
                                if(objPrestamoComplemento.getPorNomina() != 0){
                                    objSaldosMovimientosFA = eMovimientos.obtenSaldosParticipantePorPeriodoFA(oip.getIdParticipante(), objGrupo.getIdGrupo(), 0, fechaActual);
                                }
                                
                                saldoInsoluto       = (objPrestamoComplemento.getPorNomina()) - objSaldosMovimientosFA.prepagoCapital;
                                
                                if(pagoActual<=objPrestamoComplemento.getNumPagosNomina()){
                                    interesesPorNomina  = (objPrestamoComplemento.getPorNomina()-objSaldosMovimientosFA.prepagoCapital) * tasaDiaria * numDiasIntereses;                            
                                    pagoCapital         = objPrestamoComplemento.getPorNomina()/objPrestamoComplemento.getNumPagosNomina();
                                
                                }
                                
                                if(saldoInsoluto != 0){
                                    prestamoIrregular = true;
                                    interesesPorNomina  = (objPrestamoComplemento.getPorNomina()-objSaldosMovimientosFA.prepagoCapital) * tasaDiaria * numDiasIntereses;
                                }
                                
                                interesesPorLiquidacion = objPrestamoComplemento.getPorLiquidacion() * tasaDiaria * numDiasIntereses;
                                
                    if(((interesesPorNomina+interesesPorLiquidacion) > 0.01) | prestamoIrregular){
                        
                        saldoInsolutoTotal += saldoInsoluto;
                        pagoCapitalTotal += pagoCapital;
                        interesesPorNominaTotal += interesesPorNomina;
                        interesesPorLiquidacionTotal += interesesPorLiquidacion;
                        
                        /*
                        if(oip.getClaveParticipante().equals("2598984")){
                            System.out.println("objPrestamoComplemento.getPorNomina() " + objPrestamoComplemento.getPorNomina());
                        }
                        */
                        consecutivo++;     
                    %>
                    <TR>
                        <TD <%=color%> CLASS="lista" align="center"><%=consecutivo%></TD>
                        <TD <%=color%> CLASS="lista" align="center"><%=oip.getId()%></TD>
                        <TD <%=color%> CLASS="lista" align="center"><%=oip.getFolio()%></TD>
                        <TD <%=color%> CLASS="lista" align="left"><%=oip.getClaveParticipante()%></TD>
			<TD <%=color%> CLASS="lista" align="left"><%=oip.getNombreParticipante()%></TD>
                        <TD <%=color%> CLASS="lista" align="center"><%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(oip.getFechaAplicacion()) %></TD>
                                                                    <!--Saldo insoluto-->
                        <%if(objPrestamoComplemento.getPorNomina() == 0){%>                                            
                        <TD <%=color%> CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(0)%></TD>                      
                        <%}else{%>
                        <TD <%=color%> CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(saldoInsoluto)%></TD>
                        <%}%>
                        
                        <!--Pago Capital-->
			<TD <%=color%> CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(pagoCapital)%></TD>
                                                                    <!--Pago Interes nomina-->
                                                                    
                        <%if(objPrestamoComplemento.getPorNomina() == 0){%>                                            
                        <TD <%=color%> CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(0)%></TD>                      
                        <%}else{%>                                            
			<TD <%=color%> CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(interesesPorNomina)%></TD>
                        <%}%>       
                        
                        <!--PagoInteres liquidacion-->
                        <TD <%=color%> CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(interesesPorLiquidacion)%></TD>
                                                                    <!--Total intereses-->
			<TD <%=color%> CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(interesesPorNomina+interesesPorLiquidacion)%></TD>
                                                                    <!--Pago Actual-->

                        <%if(objPrestamoComplemento.getPorNomina() == 0  ){%>
	                <TD <%=color%> CLASS="lista" align="center">Fin de fondo</TD>	
                        <%}else if(pagoActual<=objPrestamoComplemento.getNumPagosNomina()){%>
                        <TD <%=color%> CLASS="lista" align="center"><%=pagoActual%>/<%=objPrestamoComplemento.getNumPagosNomina()%> </TD>	
                        <%}else if(prestamoIrregular){%>
	                <TD <%=color%> CLASS="lista" align="center"><%=pagoActual%>/<%=objPrestamoComplemento.getNumPagosNomina()%></TD>		
                        <%}else{%>
                        <TD <%=color%> CLASS="lista" align="center">Fin de fondo</TD>	
                        <%}%>
                    </TR>
                    <%}}}%>
                    <TR>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" colspan="6" align="center">TOTALES</TD>
                                                                    <!--Saldo insoluto-->
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(saldoInsolutoTotal)%></TD>
                                                                    <!--Pago Capital-->
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(pagoCapitalTotal)%></TD>
                                                                    <!--Pago Interes nomina-->
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(interesesPorNominaTotal)%></TD>
                                                                    <!--PagoInteres liquidacion-->
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(interesesPorLiquidacionTotal)%></TD>
                                                                    <!--Total intereses-->
			<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(interesesPorNominaTotal+interesesPorLiquidacionTotal)%></TD>
                                                                    <!--Pago Actual-->

	                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"></TD>		
                    </TR>
                </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>