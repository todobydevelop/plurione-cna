<%@page contentType="text/html" import="sis.obj.*,sis.dat.*,sis.neg.*,java.util.*,java.text.*,java.sql.SQLException,javax.naming.NamingException,java.rmi.RemoteException" session="true" %>
<%
    ObjGrupo objGrupo = null;
    String periodic = "";
    String periodicidad = "";
    
    if(session.getAttribute("ObjGrupo") != null){
        objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
    }else{
        objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt((String)request.getParameter("grupo")));
    }

    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    HerramientasVarias herramientasVarias = new HerramientasVarias();

    if(request.getParameter("tipoNomina") != null){
        periodic = request.getParameter("formaDeposito");
        periodicidad = request.getParameter("formaDeposito");
    }else{
        periodic = (String)parametros.get("69");
        periodicidad = (String)parametros.get("5");
    }

    Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
    ResourceBundle t2 	  = ResourceBundle.getBundle("sis.pro.rutas");
    String dirWeb 			  = t2.getString("dirWeb");

    int idGrupo = Integer.parseInt(request.getParameter("grupo"));
    int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
    ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipante);
    String nombre=request.getParameter("nombre");
    String plan=request.getParameter("plan");

    long fecha = 0;
    double monto = 0;
    double tasa = 0;
    double comision = 0;
    String sNumeroDePagos = "";
    String auxTasaAnualizada = "";

    int idPrestamo = 0;
    
    if(((String)request.getParameter("opcion"))!=null){
        //Obtener los datos con los que se registro el préstamo
        idPrestamo = Integer.parseInt((String)request.getParameter("idPrestamo"));
        ObjInformacionPrestamo oip = (ObjInformacionPrestamo)new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfPrestamoParticipantePorId(idGrupo,objParticipante.getIdParticipante(),sis.neg.NegConstantes.SolicitudPrestamos.APROBADA,idPrestamo);
        //ObjInformacionPrestamo oip = (ObjInformacionPrestamo)prestamosParticipante.get(0);
        
        //Obtener el tipo de nomina
        
        
        monto = oip.getMonto();
        tasa = herramientasVarias.convierteTasa((Double.parseDouble(oip.getTasa()) / 100),periodic);
        comision = Double.parseDouble(oip.getComision());
        sNumeroDePagos = oip.getNumeroDePagos();
        auxTasaAnualizada = oip.getTasa();
        fecha = oip.getFecha();
    }else{
        try{
            fecha = Long.parseLong(request.getParameter("fecha")) ;
        }catch(Exception e){
            fecha = sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha")) ;
        }
        monto = Double.parseDouble(request.getParameter("monto"));
        tasa = herramientasVarias.convierteTasa((Double.parseDouble(request.getParameter("tasa")) / 100),periodic);
        comision = Double.parseDouble(request.getParameter("comision"));
        sNumeroDePagos = request.getParameter("numeroPagos");
        auxTasaAnualizada = request.getParameter("tasa");
    }
   
    long fechaFinDeFondo = Long.parseLong((String)parametros.get("2"));
    int numeroDePagos=0;
    Date f1=new Date(fecha);

    if(sNumeroDePagos.equals("Descontar a fin de fondo")){
        numeroDePagos = HerramientasFecha.obtenNumeroDeAportacionesRestantes(f1,new Date(fechaFinDeFondo), periodicidad);
    }else{
        numeroDePagos = Integer.parseInt(sNumeroDePagos);
    }

ObjParticipante op=new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipante);
String texto= new NegPrestamos().validaPrestamo(op, plan,fecha);

Vector crono=new Vector();

double intereses = 0;
int i=1;

try{

Hashtable resultado = new sis.neg.NegPrestamos().obtenerCronograma(f1, numeroDePagos, periodicidad, new Date().getTime(), parametros, tasa, monto, comision, idGrupo, plan);

crono                   = (Vector)resultado.get("crono");
double tasaAnualizada   = Double.parseDouble((String)resultado.get("tasaAnualizada"));
double montoCheque      = Double.parseDouble((String)resultado.get("montoCheque"));
double adeudo           = Double.parseDouble((String)resultado.get("adeudo"));
int diasPrestamo        = Integer.parseInt((String)resultado.get("diasPrestamo"));
String tasaDePrestamo   = auxTasaAnualizada;


if("Tasa fija sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]) || "Tasa fija por préstamo sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]) ){

    //ORIGINAL       tasaAnualizada =  (Double.parseDouble(auxTasaAnualizada)/100);
    
    %>
<jsp:forward page="cronogramasN.jsp">
    <jsp:param name="idGrupo" value="<%=idGrupo%>"/>
    <jsp:param name="idParticipante" value="<%=objParticipante.getIdParticipante()%>"/>
    <jsp:param name="fecha" value="<%=fecha%>"/>
    <jsp:param name="monto" value="<%=monto%>"/>
    <jsp:param name="comision" value="<%=comision%>"/>
    <jsp:param name="numeroDePagos" value="<%=numeroDePagos%>"/>
    <jsp:param name="tasaDePrestamo" value="<%=tasaDePrestamo%>"/>
    <jsp:param name="idPrestamo" value="<%=idPrestamo%>"/>
</jsp:forward>
<%
}

    Hashtable pagosCrono = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerCronoPagoDePrestamos(idParticipante,idGrupo,crono);
    Vector pagosCronoVec = (Vector)pagosCrono.get("detalleObjDefinicionPagos");
    ObjDefinicionPagos objDefinicionPagos = (ObjDefinicionPagos)pagosCrono.get("totalObjDefinicionPagos");

    sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
%>
<link rel="stylesheet" href="../general.css">
<link rel="stylesheet" href="../screen.css">
<%if(texto.equals("")){
%>
<BR>
<table width="120%" height="1">
	<TR>
		<TD colspan="3"><IMG src="<%=dirWeb+"plecaSuperior.gif"%>" width="800" height="38" alt=""></TD>
	</TR>
	<TR>
		<TD width="33%"><IMG src="<%=dirWeb+"logoPluri.gif"%>"  alt=""></TD>
		<TD class="Forma" width="33%">&nbsp;</TD>
		<TD width="33%"><IMG src="<%=dirWeb + nombresImagenes.get(""+objGrupo.getIdGrupo())%>" alt=""></TD>
	</TR>
	<tr>
		<td width="100%" height="1" colspan="3" align="center">
		<p align="center"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3">Tabla de Amortización</font></b></p>
		<font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3"><b><%=objGrupo.getNombre()%></b></font>
		<p></p>
		</td>
	</tr>

<%
double capitalTotal = 0.0;
double interesesTotal = 0.0;
if(sNumeroDePagos.equals("Descontar a fin de fondo")){
                capitalTotal = monto;
                interesesTotal = intereses;
}else{
			for(i=0;i<crono.size();i++){
				String[] renglonCrono = (String[])(crono.elementAt(i));
                capitalTotal += (double)(Double.parseDouble(renglonCrono[4]));
                interesesTotal += (double)(Double.parseDouble(renglonCrono[5]));
}}


%>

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
            <td width="25%" CLASS="lista"><%=HerramientasFecha.convierteLongACadenaCorta(fecha)%></td>
            <td width="10%">&nbsp;</td>
            <%if(((String)(parametros.get("177"))).equals("Si")){
                if(parametros.get("69").equals("Anual")){%>
                    <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa anual:</td>
                    <td width="25%" CLASS="lista"><%=(tasaAnualizada*100)%>%</td>
                <%}else{%>
                    <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa anual:</td>
                    <td width="25%" CLASS="lista"><%=(tasaAnualizada*100*6)%>%</td>
                <%}%>
            <%}else{%>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa <%=parametros.get("69")%>:</td>
            <td width="25%" CLASS="lista"><%=(tasaAnualizada*100)%>%</td>
            <%}%>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Id. Participante:</td>
            <td width="25%" CLASS="lista"><%=objParticipante.getIdParticipante()%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Capital:</td>
            <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(capitalTotal)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Nombre Participante:</td>
            <td width="25%" CLASS="lista"><%=nombre %></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Intereses:</td>
            <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(interesesTotal)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Días del Préstamo:</td>
            <td width="25%" CLASS="lista"><%=diasPrestamo%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Comisión:</td>
            <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(comision)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Monto Solicitado:</td>
            <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(montoCheque)%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Adeudo Total:</td>
            <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(capitalTotal+interesesTotal)%></td>
          </tr>
        </table>
          </td>
          </tr>
        </table>

        <%if(((String)(parametros.get("177"))).equals("Si")){%>
          <br>
          <table border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber4">
          <tr>
          <td width="100%">
          <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber3">
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Pagos Realizados:</td>
            <td width="25%" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(objDefinicionPagos.getPagosTrabajador())%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Pagos Faltantes:</td>
            <td width="25%" CLASS="lista">$0.00</td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Pagos Excedidos:</td>
            <td width="25%" CLASS="lista">$0.00</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Moratorios:</td>
            <td width="25%" CLASS="lista">$0.00</td>
          </tr>
        </table>
          </td>
          </tr>
        </table>
        <%}%>
        </td>
        <%
        if(((String)(parametros.get("177"))).equals("Si")){
            DatInformacionParticipante dip = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traeInformacionParticipante(objParticipante.getIdParticipante());
        %>
        <td width="30%">
            <table border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber6">
                <tr>
                <td width="100%">
            <table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber5">
              <tr><th width="50%" CLASS="Subseccion" BGCOLOR="#0089CF" colspan="2">Generales</th></tr>
              <!--<tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha de Nacimiento</td><td width="50%" CLASS="lista">NO ALMACENADO</td></tr>-->
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">RFC</td><td width="50%" CLASS="lista"><%if(dip.getRfc()!=null)%><%=dip.getRfc()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Identificación</td><td width="50%" CLASS="lista"><%if(dip.getIdentificacion()!=null)%><%=dip.getIdentificacion()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Número de Identificación</td><td width="50%" CLASS="lista"><%if(dip.getNumeroIdentificacion()!=null)%><%=dip.getNumeroIdentificacion()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha de Validez de la Identificación</td><td width="50%" CLASS="lista"><%if(dip.getFechaValidezIdentificacion()!=null)%><%=dip.getFechaValidezIdentificacion()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Sexo (F o M)</td><td width="50%" CLASS="lista"><%if(dip.getSexo()!=null){if(dip.getSexo().equals("1")){%>M<%}else if(dip.getSexo().equals("2")){%>F<%}}%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Estado Civil</td><td width="50%" CLASS="lista"><%if(dip.getEstadoCivil()!=null){if(dip.getEstadoCivil().equals("1")){%>Casado<%}else if(dip.getEstadoCivil().equals("2")){%>Soltero<%}}%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Código Ocupación</td><td width="50%" CLASS="lista"><%if(dip.getCodigoOcupacion()!=null)%><%=dip.getCodigoOcupacion()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Dirección</td><td width="50%" CLASS="lista"><%if(dip.getDireccion()!=null)%><%=dip.getDireccion()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Número Exterior</td><td width="50%" CLASS="lista"><%if(dip.getNumeroExterior()!=null)%><%=dip.getNumeroExterior()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Colonia o Fraccionamiento</td><td width="50%" CLASS="lista"><%if(dip.getColoniaOFraccionamiento()!=null)%><%=dip.getColoniaOFraccionamiento()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Municipio o Delegación</td><td width="50%" CLASS="lista"><%if(dip.getMunicipioODelegacion()!=null)%><%=dip.getMunicipioODelegacion()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Clave Estado</td><td width="50%" CLASS="lista"><%if(dip.getClaveEstado()!=null)%><%=dip.getClaveEstado()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Código Postal</td><td width="50%" CLASS="lista"><%if(dip.getCodigoPostal()!=null)%><%=dip.getCodigoPostal()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Clave Lada</td><td width="50%" CLASS="lista"><%if(dip.getPrefijoTelefono1()!=null)%><%=dip.getPrefijoTelefono1()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Número Telefonico</td><td width="50%" CLASS="lista"><%if(dip.getNumeroTelefonico1()!=null)%><%=dip.getNumeroTelefonico1()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Celular</td><td width="50%" CLASS="lista"><%if(dip.getNumeroCelular()!=null)%><%=dip.getNumeroCelular()%></td></tr>
              <tr><td width="50%" CLASS="Subseccion" BGCOLOR="#0089CF">Email</td><td width="50%" CLASS="lista"><%if(dip.getEmail()!=null)%><%=dip.getEmail()%></td></tr>
            </table>
                </td></tr>
            </table>
        </td>
        <%}%>
    </tr>
</table>
</font>
<CENTER>
<BR><BR>
<CENTER>
<TABLE width="100%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                        <%if(((String)(parametros.get("177"))).equals("Si")){%>
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pagos Bimestrales</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha  <%if(((String)(parametros.get("177"))).equals("Si")){%>Corte<%}%></TD>
                                <%if(((String)(parametros.get("177"))).equals("Si")){%>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha Exigible</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha Real Pago</TD>
                                <%}%>
				<%if(!sNumeroDePagos.equals("Descontar a fin de fondo")){%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Días</TD>
				<%}%>
                                <%if(((String)(parametros.get("177"))).equals("Si")){%>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" width="400" colspan="2">Días entre Fecha de Corte y Fecha de Pago</TD>
                                <%}%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Total Pago</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago a Capital</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago a Intereses</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo</TD>
                                <%if(((String)(parametros.get("177"))).equals("Si")){%>
                                <TD BGCOLOR="#FFFFFF" CLASS="Subseccion" align="center">&nbsp;</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Exigible</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pagos Trabajador</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Aportación Patrón</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Diferencia en Pagos</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estado del Pago</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Adeudo Int.</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Diferencia de Intereses</TD>
                                <%}%>
			</TR>
                        <%}else{%>
                        <TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Periodo</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha</TD>
				<%if(!sNumeroDePagos.equals("Descontar a fin de fondo")){%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Días</TD>
				<%}%>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descuento</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago a Capital</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago a Intereses</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Adeudo</TD>
			</TR>
                        <%}%>
			<%
			if(sNumeroDePagos.equals("Descontar a fin de fondo")){
				String[] renglonCrono = (String[])(crono.elementAt(crono.size()-1));
%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista">Fin de fondo</TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong(renglonCrono[0]))%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(adeudo)%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(monto)%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(intereses)%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(0.0)%></TD>
				</TR>

<%			}else{%>

				<TR>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
				<%if(!sNumeroDePagos.equals("Descontar a fin de fondo")){%>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
				<%}%>
                                <%if(((String)(parametros.get("177"))).equals("Si")){%>
                                        <TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
                                        <TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
                                        <TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
                                        <TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
                                <%}%>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(montoCheque)%></TD>
				</TR>
<%
			double acDesc = 0;
                        double acPagCap = 0;
                        double acPagInt = 0, totalInteresesPeriodo = 0;


			for(i=0;i<crono.size();i++){
				String[] renglonCrono = (String[])(crono.elementAt(i));
                                ObjDefinicionPagos odp = (ObjDefinicionPagos)pagosCronoVec.get(i);

                                double desc = Double.parseDouble(renglonCrono[3]);
                                double pagCap = Double.parseDouble(renglonCrono[4]);
                                double pagInt = Double.parseDouble(renglonCrono[5]);
                                acDesc+=desc;
                                acPagCap+=pagCap;
                                acPagInt+=pagInt;

                                double interesesPeriodo = 0, interesesPeriodoValidos = 0;
                                
                                if(i==0){
                                    interesesPeriodo = emr.obtenerSaldoHistoricosPeriodo(0, (HerramientasFecha.adicionaDiasAFecha(new Date(Long.parseLong(renglonCrono[0])),75)).getTime(),objParticipante.getIdParticipante() ,objGrupo.getIdGrupo());
                                    interesesPeriodoValidos = emr.obtenerSaldoHistoricosYActivosPeriodo(0,(HerramientasFecha.adicionaDiasAFecha(new Date(Long.parseLong(renglonCrono[0])),75)).getTime(),objParticipante.getIdParticipante(),objGrupo.getIdGrupo());
                                }else{
                                    interesesPeriodo = emr.obtenerSaldoHistoricosPeriodo(Long.parseLong(renglonCrono[0]), (HerramientasFecha.adicionaDiasAFecha(new Date(Long.parseLong(renglonCrono[0])),75)).getTime(),objParticipante.getIdParticipante() ,objGrupo.getIdGrupo());
                                    interesesPeriodoValidos = emr.obtenerSaldoHistoricosYActivosPeriodo(Long.parseLong(renglonCrono[0]),(HerramientasFecha.adicionaDiasAFecha(new Date(Long.parseLong(renglonCrono[0])),75)).getTime(),objParticipante.getIdParticipante(),objGrupo.getIdGrupo());
                                }
                                totalInteresesPeriodo += (interesesPeriodo-interesesPeriodoValidos);

                                String fechaDePago = "";
                                if(odp.getFechaPago() == 0 ){
                                    fechaDePago = "-";
                                }else{
                                    fechaDePago = sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(odp.getFechaPago()));
                                }
				%>
				<TR>
                                    <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=renglonCrono[2]%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=HerramientasFecha.convierteLongACadenaCorta(Long.parseLong(renglonCrono[0]))%></TD>
					<%if(((String)(parametros.get("177"))).equals("Si")){%>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=HerramientasFecha.convierteLongACadenaCorta((HerramientasFecha.adicionaDiasAFecha(new Date(Long.parseLong(renglonCrono[0])),75)).getTime())%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=fechaDePago%></TD>
                                        <%}%>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=renglonCrono[1]%></TD>
                                        <%if(((String)(parametros.get("177"))).equals("Si")){%>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" width="400" colspan="2">75</TD>
                                        <%}%>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(desc)%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(pagCap)%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(pagInt)%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(renglonCrono[6]))%></TD>
                                        <%if(((String)(parametros.get("177"))).equals("Si")){%>
                                        <TD>&nbsp;</TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=odp.getExigible()%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(odp.getPagosTrabajador())%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(odp.getAportacionPatron())%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(odp.getDiferenciaEnPagos())%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=odp.getEstadoDelPago()%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(odp.getMoratorios())%></TD>
                                        <TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(interesesPeriodo-interesesPeriodoValidos)%></TD>
                                        <%}%>
				</TR>
			<%}%>
                        
				<TR>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
                                        <%if(((String)(parametros.get("177"))).equals("Si")){%>
                                        <TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
                                        <TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
                                        <%}%>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
                                        <%if(((String)(parametros.get("177"))).equals("Si")){%>
                                        <TD BGCOLOR="#FFFFFF" CLASS="lista" width="400" colspan="2">&nbsp;</TD>
                                        <%}%>
                                        <TD bgcolor="#1369A2" class="imprimir_resultados" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(acDesc)%></TD>
					<TD bgcolor="#1369A2" class="imprimir_resultados" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(acPagCap)%></TD>
					<TD bgcolor="#1369A2" class="imprimir_resultados" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(acPagInt)%></TD>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
                                        <%if(((String)(parametros.get("177"))).equals("Si")){%>
                                        <TD>&nbsp;</TD>
                                        <TD>&nbsp;</TD>
                                        <TD BGCOLOR="#1369A2" CLASS="imprimir_resultados" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objDefinicionPagos.getPagosTrabajador())%></TD>
                                        <TD BGCOLOR="#1369A2" CLASS="imprimir_resultados" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objDefinicionPagos.getAportacionPatron())%></TD>
                                        <TD BGCOLOR="#1369A2" CLASS="imprimir_resultados" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objDefinicionPagos.getDiferenciaEnPagos())%></TD>
                                        <TD BGCOLOR="#1369A2" CLASS="imprimir_resultados" align="center"><%=objDefinicionPagos.getEstadoDelPago()%></TD>
                                        <TD BGCOLOR="#1369A2" CLASS="imprimir_resultados" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(objDefinicionPagos.getMoratorios())%></TD>
                                        <TD BGCOLOR="#1369A2" CLASS="imprimir_resultados" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(totalInteresesPeriodo)%></TD>
                                        <%}%>
				</TR>
<%}%>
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
</CENTER>
</table>
<%}else{%>
<%=texto %>
<%}}catch(Exception e){%>
<link rel="stylesheet" href="../general.css">
<link rel="stylesheet" href="../screen.css">
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CRONOGRAMA</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF" align="center">
            <BR>
		<p>Verificar fecha de Fin de Fondo para generación del reporte.</p>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
<%}%>