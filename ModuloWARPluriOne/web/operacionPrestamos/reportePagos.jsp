<%@page contentType="text/html" import="sis.obj.*,sis.dat.*,sis.neg.*,java.util.*,java.text.*,java.sql.SQLException,javax.naming.NamingException,java.rmi.RemoteException" session="true" %>
<%
    sis.ejb.EjbParticipantesRemote epr  = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    sis.ejb.EjbParametrosRemote eparamr = new sis.ejb.AccesoEJB().inicializaEjbParametros();
    sis.ejb.EjbGruposRemote egrupos     = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
    sis.ejb.EjbInteresesRemote eInteres = new sis.ejb.AccesoEJB().inicializaEjbIntereses();
    sis.ejb.EjbMovimientosRemote eMovs = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
    sis.ejb.EjbPrestamosRemote ePrest = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();

    Hashtable nombresImagenes       = eparamr.obtenerNombresImagenes();
    ResourceBundle t2               = ResourceBundle.getBundle("sis.pro.rutas");
    String dirWeb                   = t2.getString("dirWeb");

    int idGrupo                     = Integer.parseInt((String)request.getParameter("idGrupo"));
    int idParticipante              = Integer.parseInt((String)request.getParameter("idParticipante"));
    int idPrestamo                  = Integer.parseInt((String)request.getParameter("idPrestamo"));
    String nombre                   = request.getParameter("nombre");
    long fecha                      = new Date().getTime();
    ObjParticipante objParticipante = eMovs.buscaParticipanteConIdCuenta(idParticipante);
    int idCuenta                    = objParticipante.getIdCuenta(); 
    long fechaPrestamo              = eMovs.getFechaPrestamo(idCuenta, idPrestamo); 
    
    ObjGrupo objGrupo               = egrupos.buscaGrupo(idGrupo);
    Hashtable parametros            = eparamr.obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    DatValCalculadoraUniversal datValCalculadoraUniversal = null;
    if(((String)parametros.get("40")).equals("8")){
            datValCalculadoraUniversal = (DatValCalculadoraUniversal)epr.obtenerValoresCalculadoraUniversal(objParticipante.getIdParticipante());
    }
    String periodicidad             = (String)parametros.get("69");
    double tasaParaAplicar          = Double.parseDouble((String)parametros.get("8"));
    //Si es este tipo de cobro de interés, entonces tomará la tasa definida por el usuario, no la tasa de las reglas de los préstamos

    if(datValCalculadoraUniversal != null){
        if(!datValCalculadoraUniversal.getPeriodicidad().equals("")){
            periodicidad = datValCalculadoraUniversal.getPeriodicidad();
        }
    }
    int diasPorAnio                 = Integer.parseInt((String)parametros.get("181"));
    int numeroDias                  = eInteres.numeroDias(periodicidad,diasPorAnio);
    int numeroDePagos               = ePrest.getNumeroDePagos(idCuenta, idPrestamo);
    double montoSolicitado          = eMovs.getMontoPrestamoSolicitado(idCuenta, idPrestamo);
    double tasaDiaria               = eInteres.obtenerTasaDiaria(periodicidad,tasaParaAplicar,Double.parseDouble((String)parametros.get("181")));
    double tasaAnual                = tasaDiaria*diasPorAnio*100; //System.out.println("- " + tasaDiaria + " - " + diasPorAnio);
    double interesGenerado          = eMovs.getMontoInteresGeneradoPrestamo(idCuenta, idPrestamo);

    Vector pagos                    = eMovs.getPagosAPrestamo(idCuenta, idPrestamo);
    double saldo                    = montoSolicitado+interesGenerado;
    
    double sumaMonto = 0;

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
            <p align="center"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3">Estado de Cuenta Préstamo</font></b></p>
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
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">ID del Préstamo:</td>
            <td width="25%" CLASS="lista"><%=idPrestamo%></td> 
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa anual:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaAnual)%>%</td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Id. Participante:</td>
            <td width="25%" CLASS="lista"><%=objParticipante.getClave()%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Monto Solicitado:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(montoSolicitado)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Nombre Participante:</td>
            <td width="25%" CLASS="lista"><%=objParticipante.getNombre()%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Intereses:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(interesGenerado)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Días del Préstamo:</td>
            <td width="25%" CLASS="lista"><%=(numeroDias*numeroDePagos)%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Monto a Pagar:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(saldo)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha Préstamo:</td>
                <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(fechaPrestamo))%></td>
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
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DETALLE DE MOVIMIENTOS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo Movimiento</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Importe</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo</TD>
		</TR>
                <TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(fechaPrestamo))%></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Importe Préstamo</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center"></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(saldo)%></TD>
		</TR>
                <%

                for(int i=0; i<pagos.size(); i++){
                    ObjMovimiento movimiento = (ObjMovimiento)pagos.get(i);
                    sumaMonto += movimiento.getMonto();
                    saldo -= movimiento.getMonto();
                %>
    		<TR>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(movimiento.getFecha()))%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="left"><%=movimiento.getDescripcion()%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(movimiento.getMonto())%></TD>
                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(saldo)%></TD>
                </TR>
                <%} %>
                <TR>
                    <TD></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right">TOTALES</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(sumaMonto)%></TD>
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
