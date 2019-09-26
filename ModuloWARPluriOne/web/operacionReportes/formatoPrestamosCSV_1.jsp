<%@page language="java" import="sis.obj.*,sis.neg.*,sis.ejb.*, java.util.*,java.text.*,sis.dat.*" session="true" %><%
response.setContentType("text/plain");

ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");

response.setHeader("Content-Disposition","attachment;filename=Reporte_Prestamos_" + objGrupo.getNombre().replaceAll(" ", "_")+".csv");

sis.ejb.EjbInteresesRemote eInteres = new sis.ejb.AccesoEJB().inicializaEjbIntereses();
sis.ejb.EjbParticipantesRemote epr  = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

NegCronograma negCronograma = new sis.neg.NegCronograma();

Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

String periodicidad = (String)parametros.get("69");
String periodicidadAportacion = (String)parametros.get("5");

//Se verifica si la Empresa tiene dado de alta por medio del archivo de aportacion en la Clasificacion 
//un tipo de nomina

int diasPorAnio = Integer.parseInt((String)parametros.get("181"));
int numeroDias = eInteres.numeroDias(periodicidadAportacion,diasPorAnio);

double tasaDiaria = 0, importeADescontarCapital = 0, montoInicialCapital = 0, importeADescontarIntereses = 0, montoInicialIntereses = 0;
Double totalIntereses;

String plan ="";
if((String)session.getAttribute("plan") != null){
    plan=(String)session.getAttribute("plan");
}else{
    plan=(String)request.getParameter("plan");
}

String etiqueta1 = "";;
String etiqueta2 = "";

if(null != request.getParameter("etiqueta1")){
    etiqueta1 = request.getParameter("etiqueta1");
}
if(null != request.getParameter("etiqueta2")){
    etiqueta2 = request.getParameter("etiqueta2");
}

String patronClasificacion = request.getParameter("patronClasificacion");
////////////////////////////////////////////////////////////////////////
String seleccionTipo = "";

//Tipos de prestamos seleccionados de los nuevos que se agregaron
Vector tiposPrestamos = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesDePrestamos();
Hashtable tiposDePrestamo = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesDePrestamosHash();

String [] TIPO_DE_PRESTAMO = new String[tiposPrestamos.size()+1];
TIPO_DE_PRESTAMO[0] = "Sin asignar";
seleccionTipo += "0,";

for(int i=0; i<tiposPrestamos.size(); i++){
    ObjTipoPrestamo objTipoPrestamo = (ObjTipoPrestamo)tiposPrestamos.get(i);
    TIPO_DE_PRESTAMO[i+1] = objTipoPrestamo.getDescripcion();
    seleccionTipo += "" + objTipoPrestamo.getId() + ",";
}
seleccionTipo = seleccionTipo.substring(0,seleccionTipo.length()-1);

sis.neg.HerramientasFecha herramientasFecha = new sis.neg.HerramientasFecha();

long fecha1 = herramientasFecha.obtenInicioDia(herramientasFecha.convierteCadenaCortaALong((String)request.getParameter("fechaSeleccionada")));
long fecha2 = herramientasFecha.obtenFinDia(herramientasFecha.convierteCadenaCortaALong((String)request.getParameter("fechaSeleccionada2")));

////////////////////////////////////////////////////////////////////////

Vector informacion = new Vector();

if(patronClasificacion!=null){
    patronClasificacion = patronClasificacion.substring(0,patronClasificacion.length()-1);
    informacion = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfGralPrestamosSeg(objGrupo.getIdGrupo(), 2, plan,seleccionTipo,fecha1,fecha2,patronClasificacion);
}else{
    informacion = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfGralPrestamos(objGrupo.getIdGrupo(), 2, plan,seleccionTipo,fecha1,fecha2);
}

//Obtener la Clasificacion de los participantes
Hashtable lista = epr.traeDatClasificacionParticipante(objGrupo);

%>
<%=objGrupo.getNombre()%>

PRESTAMOS EMPLEADOS <%if(!etiqueta1.equals("") && !etiqueta1.equals(" ")){%>- <%=etiqueta1%><%}%> <%if(!etiqueta2.equals("") && !etiqueta2.equals(" ")){%><%=etiqueta2%><%}%>

,,,,,FECHA INICIO,<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fecha1)%>,FECHA FIN,<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(fecha2)%>
1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19
ID,,,No. EMPLEADO,,,,,NUMERO REFERENCIA,FECHA INICIAL,,IMP MAT,dif,IMPORTE A DESCONTAR CAPITAL,MONTO INICIAL CAPITAL,IMPORTE A DESCONTAR INTERESES,MONTO INICIAL INTERESES,TOTAL PERIODOS,FECHA CONCESION
<%
for(int i=0;i<informacion.size();i++){
    ObjInfoGralPrestamo oip = (ObjInfoGralPrestamo)informacion.elementAt(i);
    
    ObjTipoPrestamo objTipoPrestamo = (ObjTipoPrestamo) tiposDePrestamo.get(""+oip.getIdTipoPrestamo());
    try{
    DatClasificacionParticipante datClasificacionParticipante = null;

    if(((DatClasificacionParticipante)lista.get(""+oip.getIdParticipante())) != null){
        datClasificacionParticipante=((DatClasificacionParticipante)lista.get(""+oip.getIdParticipante()));
        if(datClasificacionParticipante.getTipoNomina()!=0){
            periodicidadAportacion = sis.neg.NegClasificacion.clasificacionNominaCompleta[datClasificacionParticipante.getTipoNomina()];
            numeroDias = eInteres.numeroDias(periodicidadAportacion,diasPorAnio);
        }
    }
    }catch(Exception e){
        e.printStackTrace();
    }
    
    tasaDiaria = eInteres.obtenerTasaDiaria(periodicidad,oip.getTasa(),Double.parseDouble((String)parametros.get("181")));

    Hashtable cronograma = negCronograma.obtenerTotalInteresesDePrestamo(oip.getMonto(),oip.getNumeroDePagos(),tasaDiaria,diasPorAnio,numeroDias,0);
    Vector periodosCrono = (Vector)cronograma.get("periodosCrono");
    totalIntereses = (Double)cronograma.get("totalIntereses");
    
    try{
        importeADescontarCapital    = oip.getMonto()/periodosCrono.size();
        montoInicialCapital         = oip.getMonto();
        importeADescontarIntereses  = totalIntereses.doubleValue()/periodosCrono.size();
        montoInicialIntereses       = totalIntereses.doubleValue();
    }catch(Exception e){
        importeADescontarCapital    = 0;
        montoInicialCapital         = 0;
        importeADescontarIntereses  = 0;
        montoInicialIntereses       = 0;
    }
    
    if((oip.getFechaPublicacion() >= fecha1) && (oip.getFechaPublicacion()<=fecha2)){
%><%=objTipoPrestamo.getDescripcion()%>,,,<%=oip.getClaveParticipante()%>,,,,,<%=oip.getIdPrestamo()%>,,,,,<%=sis.neg.HerramientasFormato.formatoNumeroS$SFormato(importeADescontarCapital)%>,<%=sis.neg.HerramientasFormato.formatoNumeroS$SFormato(montoInicialCapital)%>,<%=sis.neg.HerramientasFormato.formatoNumeroS$SFormato(importeADescontarIntereses)%>,<%=sis.neg.HerramientasFormato.formatoNumeroS$SFormato(montoInicialIntereses)%>,<%=oip.getNumeroDePagos()%>,<%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new java.util.Date(oip.getFechaPublicacion()))%>
<%}}%>