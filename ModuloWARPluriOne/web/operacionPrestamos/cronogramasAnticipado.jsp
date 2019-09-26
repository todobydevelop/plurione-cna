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

    String plan=request.getParameter("plan");

    long fecha = 0;



    HerramientasVarias herramientasVarias = new HerramientasVarias();
    
    double monto = 0;
    double tasa = 0;
    double comision = 0;
    String sNumeroDePagos = "";
    
    if(((String)request.getParameter("opcion"))!=null){
        //Obtener los datos con los que se registro el préstamo
        int idPrestamo = Integer.parseInt((String)request.getParameter("idPrestamo"));
        ObjInformacionPrestamo oip = (ObjInformacionPrestamo)new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfPrestamoParticipantePorId(idGrupo,objParticipante.getIdParticipante(),sis.neg.NegConstantes.SolicitudPrestamos.APROBADA,idPrestamo);
        //ObjInformacionPrestamo oip = (ObjInformacionPrestamo)prestamosParticipante.get(0);
        monto = oip.getMonto();
        tasa = herramientasVarias.convierteTasa((Double.parseDouble(oip.getTasa()) / 100),periodic);
        comision = Double.parseDouble(oip.getComision());
        sNumeroDePagos = oip.getNumeroDePagos();
        fecha = oip.getFecha();
    }else{
        monto = Double.parseDouble(request.getParameter("monto"));
        tasa = Double.parseDouble(request.getParameter("tasa")); //En este caso, esta variable representa los INTERESES POR ANTICIPADO
        comision=Double.parseDouble(request.getParameter("comision"));
        sNumeroDePagos = request.getParameter("numeroPagos");
        
        try{
            fecha = Long.parseLong(request.getParameter("fecha")) ;
        }catch(Exception e){
            fecha = sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha")) ;
        }
    }
    
    

    String nombre=request.getParameter("nombre");
    

    long fechaFinDeFondo = Long.parseLong((String)parametros.get("2"));
    int numeroDePagos=0;
    
    Date fechaSolicitud=new Date(fecha);
    long maximaPrestamos = Long.parseLong((String)parametros.get("2"));


    if(sNumeroDePagos.equals("Descontar a fin de fondo")){
        numeroDePagos = HerramientasFecha.obtenNumeroDeAportacionesRestantes(fechaSolicitud,new Date(fechaFinDeFondo), periodicidad);
    }else{
        numeroDePagos = Integer.parseInt(sNumeroDePagos);
    }


    Vector crono=new Vector();


double intereses = 0;

int i=1;

double montoCheque      = 0.0;
if(((String)(parametros.get("27"))).equals("Si")){
    montoCheque = monto - tasa;
} else {
    montoCheque = monto + tasa;
}

if(((String)(parametros.get("26"))).equals("Si")){
    montoCheque -= comision;
}

Hashtable resultado = null;
if(((String)(parametros.get("27"))).equals("Si")){
    resultado = new sis.neg.NegPrestamos().obtenerCronogramaAnticipado(fechaSolicitud, numeroDePagos, periodicidad, new Date().getTime(), parametros, 0, monto, comision, idGrupo, plan);
} else {
    resultado = new sis.neg.NegPrestamos().obtenerCronogramaAnticipado(fechaSolicitud, numeroDePagos, periodicidad, new Date().getTime(), parametros, 0, montoCheque, comision, idGrupo, plan);
}
//Hashtable resultado = obtenerCronograma1(f1, numeroDePagos, periodicidad, fechaValidaAportacion, parametros, tasa, monto, comision, idGrupo, plan);

crono                   = (Vector)resultado.get("crono");
double tasaAnualizada   = Double.parseDouble((String)resultado.get("tasaAnualizada"));
int diasPorAnio         = (Integer.parseInt((String)parametros.get("181")));
double adeudo           = Double.parseDouble((String)resultado.get("adeudo"));
int diasPrestamo        = Integer.parseInt((String)resultado.get("diasPrestamo"));


double tasaMensual = (tasa / (diasPrestamo * monto) * diasPorAnio / 12) * 100;

String periodicidadTabla = (String)parametros.get("5");

double plazo = 0.0;
if(periodicidadTabla.equals("Semanal")) {
    plazo = plazos[0];
} else if(periodicidadTabla.equals("Catorcenal")) {
    plazo = plazos[1];
} else if(periodicidadTabla.equals("Quincenal")) {
    plazo = plazos[2];
} else if(periodicidadTabla.equals("Mensual")) {
    plazo = plazos[3];
} else if(periodicidadTabla.equals("Bimestral")) {
    plazo = plazos[4];
} else if(periodicidadTabla.equals("Anual")) {
    plazo = plazos[5];
}
double tasaPeriodo = tasaMensual / plazo;
double tasaAnual = tasaMensual * 12;

double tasaDiaria = tasaAnual / diasPorAnio;

if("Tasa fija sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]) || "Tasa fija por préstamo sobre saldos insolutos".equals(sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]) ){
	tasaAnualizada =  (Double.parseDouble(request.getParameter("tasa"))/100);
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
		<font face="'Trebuchet MS', Arial, Helvetica, sans-serif" size="3">Monto por Préstamo por Anticipado</font>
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
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Intereses por anticipado:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(tasa)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Periodicidad:</td>
            <td width="25%" CLASS="lista" align="right"><%=periodic%></td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Comisión:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(comision)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa Mensual:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaMensual)%>%</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Importe a entregar:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(montoCheque)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa Periodo:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaPeriodo)%>%</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Fecha del préstamo:</td>
            <td width="25%" CLASS="lista" align="right"><%=HerramientasFecha.convierteLongACadenaCorta(fecha)%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa Anual:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaAnual)%>%</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Días a Calcular:</td>
            <td width="25%" CLASS="lista" align="right"><%=diasPrestamo%></td>
          </tr>
          <tr>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">Tasa Diaria:</td>
            <td width="25%" CLASS="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumeroS$(tasaDiaria)%>%</td>
            <td width="10%">&nbsp;</td>
            <td width="20%" CLASS="Subseccion" BGCOLOR="#0089CF">No. de Amortizaciones:</td>
            <td width="25%" CLASS="lista" align="right"><%=numeroDePagos%></td>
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
			</TR>
				<TR>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
                                        <%if(((String)(parametros.get("27"))).equals("Si")){%>
                                            <TD BGCOLOR="#C9E0ED" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(monto)%></TD>
                                        <%} else {%>
                                            <TD BGCOLOR="#C9E0ED" CLASS="lista"  align="right"><%=sis.neg.HerramientasFormato.formatoNumero(montoCheque)%></TD>
                                        <%}%>
				</TR>
<%
                        double acPagCap = 0;
                        double capital = 0.0;
                        if(((String)(parametros.get("27"))).equals("Si")){
                            capital = monto;
                        } else {
                            capital = montoCheque;
                        }
			for(i=0;i<crono.size();i++){
				String[] renglonCrono = (String[])(crono.elementAt(i));

                                double pagCap = Double.parseDouble(renglonCrono[4]);
                                acPagCap+=pagCap;
				%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=renglonCrono[2]%></TD>
					<TD BGCOLOR="#C9E0ED" align="right" CLASS="lista" ><%=sis.neg.HerramientasFormato.formatoNumero(capital)%></TD>
					<TD BGCOLOR="#C9E0ED" align="right" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(pagCap)%></TD>
					<TD BGCOLOR="#C9E0ED" align="right" CLASS="lista"><%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(renglonCrono[6]))%></TD>
				</TR>
			<% capital -= pagCap;
                        }%>

				<TR>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
					<TD bgcolor="#1369A2"  align="right" class="imprimir_resultados"><%=sis.neg.HerramientasFormato.formatoNumero(acPagCap)%></TD>
					<TD BGCOLOR="#FFFFFF" CLASS="lista">&nbsp;</TD>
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