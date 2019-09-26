<%@page contentType="text/html" import="sis.obj.*,sis.dat.*,sis.neg.*,java.util.*,java.text.*,java.sql.SQLException,javax.naming.NamingException,java.rmi.RemoteException" session="true" %>
<%
    sis.ejb.EjbParticipantesRemote epr  = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    sis.ejb.EjbParametrosRemote eparamr = new sis.ejb.AccesoEJB().inicializaEjbParametros();
    sis.ejb.EjbGruposRemote egrupos     = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
    sis.ejb.EjbInteresesRemote eInteres = new sis.ejb.AccesoEJB().inicializaEjbIntereses();

    Hashtable nombresImagenes       = eparamr.obtenerNombresImagenes();
    ResourceBundle t2               = ResourceBundle.getBundle("sis.pro.rutas");
    String dirWeb                   = t2.getString("dirWeb");

    int idGrupo                     = Integer.parseInt((String)request.getParameter("idGrupo"));
    int idParticipante              = Integer.parseInt((String)request.getParameter("idParticipante"));
    long fecha                      = Long.parseLong((String)request.getParameter("fecha"));
    double monto                    = Double.parseDouble((String)request.getParameter("monto"));
    double comision                 = Double.parseDouble((String)request.getParameter("comision"));
    int numeroDePagos               = Integer.parseInt((String)request.getParameter("numeroDePagos"));
    int idPrestamo                  = 0;
    
    if(null != request.getParameter("idPrestamo")){
        idPrestamo = Integer.parseInt((String)request.getParameter("idPrestamo")); 
    }
        
    
    
    double laTasa                   = 0.0;
    
    if(request.getParameter("tasaDePrestamo") != null){
        laTasa = Double.parseDouble((String)request.getParameter("tasaDePrestamo"));
    }


    ObjGrupo objGrupo               = egrupos.buscaGrupo(idGrupo);
    ObjParticipante objParticipante = epr.buscaParticipante(idParticipante);

    Hashtable parametros            = eparamr.obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    DatValCalculadoraUniversal datValCalculadoraUniversal = null;

    if(((String)parametros.get("40")).equals("8")){
            datValCalculadoraUniversal = (DatValCalculadoraUniversal)epr.obtenerValoresCalculadoraUniversal(objParticipante.getIdParticipante());
    }

    double tasaParaAplicar = 0;
    int diasPorAnio = Integer.parseInt((String)parametros.get("181"));
    tasaParaAplicar = Double.parseDouble((String)parametros.get("8"));
    

    double tot1 = 0, tot2 = 0, tot3 = 0, tot4 = 0;
//System.out.println("objParticipante.getIdParticipante(): " + objParticipante.getIdParticipante());
    //Primero se toma por default la periodicidad de la aportacion
    
    String periodicidad = (String)parametros.get("69");
    String periodicidadAportacion = (String)parametros.get("5");
    
    try{
    if(((String)parametros.get("40")).equals("9") | ((String)parametros.get("185")).equals("Si")){ // Límite calculadora por descuentos mensuales o Clasificacion por codigos
        String[] datosClasificacion = objParticipante.getPasswordOriginal().split("\\.");
        if(datosClasificacion[2].equals("1")) {
            periodicidadAportacion = "Semanal";
        } else if(datosClasificacion[2].equals("2")) {
            periodicidadAportacion = "Quincenal";
        } else if(datosClasificacion[2].equals("3")) {
            periodicidadAportacion = "Mensual";
        } else if(datosClasificacion[2].equals("4")) {
            periodicidadAportacion = "Catorcenal";
        }
    }
    }catch(Exception e){
        
    }    
        
    int numeroDias = eInteres.numeroDias(periodicidadAportacion,diasPorAnio);
    if(((String)parametros.get("40")).equals("9")){ // Límite calculadora por descuentos mensuales

        if(periodicidadAportacion.equals("Quincenal")) { //Como se están haciendo pagos por mes, entonces...

            if(idPrestamo != 0){//Se consideraran los pagos quincenales como totales, ya que así ya se registraron (sin la necesidad de  multiplicar por 2)
                numeroDePagos = numeroDePagos;
            }else{
                numeroDePagos = numeroDePagos*2;
            }
        }
        
    }
    
    //Si es este tipo de cobro de interés, entonces tomará la tasa definida por el usuario, no la tasa de las reglas de los préstamos
    if("Tasa fija por préstamo sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))])) {
        tasaParaAplicar = laTasa;
    }
    
    //Se verifica si el participante tiene periodicidad definida

        if(laTasa>0)tasaParaAplicar = laTasa;

    if(datValCalculadoraUniversal != null){
        if(!datValCalculadoraUniversal.getPeriodicidad().equals("")){
            periodicidad = datValCalculadoraUniversal.getPeriodicidad();
        }
        //System.out.println("datValCalculadoraUniversal.getPeriodicidad(): " + datValCalculadoraUniversal.getPeriodicidad());
        if(datValCalculadoraUniversal.getPeriodicidad().equals("Mensual")){
            tasaParaAplicar = laTasa;
        }else{
            tasaParaAplicar = laTasa/2;
        }
    }


    //System.out.println("tasaParaAplicar: " + tasaParaAplicar);

    double tasaDiaria = eInteres.obtenerTasaDiaria(periodicidad,tasaParaAplicar,Double.parseDouble((String)parametros.get("181")));

     //System.out.println("tasaDiaria: " + tasaDiaria);
    double tasaAnual = tasaDiaria*diasPorAnio*100;
        int diferenciaDias = 0;

     //System.out.println("tasaAnual: " + tasaAnual);

    //System.out.println("tasaDiaria1: " + tasaDiaria);
    // System.out.println("periodicidadperiodicidad: " + periodicidad);
    //System.out.println("numeroDias1: " + numeroDias);
    //Datos del cronograma
    //Hashtable infoPagos = (Hashtable)new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(-montoQuincenaTemp, totalPeriodos, tasaDiaria, diasPorAnio,numeroDias);
    /*
    int diferenciaDias = sis.neg.HerramientasFecha.calculaDiferenciaDiasPrimerPago(new java.util.Date(fecha),periodicidadAportacion);
    
    if(diferenciaDias>0){
        numeroDePagos++; //Se agrega un día para evaluar si habrá un pago inicial si la diferencia de días es 
                     //menor a la periodicidad
    } 
    */
    Hashtable cronograma = new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(monto,numeroDePagos,tasaDiaria,diasPorAnio,numeroDias,diferenciaDias);
    Vector periodosCrono = (Vector)cronograma.get("periodosCrono");
    Double totalIntereses = (Double)cronograma.get("totalIntereses");
    int totalDias = 0;
    
    double montoEntregado = monto;
    if(((String)(parametros.get("26"))).equals("Si")){
        montoEntregado -= comision;
    }
    if(((String)(parametros.get("27"))).equals("Si")){
        montoEntregado -= totalIntereses.doubleValue();
    }
    
%>
<link rel="stylesheet" href="../general.css">
<link rel="stylesheet" href="../screen.css">
<BR>
<table width="120%" height="1">
    <TR>
        <TD colspan="3"><IMG src="<%=dirWeb+"plecaSuperior.gif"%>" width="800" height="38" alt=""></TD>
    </TR>
    <TR>
        <TD width="33%"><IMG src="<%=dirWeb+"logoPluri.gif"%>"  alt=""></TD>
	<TD class="Forma" width="33%">&nbsp;</TD>
	<TD width="33%"><IMG src="<%=dirWeb + nombresImagenes.get(""+idGrupo)%>" alt=""></TD>
    </TR>
    <tr>
        <td width="100%" height="1" colspan="3" align="center">
            <p align="center"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3">Tabla de Amortización</font></b></p>
            <font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b><%=objGrupo.getNombre()%></b></font>
            <p></p>
	</td>
    </tr>

<font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">
<table width="100%">
    <tr>
        <td width="70%" valign="top">
        <table border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber2">
          <tr>
          <td width="100%">
        <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha:</td>
            <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(fecha))%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa anual:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaAnual)%>%</td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Id Participante:</td>
            <td width="25%" CLASS="lista"><%=objParticipante.getClave() %></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Capital:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Nombre Participante:</td>
            <td width="25%" CLASS="lista"><%=objParticipante.getNombre()%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Intereses:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(totalIntereses.doubleValue())%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Días del Préstamo:</td>
            <td width="25%" CLASS="lista"><%=(numeroDias*numeroDePagos)%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Comisión:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(comision)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Monto Solicitado:</td>
                <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(monto)%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Adeudo Total:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto+totalIntereses.doubleValue()+comision)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Monto Entregado:</td>
                <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(montoEntregado)%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF"></td>
            <td width="25%" CLASS="lista" align="right"></td>
          </tr>
        </table>
          </td>
          </tr>
        </table>

        </td>
    </tr>
</table>

<BR><BR>
<CENTER>
<TABLE width="100%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">No. Pago</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Capital</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago a Capital</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo insoluto</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Inter&eacute;s del Periodo</TD>                    
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Variable</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Fijo</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">D&iacute;as Calculados</TD>                    
		</TR>
                <%
                Date fechaBase = new java.util.Date(fecha);

                for(int i=0; i<periodosCrono.size(); i++){
                    ObjCronograma objCronograma = (ObjCronograma)periodosCrono.get(i);
                    tot2 += objCronograma.getPagoACapital();
                    tot3 += objCronograma.getInteresesDelPeriodo();
                    tot4 += objCronograma.getSaldoInsoluto();

                    //Date fechaSiguiente = sis.neg.HerramientasFecha.adicionaDiasAFecha(fechaBase, numeroDias);
                    Date fechaSiguiente = sis.neg.HerramientasFecha.obtenSiguienteFechaCronograma(fechaBase, periodicidadAportacion, (String)parametros.get("47") );
                    //System.out.println("fechaSiguiente: " + fechaSiguiente);
                    fechaBase = fechaSiguiente;
                %>
    		<TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=(i+1)%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoCapital())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoACapital())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getSaldoInsoluto())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getInteresesDelPeriodo())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objCronograma.getPagoACapital()+objCronograma.getInteresesDelPeriodo())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero((monto+totalIntereses.doubleValue())/periodosCrono.size())%></TD>
                    <%if(i==0 && diferenciaDias>0){
                        totalDias += diferenciaDias;
                    %>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=diferenciaDias%></TD>                    
                    <%}else{
                        totalDias += numeroDias;
                    %>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=numeroDias%></TD>                    
                    <%}%>
		</TR>
                <%}%>
                <TR>
                    <TD></TD>
                    <TD></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(tot2)%></TD>
                    <TD></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(tot3)%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(tot2+tot3)%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(tot2+tot3)%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=totalDias%></TD>
                    <TD></TD>
		</TR>
            </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
    <TR>
      <TD bgcolor="#C9E0ED" colspan="6" class="Nota"><FONT color="#90A38A"><strong>NOTA:</strong></FONT>
      El presente cronograma es una herramienta de consulta para efectuar un estimado de las mensualidades.
      Lo anterior, en el entendido que los resultados que se arrojen con motivo de su utilización son una mera
      aproximación y no podrán tomarse como definitivos.</TD>
    </TR>
</TABLE>
</CENTER>
</font>
