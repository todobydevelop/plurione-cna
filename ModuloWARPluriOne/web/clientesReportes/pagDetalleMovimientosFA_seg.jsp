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
    EjbGruposRemote ejbGruposRemote = new sis.ejb.AccesoEJB().inicializaEjbGrupos();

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
    
    
    String planAMostrar = "";
    String planAMostrarRecuadro = "";
    String estatus = "";
    String valoresReporte  = (String)parametros.get("11");
    double totalIngresos = 0, totalEgresos = 0, totalFondo = 0;
    Hashtable parametrosEtiquetas = null;
    parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());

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
    
    Hashtable htTipoClasificacion = ejbGruposRemote.traerTiposClasificacion();
    ObjTipoClasificacion objTipoClasificacion1 = (ObjTipoClasificacion)htTipoClasificacion.get("1");
    ObjTipoClasificacion objTipoClasificacion2 = (ObjTipoClasificacion)htTipoClasificacion.get("2");
    Vector nivelUno = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion1.getId(), 0);        
        
    long fechaAplicacion = 0;
    boolean salto = true;
    
    String fechaAplicacionMostrar = "";
%>    
<link rel="stylesheet" href="../general.css">
<script src="../popcalendar.js" ></script>
<title>Reporte de Login y Password de Segmentados</title>
<TABLE width="100%">
    <TR>
        <TD align="center" colspan="2"><b><%=planAMostrar%> <%=objGrupo.getNombre()%></b></TD>
    </TR>
    <TR><TD colspan="2">&nbsp;</TD></TR>
    <TR>
        <TD align="center" colspan="2"><b>DETALLE DE MOVIMIENTOS</b></TD>
    </TR>
    <TR><TD colspan="2">&nbsp;</TD></TR>
</TABLE>

<table width="500px" align="center">
    <form name="reporteDeMovimientosFA" action="pagDetalleMovimientosFA.jsp?plan=<%=plan%>&idUsuario=<%=idUsuario%>" method="POST">    
    <input type="hidden" name="idGrupo" value="<%=objGrupo.getIdGrupo()%>" />
        <%if(request.getParameter("descarga")==null){%>
    <TR>
        <td CLASS="lista" align="center" colspan="2">Inicio:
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
        <TD colspan="2" class="texto" align="left">&nbsp;</TD>
    </TR>
    <%}%>
    </form>
</table>
    
<%for(int i1=0;i1<nivelUno.size();i1++){
    ObjClasificacion oc1 = new ObjClasificacion();
    ObjClasificacion oc2 = null;
    oc1 = (ObjClasificacion) (nivelUno.elementAt(i1));
%>
            
<%Vector nivelDos = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion2.getId(), oc1.getId());
if(nivelDos.size()>0){
    for(int i2=0;i2<nivelDos.size();i2++){
        oc2 = new ObjClasificacion();
        oc2 = (ObjClasificacion) (nivelDos.elementAt(i2));
        patronClasificacion = oc1.getCodigo() + "." + oc2.getCodigo();
%>
<%@ include file="../clientesReportes/pagDetalleMovimientosFA_segA.jsp" %>
<%
    }
}
oc2 = null;
patronClasificacion = oc1.getCodigo();
                
if(i1 == nivelUno.size()-1){
    salto = false;
}
%>
<%@ include file="../clientesReportes/pagDetalleMovimientosFA_segA.jsp" %>
<%}%>