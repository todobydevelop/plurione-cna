<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*,java.sql.SQLException,javax.naming.NamingException,java.rmi.RemoteException" session="true" %>

<%
    ObjGrupo objGrupo = null;
    String periodic = "";
    String periodicidad = "";
    double[] plazos = {4.0, 2.143, 2.0, 1.0, 0.5, 1.0}; //Semanal, Catorcenal, Quincenal, Mensual, Bimestral, Anual

    if(session.getAttribute("ObjGrupo") != null){
        objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
    }else{
        objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt((String)request.getParameter("grupo")));
    }

    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

    if(request.getParameter("tipoNomina") != null){
        periodic = (String)parametros.get("5");
        periodicidad = request.getParameter("formaDeposito");
    }else{
        periodic = (String)parametros.get("5");
        periodicidad = (String)parametros.get("5");
    }

    Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
    ResourceBundle t2 	  = ResourceBundle.getBundle("sis.pro.rutas");
    String dirWeb 			  = t2.getString("dirWeb");

    int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
    ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipante);

    long fecha = 0;
    //long fecha1er = sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha1er"));
    
    try{
        fecha = Long.parseLong(request.getParameter("fecha")) ;
    }catch(Exception e){
        try{
        fecha = sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha")) ;
        }catch(Exception e2){
            
        }
    }
    //int dias1erPago = sis.neg.HerramientasFecha.diferenciaDeDiasEfectivos(fecha, fecha1er);

    String nombre=request.getParameter("nombre");
    double monto=0;

    long fechaFinDeFondo = Long.parseLong((String)parametros.get("2"));
    double tasa = 0;
    int numeroDePagos=0;
    double comision=0;
    String sNumeroDePagos = "";
    
    
    
    
    if(((String)request.getParameter("opcion"))!=null){
        HerramientasVarias herramientasVarias = new HerramientasVarias();
        //Obtener los datos con los que se registro el préstamo
        int idPrestamo = Integer.parseInt((String)request.getParameter("idPrestamo"));
        ObjInformacionPrestamo oip = (ObjInformacionPrestamo)new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfPrestamoParticipantePorId(objGrupo.getIdGrupo(),objParticipante.getIdParticipante(),sis.neg.NegConstantes.SolicitudPrestamos.APROBADA,idPrestamo);
        //ObjInformacionPrestamo oip = (ObjInformacionPrestamo)prestamosParticipante.get(0);
        monto = oip.getMonto();
        tasa = Double.parseDouble(oip.getTasa());
        comision = Double.parseDouble(oip.getComision());
        sNumeroDePagos = oip.getNumeroDePagos();
        fecha = oip.getFecha();
    }else{
        monto=Double.parseDouble(request.getParameter("monto"));
        tasa = Double.parseDouble(request.getParameter("tasa"));
        sNumeroDePagos = request.getParameter("numeroPagos");
        comision=Double.parseDouble(request.getParameter("comision"));
    }
    
    
    
    
    Date fechaSolicitud=new Date(fecha);

    
    if(sNumeroDePagos.equals("Descontar a fin de fondo")){
        numeroDePagos = HerramientasFecha.obtenNumeroDeAportacionesRestantes(fechaSolicitud,new Date(fechaFinDeFondo), periodicidad);
    }else{
        numeroDePagos = Integer.parseInt(sNumeroDePagos);
    }

int diasPorAnio         = (Integer.parseInt((String)parametros.get("181")));

int diasPrestamo        = 0;
if(periodic.equals("Semanal")) {
    diasPrestamo = numeroDePagos * 7;
} else if(periodic.equals("Quincenal")) {
    diasPrestamo = numeroDePagos * 15;
} else if(periodic.equals("Mensual")) {
    diasPrestamo = numeroDePagos * 30;
} else if(periodic.equals("Bimestral")) {
    diasPrestamo = numeroDePagos * 60;
} else if(periodic.equals("Anual")) {
    diasPrestamo = numeroDePagos * diasPorAnio;
}else if(periodic.equals("Catorcenal")) {
    diasPrestamo = numeroDePagos * 14;
}
double tasaMensual = 0.0;
if(periodic.equals("Semanal")) {
    tasaMensual = tasa * plazos[0];
} else if(periodic.equals("Catorcenal")) {
    tasaMensual = tasa * plazos[1];
} else if(periodic.equals("Quincenal")) {
    tasaMensual = tasa * plazos[2];
} else if(periodic.equals("Mensual")) {
    tasaMensual = tasa * plazos[3];
} else if(periodic.equals("Bimestral")) {
    tasaMensual = tasa * plazos[4];
} else if(periodic.equals("Anual")) {
    tasaMensual = tasa * plazos[5];
} 

double plazo = 0.0;
if(periodic.equals("Semanal")) {
    plazo = plazos[0];
} else if(periodic.equals("Catorcenal")) {
    plazo = plazos[1];
} else if(periodic.equals("Quincenal")) {
    plazo = plazos[2];
} else if(periodic.equals("Mensual")) {
    plazo = plazos[3];
} else if(periodic.equals("Bimestral")) {
    plazo = plazos[4];
} else if(periodic.equals("Anual")) {
    plazo = plazos[5];
} 

double tasaPeriodo = tasaMensual / plazo;
double tasaAnual = tasaMensual * 12;
double tasaDiaria = tasaAnual / diasPorAnio;




double importeAEntregar = monto;
if(((String)(parametros.get("26"))).equals("Si")){
    importeAEntregar -= comision;
}


%>
<link rel="stylesheet" href="../general.css">
<link rel="stylesheet" href="../screen.css">
<BR>
<table width="100%" height="1">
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
		<p align="center"><b><font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3">Tabla de Amortización Monex - <b><%=objGrupo.getNombre()%></b></font></b></p>
		<font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3">Tasa Fija Sobre Interés Lineal</font>
		<p></p>
		</td>
	</tr>

<%
double capitalTotal = 0.0;
double interesesTotal = 0.0;
%>

<font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="1">
		<table border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber2">
          <tr>
          <td width="100%">
				<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Nombre Participante:</td>
            <td width="25%" CLASS="lista" align="right"><%=nombre %></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Id. Participante:</td>
            <td width="25%" CLASS="lista" align="right"><%=objParticipante.getClave()%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Importe del préstamo:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(monto)%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha del Préstamo:</td>
            <td width="25%" CLASS="lista" align="right"><%=HerramientasFecha.convierteLongACadenaCorta(fecha)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Periodicidad:</td>
            <td width="25%" CLASS="lista" align="right"><%=periodic%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Días a Calcular:</td>
            <td width="25%" CLASS="lista" align="right"><%=diasPrestamo%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa Mensual:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaMensual)%>%</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">No. de Amortizaciones:</td>
            <td width="25%" CLASS="lista" align="right"><%=numeroDePagos%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa Periodo:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaPeriodo)%>%</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Comisión</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(comision)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa Anual:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaAnual)%>%</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Importe a entregar</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(importeAEntregar)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa Diaria:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaDiaria)%>%</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">&nbsp;</td>
            <td width="25%" CLASS="lista">&nbsp;</td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Días Año:</td>
            <td width="25%" CLASS="lista" align="right"><%=diasPorAnio%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">&nbsp;</td>
            <td width="25%" CLASS="lista">&nbsp;</td>
          </tr>
        </table>
          </td>
          </tr>
        </table>
</font>
<CENTER>
<BR><BR>
<CENTER>
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">No. Pago</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Capital</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago a Capital</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Interés del Periodo</TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pago Fijo</TD>
			</TR>
<%
                        double capital = monto;
                        double pagoACapital = capital / numeroDePagos;
                        double saldo = capital - pagoACapital;
                        int diasRestantesDivididos = diasRestantesDivididos = (diasPrestamo)/(numeroDePagos);
                        double sumaInteresDelPeriodo = 0.0;
                        int sumaDiasCalculados = 0;
                        double sumaPagoFijo = 0.0;
			for(int i=1;i<=numeroDePagos;i++){
                                double interesDelPeriodo = 0.0;
                                interesDelPeriodo = (capital * tasaDiaria * diasRestantesDivididos)/100;
                                double pagoFijo = pagoACapital + interesDelPeriodo;
                                
                                //Sumatorias
                                sumaInteresDelPeriodo += interesDelPeriodo;
                                sumaDiasCalculados += diasRestantesDivididos;
                                sumaPagoFijo += pagoFijo;
				%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=i%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(capital)%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(pagoACapital)%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(saldo)%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(interesDelPeriodo)%></TD>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(pagoFijo)%></TD>
				</TR>
			<% saldo -= pagoACapital;
                        }%>

				<TR>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
					<TD bgcolor="#1369A2" align="right" class="imprimir_resultados"><%=sis.neg.HerramientasFormato.formatoNumero(capital)%></TD>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
					<TD BGCOLOR="#1369A2" align="right" CLASS="imprimir_resultados"><%=sis.neg.HerramientasFormato.formatoNumero(sumaInteresDelPeriodo)%></TD>
					<TD BGCOLOR="#1369A2" align="right" CLASS="imprimir_resultados"><%=sis.neg.HerramientasFormato.formatoNumero(sumaPagoFijo)%></TD>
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
</CENTER>
</table>
