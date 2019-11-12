<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.dat.*" session="true" %>
<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuReportesFA_DoFSCommand(command, args){
    var menuReportesFAObj = InternetExplorer ? menuReportesFA : document.menuReportesFA;
    if(command == "_blank"){
        window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
    }
    if(command == "cerrar"){
        window.close();
    }
}
function menuReportesPP_DoFSCommand(command, args){
    var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
    if(command == "_blank"){
        window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
    }
    if(command == "cerrar"){
        window.close();
    }
}

// Hook for Internet Explorer
if(navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1){
    document.write('<SCRIPT LANGUAGE=VBScript\> \n');
    document.write('on error resume next \n');
    document.write('Sub menuReportesFA_FSCommand(ByVal command, ByVal args)\n');
    document.write('  call menuReportesFA_DoFSCommand(command, args)\n');
    document.write('end sub\n');
    document.write('</SCRIPT\> \n');

    document.write('<SCRIPT LANGUAGE=VBScript\> \n');
    document.write('on error resume next \n');
    document.write('Sub menuReportesPP_FSCommand(ByVal command, ByVal args)\n');
    document.write('  call menuReportesPP_DoFSCommand(command, args)\n');
    document.write('end sub\n');
    document.write('</SCRIPT\> \n');
}
//-->
</SCRIPT>
<%
ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");

sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();
sis.ejb.EjbBitacoraDescripcionRemote ebdes = new sis.ejb.AccesoEJB().inicializaEjbBitacoraDescripcion();
Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());

if(grupo != null){

    if(((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuReportesFA.swf?tasa="+(String)parametros.get("8")+"&solicitante="+((ObjUsuario) session.getAttribute("ObjUsuario")).getNombre()+"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametros.get("2")))+"&verIndividuales="+(String) session.getAttribute("tipoUsuario"));}
    if(((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "menuReportesPP.swf");}
}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    EjbParticipantesRemote ejbP = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    int pagina = 0;
    String orden = "nombreParticipante ASC";
    int tamanioDePagina = 201;
    int numeroDePaginas = 0;
    String botonAnterior = "";
    String botonSiguiente = "";
    String paginador = "";
    String criterioDeBusqueda = "";
    String criterio = "";

    Vector participantes = new Vector();

    if(request.getParameter("pagina") != null) pagina = Integer.parseInt(request.getParameter("pagina"));
    if((request.getParameter("orden") != null)){
        orden = request.getParameter("orden");
	if(request.getParameter("orden").equals(""))orden = "nombreParticipante ASC";
    }
    if((request.getParameter("buscar") != null))
        criterioDeBusqueda = request.getParameter("buscar");

    if((request.getParameter("criterio") != null) )
        criterio = request.getParameter("criterio").trim().toUpperCase();

    if(objUsuario.getTipo() == 5||objUsuario.getTipo() == 6){
        if(!criterioDeBusqueda.equals("")){
            if(!criterioDeBusqueda.equals("porTodos")){
                participantes = ejbP.traerTodosParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,criterioDeBusqueda,criterio,orden,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes);
                numeroDePaginas = ejbP.traerNumeroDePaginasDepositosExtraordinarios(tamanioDePagina,objGrupo.getIdGrupo(), plan);
            }else{
                participantes = ejbP.traerTodosParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,orden,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes);
                numeroDePaginas = ejbP.traerNumeroDePaginasDepositosExtraordinarios(tamanioDePagina,objGrupo.getIdGrupo(), plan);
            }
        }
    }else{
        if(!criterioDeBusqueda.equals("")){
            if(!criterioDeBusqueda.equals("porTodos")){
                participantes = ejbP.traerListaParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,criterioDeBusqueda,criterio,orden,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes);
                numeroDePaginas = ejbP.traerNumeroDePaginas(tamanioDePagina,objGrupo.getIdGrupo(), plan, criterioDeBusqueda, criterio);
            }else{
                participantes = ejbP.traerListaParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,orden,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes);
                numeroDePaginas = ejbP.traerNumeroDePaginas(tamanioDePagina,objGrupo.getIdGrupo(), plan);
            }
        }
    }
    Hashtable obtenerIdParticipantesConPrestamo = new Hashtable();

    if(((String)parametros.get("10")).equals("Si")){//Si la empresa admite prestamos
        obtenerIdParticipantesConPrestamo = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerIdParticipantesConPrestamo(objGrupo.getIdGrupo(), plan);
    }
    
    sis.ejb.EjbPrestamosRemote ejbPr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
    
    String estiloBusqueda="display: none";
    String estiloNombre="display: none";
    String estiloClave="display: none";
    String estiloTodos="display: none";

    if(criterioDeBusqueda.equals("porNombre")){
        estiloBusqueda="display: block";
	estiloNombre="display: block";
	estiloClave="display: none";
    }else if(criterioDeBusqueda.equals("porClave")){
        estiloBusqueda="display: block";
	estiloNombre="display: none";
	estiloClave="display: block";
    }

    int paginado = Integer.parseInt((String)parametros.get("94")) ;

    long longfechaUltimoMovineto=new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);
    String FechaUltimoMovimiento=HerramientasFecha.convierteLongACadenaCorta(longfechaUltimoMovineto);
%>
<script src= "../ocultaComponentes.js" type="text/javascript"></script>
<script type="text/javascript">

var reportesFiniquito = 0;
var reportesEstadoCta = 0;

function validaCombo(Objeto){
    var id = Objeto.value;
    showElemento('busqueda');

    if(id == "porNombre"){
        show_hide_Elemento(id,'porClave')
	hideElemento('porTodos')
    }else if(id == "porClave"){
        show_hide_Elemento(id,'porNombre')
	hideElemento('porTodos')
    }else if((id == "0")){
        hideElemento('busqueda')
	hideElemento('porTodos')
    }else if(id == "porTodos"){
        hideElemento('busqueda')
        hideElemento('porTodos')
        showElemento('ruedita');
        document.getElementById("forma1").submit();
    }
    document.forms[0].criterio.value = "";
}

function validaBusqueda(){
    var forma = document.forms[0];
    if(forma.criterio.value == ""){
        alert('Falta agregar el criterio de búsqueda: un nombre o una clave');
	forma.criterio.focus();
    }
}

function mostrarCapa(nombre){
    if(nombre == 'rep1' & reportesFiniquito ==0){
        document.getElementById(nombre).style.display= "block";
	reportesFiniquito = 1;
    }else if(nombre == 'rep1' & reportesFiniquito ==1){
        document.getElementById(nombre).style.display= "none";
	reportesFiniquito = 0;
    }else if(nombre == 'rep2' & reportesEstadoCta ==0){
        document.getElementById(nombre).style.display= "block";
	reportesEstadoCta = 1;
    }else if(nombre == 'rep2' & reportesEstadoCta ==1){
        document.getElementById(nombre).style.display= "none";
	reportesEstadoCta = 0;
    }
}

function iniciaVista(){
    document.getElementById('rep1').style.display= "none";
    document.getElementById('rep2').style.display= "none";
}

function generaReporteFiniquitoTodos(pagina,grupoNombre,idUsuario,tipoUsuario,plan,idGrupo,tamanioPagina,type){
    var fechaSeleccionada=document.getElementById('fechaSeleccionada1');

    if(type=="web"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga=web'+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls"){
        parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="doc"){
        parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="pdf"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}

function generaReporteResumenTodos(pagina,grupoNombre,idUsuario,tipoUsuario,plan,idGrupo,tamanioPagina,type){
    var fechaSeleccionada=document.getElementById('fechaSeleccionada2');

    if(type=="web"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls"){
        parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="doc"){
        parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="pdf"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}

function generaCartaPagosUniversal(plan,idGrupo,type){
    if(type=="xls"){
        parent.location='/sistemaFondos/operacionReportes/reportePagosCalcUniversal.jsp?plan='+plan+'&idGrupo='+idGrupo+'&descarga='+type;
    }
    if(type=="pdf"){
        javascript:window.open('/sistemaFondos/operacionReportes/reportePagosCalcUniversal.jsp?plan='+plan+'&idGrupo='+idGrupo+'&descarga='+type,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}

function generaReporteFiniquitoIndividual(grupoNombre,idParticipante,idUsuario,plan,ran,type){
    var fechaSeleccionada=document.getElementById('fechaSeleccionadaReportes');

    if(type=="web"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquito.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&idParticipante='+idParticipante+'&ran='+ran+'&plan='+plan+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls"){
        parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquito.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&idParticipante='+idParticipante+'&ran='+ran+'&plan='+plan+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="doc"){
        parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquito.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&idParticipante='+idParticipante+'&ran='+ran+'&plan='+plan+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="pdf"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquito.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&idParticipante='+idParticipante+'&ran='+ran+'&plan='+plan+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}

function generaReporteResumenIndividual(idParticipante,idUsuario,plan,type){
    var fechaSeleccionada=document.getElementById('fechaSeleccionadaReportes');

    if(type=="web"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFA.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&plan='+plan+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls"){
        parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFA.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&plan='+plan+'&fechaSeleccionada='+fechaSeleccionada.value+'&descarga='+type;
    }
    if(type=="doc"){
		parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFA.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&plan='+plan+'&fechaSeleccionada='+fechaSeleccionada.value+'&descarga='+type;
    }
    if(type=="pdf"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFA.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&plan='+plan+'&fechaSeleccionada='+fechaSeleccionada.value+'&descarga='+type,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}

function generaReporteDePrestamos(idParticipante,idUsuario,type){
    var fechaSeleccionada=document.getElementById('fechaSeleccionadaReportes');
    var fechaSeleccionada2=document.getElementById('fechaSeleccionadaReportesFinal');

    if(type=="web"){
        javascript:window.open('../participantesReportes/reporteDePrestamos.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&fechaSeleccionada='+fechaSeleccionada.value+'&fechaSeleccionada2='+fechaSeleccionada2.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}

function generaReporteDetalleIndividual(idParticipante,idUsuario,type){
    var fechaSeleccionada=document.getElementById('fechaSeleccionadaReportes');
    var fechaSeleccionada2=document.getElementById('fechaSeleccionadaReportesFinal');

    if(type=="web"){
        javascript:window.open('../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&fechaSeleccionada='+fechaSeleccionada.value+'&fechaSeleccionada2='+fechaSeleccionada2.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }if(type=="xls"){
        parent.location='../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&fechaSeleccionada='+fechaSeleccionada.value+'&fechaSeleccionada2='+fechaSeleccionada2.value+'&descarga='+type;
    }if(type=="doc"){
        parent.location='../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&fechaSeleccionada='+fechaSeleccionada.value+'&fechaSeleccionada2='+fechaSeleccionada2.value+'&descarga='+type;
    }
}

function generaReporteInfAdicional(idParticipante,idUsuario,type){
    var fechaSeleccionada=document.getElementById('fechaSeleccionadaReportes');
    var fechaSeleccionada2=document.getElementById('fechaSeleccionadaReportesFinal');

    if(type=="web"){
        javascript:window.open('../participantesReportes/repInfoAdicional.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&fechaSeleccionada='+fechaSeleccionada.value+'&fechaSeleccionada2='+fechaSeleccionada2.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}

function generaReportePagos(idParticipante,nombre,idGrupo,idPrestamo){

        javascript:window.open('../operacionPrestamos/reportePagos.jsp?idParticipante='+idParticipante+'&nombre='+nombre+'&idGrupo='+idGrupo+'&idPrestamo='+idPrestamo,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");

}

function generaReportePrepagos(idGrupo,plan){
    //javascript:window.open('../operacionReportes/reporteDePrepagos.jsp?idGrupo='+idGrupo+'&plan='+plan,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
      parent.location='../operacionReportes/reporteDePrepagos.jsp?idGrupo='+idGrupo+'&plan='+plan;
}
function generaReportePrestamos(idGrupo,plan){
      parent.location='../operacionReportes/reporteDePrestamos2.jsp?idGrupo='+idGrupo+'&plan='+plan;
}
function enviaCronograma(id,nombre,idPrestamo){
  cad="../operacionPrestamos/cronogramas.jsp?idParticipante="+id+"&nombre="+nombre+"&idPrestamo="+idPrestamo+"&grupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&opcion=completa";
  window.open(cad,'_blank','width=830,height=800,resizable=yes,scrollbars=yes,menubar=yes');
}
function enviaCronogramaLineal(id,nombre,idPrestamo){
  cad="../operacionPrestamos/cronogramaLineal.jsp?idParticipante="+id+"&nombre="+nombre+"&idPrestamo="+idPrestamo+"&grupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&opcion=completa";
  window.open(cad,'_blank','width=830,height=800,resizable=yes,scrollbars=yes,menubar=yes');
}
function enviaCronogramaAnticipado(id,nombre,idPrestamo){
  cad="../operacionPrestamos/cronogramasAnticipado.jsp?idParticipante="+id+"&nombre="+nombre+"&idPrestamo="+idPrestamo+"&grupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&opcion=completa";
  window.open(cad,'_blank','width=810,height=800,resizable=yes,scrollbars=yes,menubar=yes');
}

    function enviaCronogramaEYSolicitado(idParticipante,porNomina,porLiquidacion,numeroDePagosQuincenales,numeroDePagos,fechaAplicacion){
        cad="../participantesPrestamo/cronogramaEY.jsp?porNomina="+porNomina+"&porLiquidacion="+porLiquidacion+"&plan=<%=plan%>&monto="+<%=plan%>+"&numeroDePagos="+numeroDePagos+"&numeroDePagosQuincenales="+numeroDePagosQuincenales+"&idParticipante="+idParticipante+"&formaDeDeposito=15"+"&fechaAplicacion="+fechaAplicacion;
        window.open(cad,'_blank','width=800,height=800,resizable=yes,scrollbars=yes,menubar=yes, scrollbars=yes, resizable=yes');
    }

</script>
</head>
<body onLoad="iniciaVista()">
<BR><BR>
<CENTER>
<form action="menuReportesParticipantesFA.jsp?pagina=<%=pagina%>" id="forma1" name="forma1">
<table align="center">
    <tr>
        <TD CLASS="campo">Buscar por:</TD>
        <td>
            <select name="buscar" onChange="validaCombo(this)">
                <option value="0" selected>- Seleccione -</option>
		<option value="porTodos" <%if(criterioDeBusqueda.equals("porTodos")){%>selected<%}%>> Todos </option>
		<option value="porNombre" <%if(criterioDeBusqueda.equals("porNombre")){%>selected<%}%>> Nombre </option>
		<option value="porClave" <%if(criterioDeBusqueda.equals("porClave")){%>selected<%}%>> Clave </option>
            </select>
	</td>
	<TD><input type="submit" value="Mostrar" id="porTodos" style="<%=estiloTodos%>"></TD>
        <TD><img src="../imagenes/ajax-loader.gif" border="0" id="ruedita" style="<%=estiloTodos%>"></TD>
    </tr>
</table>
<div id="busqueda" style="<%=estiloBusqueda%>" >
    <table border=0 align=center >
        <tr>
            <TD CLASS="campo" id="porNombre" style="<%=estiloNombre%>">Nombre:</TD>
            <TD CLASS="campo" id="porClave" style="<%=estiloClave%>">Clave:</TD>
            <TD><input name="criterio" type="text" size="20" value="<%=criterio%>"></TD>
            <TD><input type="submit" value="buscar"></TD>
	</tr>
    </table>
</div>
<br/>
<%
if((objUsuario.getTipo()!=5)&&(objUsuario.getTipo()!=6)){
    
    String segmentacionCodigos = (String)parametros.get("185");
    
%>
<script src="../popcalendar.js"></script>
<div align="left">
    <ul>
        <%if(segmentacionCodigos.equals("No")){%>
        <li><a HREF="#" CLASS="lista" onClick="javascript:window.open('../participantesReportes/pagCartaBienvenidaUltimaAportacion.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=650, height=630 , left=10,top=10');return false">Ver las cartas de bienvenidas de la última aportación</a></li>
	<%}%>
        <li><a HREF="#" CLASS="lista" onClick="javascript:window.open('../participantesReportes/pagCartaBienvenidaTodosParticipantes.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=650, height=630 , left=10,top=10');return false">Ver las cartas de usuario de todos los participantes</a></li>
	<li><A HREF="reportesIndividualesPorBloques.jsp?tasa=<%=parametros.get("8")%>&fechaFin=<%=parametros.get("2")%>&paginado=<%=paginado%>&fechaUltimoMovimiento=<%=FechaUltimoMovimiento%>" CLASS="lista">Reportes Individuales por bloques</A></li>
	<li><A HREF="reporteSegmentosDefinidos.jsp?paginado=<%=paginado%>&fechaUltimoMovimiento=<%=FechaUltimoMovimiento%>" CLASS="lista">Reportes por Segmentos Definidos</A></li>
	<li><a HREF="#" CLASS="lista" onClick="javascript:window.open('../participantesReportes/pagDatosParticipantes.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Ver el estatus de todos los participantes</a>
            <%if(((String)parametros.get("248")).equals("Si")){%>
                <a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/descuentosSolicitados.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Reporte de solicitudes de Descuentos</a>
            <%}%>
            
        </li> 
	<li>
            <a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/pagDatosParticipantesIndividual.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Ver Login y password participante</a><%if(((String)(parametros.get("185"))).equals("Si")){%> -
            <a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/reporteDatosSegmentos.jsp','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Ver Login y password participante Segmentados</a><%}%>
        </li>
	<%String isClasificacion=(String)parametros.get("93").toString().substring(0,2);
            if(isClasificacion.equals("Si")){
	%>
	<li><a HREF="filtrosClasificacion.jsp" CLASS="lista">Aplicar filtros de Clasificación</a></li>
	<%}%>
        <li>
            <a HREF="reporteDeAcumulados.jsp" CLASS="lista">Reporte de acumulados</a>
        </li>
        <li>
            <a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/reporteDePrestamos.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Reporte de Pr&eacute;stamos</a><%if(((String)(parametros.get("168"))).equals("Si")){%>&nbsp;&nbsp;&nbsp;-&nbsp;&nbsp;&nbsp;<a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/informacionDePrestamos.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Información de Pr&eacute;stamos con Id</a><%}%>
        </li>
        <li>
            <a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/reporteDePrestamos2.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Reporte de Pr&eacute;stamos Totales</a>
        </li>
        <!--
        <li>
            <a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/cifrasControl.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Cifras Control</a>
        </li>
        -->
        <li>
            <a HREF="#" CLASS="lista" onClick="generaReportePrepagos('<%=objGrupo.getIdGrupo()%>','<%=plan%>');return false">Reporte de Prepagos</a>
        </li>
        <%if(((String)parametros.get("59")).equals("3")){%>
        <%if(((String)parametros.get("244")).equals("Si")){%>
        <li>
            <a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/reporteAportacionesUniversitarias.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=900, height=630 , left=10,top=10');return false">Reporte de Informaci&oacute;n de Aportaciones Universitarias</a>
        </li>
        <%}}%>
        <%if(((String)parametros.get("40")).equals("8")){%>
        <li>
            <a HREF="#" CLASS="lista" onClick="javascript:window.open('/sistemaFondos/operacionReportes/reportePagosCalcUniversal.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=900, height=630 , left=10,top=10');return false">Reporte de pagos Calculadora Universal <img alt="Word" src="../imagenes/ie_icon.gif" border="0" /></a>
            <A HREF="#" CLASS="lista" onClick="generaCartaPagosUniversal('<%=plan%>','<%=objGrupo.getIdGrupo()%>','pdf');return false"><img alt="PDF" src="../imagenes/pdf2.gif" border="0" /></A>
            <A HREF="#" CLASS="lista" onClick="generaCartaPagosUniversal('<%=plan%>','<%=objGrupo.getIdGrupo()%>','xls');return false"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
        </li>
        <%}%>
        <%if(((String)parametros.get("59")).equals("6")){%>
        <li>
            <a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/reporteInfAdicional.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=900, height=630 , left=10,top=10');return false">Plan Educacional - Información Adicional</a>
        </li>
        <%}%>
        <%if(((String)parametros.get("217")).equals("Si")){ //El participante podrá solicitar retiros%>
        <li>
            <a HREF="#" CLASS="lista" onClick="javascript:window.open('../clientesReportes/reporteDeSolicitudDeRetiros.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');">Reporte de Solicitudes de Retiros</a>
        </li>
        <%}%>
        <%if(((String)parametros.get("212")).equals("Si")){%>
        <li><a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/reporteDepositos.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1200, height=630 , left=10,top=10');return false">Reporte Depósitos</a></li>
        <%}%>
        <%if(((String)parametros.get("40")).equals("10")){%>
        <li><a HREF="#" CLASS="lista" onClick="javascript:window.open('/sistemaFondos/operacionReportes/reporteDescuentos.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Descuentos Quincenales</a></li>
        <li><a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/reportePensionadas.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Reporte Pensionadas</a></li>
        <%}%>
        <%if(HerramientasStrings.contains((sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Tasa variable sobre saldos insolutos")){
            if(((String) parametros.get("49")).equals(sis.neg.NegConstantes.INDICES_PARAMETROS[1])){
        %>
        <li><a HREF="#" CLASS="lista" onClick="javascript:window.open('/sistemaFondos/operacionReportes/reporteDescuentosTV.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Reporte general para descuentos de pr&eacute;stamos solicitados</a></li>
        <% }}%>
        <% if(((String) parametros.get("254")).equals("Si")){ %>
        <li><a href="#" class="lista" onclick="javascript:window.open('autorizarPrestamos.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');">Reporte de autorización de préstamos</a></li>
        <% } %>
        </ul>
</div>
<%}%>
<%if(participantes.size() != 0){%>
<TABLE  BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARTICIPANTES</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">&nbsp;&nbsp;
            <p class="lista"  style="text-align:center"> Fecha inicio
                <INPUT size="10" value="<%=FechaUltimoMovimiento%>" name="fechaSeleccionadaReportes" readonly="readonly" id="fechaSeleccionadaReportes">
                    <SCRIPT> <!--
                        if (!document.layers) {
                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaSeleccionadaReportes,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
			}//-->
                    </SCRIPT>
                    Fecha Fin (Solo detalle de movimientos)
		<INPUT size="10" value="<%=FechaUltimoMovimiento%>" name="fechaSeleccionadaReportesFinal" readonly="readonly" id="fechaSeleccionadaReportesFinal">
                    <SCRIPT> <!--
                        if (!document.layers) {
                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaSeleccionadaReportesFinal,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
			}//-->
                    </SCRIPT>
            </p>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                <TR>
                    <TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="menuReportesParticipantesFA.jsp?pagina=<%=pagina+"&orden="+(orden.equals("claveParticipante ASC")?"claveParticipante DESC":"claveParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio%>">Clave<img border="0" src="../imagenes/flecha<%= orden.equals("claveParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
                    <TD BGCOLOR="#1369A2"><A  CLASS="Subseccion2" HREF="menuReportesParticipantesFA.jsp?pagina=<%=pagina+"&orden="+(orden.equals("nombreParticipante ASC")?"nombreParticipante DESC":"nombreParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio%>">Nombre Participante<img border="0" src="../imagenes/flecha<%= orden.equals("nombreParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Carta de Usuario</TD>
                    <%if(((String)parametros.get("59")).equals("3")){%>
                        <%if(((String)parametros.get("240")).equals("Si")){%>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Personas Designadas</TD>
                        <%}%>
                        <%if(((String)parametros.get("241")).equals("Si")){%>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Beneficiarios Aportaciones</TD>
                        <%}%>
                        <%if(((String)parametros.get("242")).equals("Si")){%>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Beneficiarios Seguros</TD>
                        <%}%>
                        <%if(((String)parametros.get("243")).equals("Si")){%>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Seguros</TD>
                        <%}%>
                        <%if(((String)parametros.get("244")).equals("Si")){%>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Resumen Universitarias</TD>
                        <%}%>
                    <%}%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estado de Cuenta Individual</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Resumen Estado de Cuenta</TD>
                    <%if(((String)(parametros.get("168"))).equals("Si")){%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Reporte de Préstamos</TD>
                    <%}%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Detalle de Movimientos</TD>
                    
                    <%if(((String)parametros.get("59")).equals("6")){%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Información<br>Adicional</TD>
                    <%}%>

                    <%if(((String)parametros.get("40")).equals("8")){%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Reporte de<BR>Préstamos Univ</TD>
                    <%}
                    if(((String)parametros.get("10")).equals("Si")){
                    %>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Cronogramas de<br>préstamos solicitados</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Pagos de préstamos</TD>
                    <%}%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estatus</TD>
		</TR>
		<%for(int i=0; i<participantes.size(); i++){
                    ObjListaParticipantes objListaParticipantes = new ObjListaParticipantes();
                    objListaParticipantes = (ObjListaParticipantes)(participantes.elementAt(i));
                    int est = objListaParticipantes.getEstatusCuenta();
                    String estatus = "";
                    if(est==1){ estatus = "aportó"; }
                    else if(est==2){ estatus = "no aportó"; }
                    else if(est==3 || est>300){ estatus = "liquidado"; }
                    if(!(((objListaParticipantes.getClaveParticipante() == "999999999") | (objListaParticipantes.getNombre().equals("PARTICIPANTE EMPRESA"))) & ((String)parametros.get("59")).equals("4"))){
		%>
		<TR>
                    <TD BGCOLOR="#C9E0ED" class="lista"><%=objListaParticipantes.getClaveParticipante()%></TD>
                    <TD BGCOLOR="#C9E0ED" class="lista"><%=objListaParticipantes.getNombre()%></TD>
                    <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onClick="javascript:window.open('../participantesReportes/pagCartaBienvenida.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=650, height=800 , left=10,top=10');return false">ver</A></TD>
                    <%if(((String)parametros.get("59")).equals("3")){%>
                        <%if(((String)parametros.get("240")).equals("Si")){%>
                        <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onClick="javascript:window.open('../participantesReportes/pagBeneficiariosUniversidades.jsp?fechaCadena='+document.forma1.fechaSeleccionadaReportes.value+'&idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false">ver</A></TD>
                        <%}%>
                        <%if(((String)parametros.get("241")).equals("Si")){%>
                        <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onClick="javascript:window.open('../participantesReportes/pagBeneficiariosAportaciones.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false">ver</A></TD>
                        <%}%>
                        <%if(((String)parametros.get("242")).equals("Si")){%>
                        <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onClick="javascript:window.open('../participantesReportes/pagBeneficiariosSeguros.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false">ver</A></TD>
                        <%}%>
                        <%if(((String)parametros.get("243")).equals("Si")){%>
                        <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onClick="javascript:window.open('../participantesReportes/pagSeguros.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false">ver</A></TD>
                        <%}%>
                        <%if(((String)parametros.get("244")).equals("Si")){%>
                        <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onClick="javascript:window.open('../participantesReportes/pagResumenUniversitarias.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=900, height=630, left=10,top=10');return false">ver</A></TD>
                        <%}%>
                    <%}%>
                    <TD BGCOLOR="#C9E0ED" align="center">
                        <A CLASS="lista" HREF="#" onClick="generaReporteFiniquitoIndividual('<%=grupo.getNombre()%>','<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','<%=plan%>','<%=Math.random()%>','web');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A>
			<A CLASS="lista" HREF="#" onClick="generaReporteFiniquitoIndividual('<%=grupo.getNombre()%>','<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','<%=plan%>','<%=Math.random()%>','xls');return false"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
			<A CLASS="lista" HREF="#" onClick="generaReporteFiniquitoIndividual('<%=grupo.getNombre()%>','<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','<%=plan%>','<%=Math.random()%>','doc');return false"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A>
                        <A CLASS="lista" HREF="#" onClick="generaReporteFiniquitoIndividual('<%=grupo.getNombre()%>','<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','<%=plan%>','<%=Math.random()%>','pdf');return false"><img alt="PDF" src="../imagenes/pdf2.gif" border="0" /></A>
                    </TD>
                    <TD BGCOLOR="#C9E0ED" align="center">
                        <A CLASS="lista" HREF="#" onClick="generaReporteResumenIndividual('<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','<%=plan%>','web');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A>
			<A CLASS="lista" HREF="#" onClick="generaReporteResumenIndividual('<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','<%=plan%>','xls');return false"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
			<A CLASS="lista" HREF="#" onClick="generaReporteResumenIndividual('<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','<%=plan%>','doc');return false"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A>
                        <A CLASS="lista" HREF="#" onClick="generaReporteResumenIndividual('<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','<%=plan%>','pdf');return false"><img alt="PDF" src="../imagenes/pdf2.gif" border="0" /></A>
                    </TD>
                    <%if(((String)(parametros.get("168"))).equals("Si")){%>
                    <TD BGCOLOR="#C9E0ED" align="center">
                        <A CLASS="lista" HREF="#" onClick="generaReporteDePrestamos('<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','web');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A>
                    </TD>
                    <%}%>
                    <TD BGCOLOR="#C9E0ED" align="center">
                        <A CLASS="lista" HREF="#" onClick="generaReporteDetalleIndividual('<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','web');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A>
			<A CLASS="lista" HREF="#" onClick="generaReporteDetalleIndividual('<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','xls');return false"><img alt="XLS" src="../imagenes/xls_icon.gif" border="0" /></A>
			<A CLASS="lista" HREF="#" onClick="generaReporteDetalleIndividual('<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','doc');return false"><img alt="DOC" src="../imagenes/doc_icon.gif" border="0" /></A>
                    </TD>
                    
                    <%if(((String)parametros.get("59")).equals("6")){%>
                    <TD BGCOLOR="#C9E0ED" align="center">
                        <A CLASS="lista" HREF="#" onClick="generaReporteInfAdicional('<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','web');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A>
                    </TD>
                    <%}%>
                    
                    <%
                        if(((String)parametros.get("10")).equals("Si")){
                        if(((String)parametros.get("40")).equals("8")){
                        Vector archivosPrestamos = ebar.traerDatoArchPrestamo(objGrupo.getIdGrupo(), 101,objListaParticipantes.getIdParticipante());

                    %>
                    <TD BGCOLOR="#C9E0ED" align="center">
                    <%
                        for(int s=0; s<archivosPrestamos.size(); s++){
                            ObjInformacionBitacora objInformacionBitacora = (ObjInformacionBitacora)archivosPrestamos.elementAt(s);
                            ObjBitacoraArchivos oba = (ObjBitacoraArchivos)objInformacionBitacora.getBitacoraArchivos();
                            ObjBitacoraDescripcion obd = (ObjBitacoraDescripcion)objInformacionBitacora.getBitacoraDescripcion();

                    %>
                    <a href="../clientesReportes/publicarExcel.jsp?identificador=<%=oba.getIdBitacora()%>"><%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(obd.getHoraInicioReal())%></a><br>
                    <%}%>
                    </TD>
                    <%}%>
                    <TD BGCOLOR="#C9E0ED" align="center">
                        <%
                        if(null != obtenerIdParticipantesConPrestamo){
                        if(obtenerIdParticipantesConPrestamo.containsKey(""+objListaParticipantes.getIdParticipante())){
                            Vector vecPrestamos = (Vector)obtenerIdParticipantesConPrestamo.get(""+objListaParticipantes.getIdParticipante());
                            
                            if(vecPrestamos.size()>0){
                                
                                if(((String)parametros.get("40")).equals("10")){
                                    
                                Vector prestamos = ejbPr.obtenerInfPrestamoPorNominaLiquidacion(objGrupo.getIdGrupo() ,objListaParticipantes.getIdParticipante(), sis.neg.NegConstantes.EstatusPrestamo.Aplicado.getValor());
                            
                            if(prestamos.size()>0){
                            
                            for(int k=0; k<prestamos.size(); k++){
                                ObjInformacionPrestamo objInformacionPrestamo = (ObjInformacionPrestamo)prestamos.elementAt(k);
                                ObjPrestamoComplemento objPrestamoComplemento = (ObjPrestamoComplemento)objInformacionPrestamo.getObjPrestamoComplemento();
                            %>
                            <a href="#" onclick="enviaCronogramaEYSolicitado('<%=objListaParticipantes.getIdParticipante()%>','<%=objPrestamoComplemento.getPorNomina()%>','<%=objPrestamoComplemento.getPorLiquidacion()%>','<%=objPrestamoComplemento.getNumPagosNomina()%>','<%=objInformacionPrestamo.getNumeroDePagos()%>','<%=objInformacionPrestamo.getFechaAplicacion()%>');return false" >Información préstamo solicitado </a><br />
                            <%
                            }}
                                
                                }else{
                                
                                for(int h=0; h<vecPrestamos.size();  h++){
                                    ObjInformacionPrestamo oip = (ObjInformacionPrestamo)vecPrestamos.get(h);
                        
                        
                                    if(Integer.parseInt((String)parametros.get("34")) == 8){ //Tasa Lineal Global%>
                                    
                                            <a href="#" onclick="enviaCronogramaLineal('<%=objListaParticipantes.getIdParticipante()%>','<%=objListaParticipantes.getNombre()%>','<%=oip.getId()%>')">Pr&eacute;stamo <%=oip.getId()%></a><br><br>

                        
                        <%} else if(!(((String) parametros.get("34")).equals("3"))){%>
                                                <a href="#" onclick="enviaCronograma('<%=objListaParticipantes.getIdParticipante()%>','<%=objListaParticipantes.getNombre()%>','<%=oip.getId()%>')">Pr&eacute;stamo <%=oip.getId()%></a><br><br>

                        <%}else{%>
                                                <a href="#" onclick="enviaCronogramaAnticipado('<%=objListaParticipantes.getIdParticipante()%>','<%=objListaParticipantes.getNombre()%>','<%=oip.getId()%>')">Pr&eacute;stamo <%=oip.getId()%></a><br><br>

            
                        <%}    }}
                            
                            }
                        %>

                        <%}}%>
                        
                    </TD>
                    <TD BGCOLOR="#C9E0ED" align="center">
                        <%
                        if(null != obtenerIdParticipantesConPrestamo){
                        if(obtenerIdParticipantesConPrestamo.containsKey(""+objListaParticipantes.getIdParticipante())){
                            Vector vecPrestamos = (Vector)obtenerIdParticipantesConPrestamo.get(""+objListaParticipantes.getIdParticipante());
                            
                            if(vecPrestamos.size()>0){
                                for(int h=0; h<vecPrestamos.size();  h++){
                                    ObjInformacionPrestamo oip = (ObjInformacionPrestamo)vecPrestamos.get(h);
                        %>
                        <A HREF="#" onClick="generaReportePagos('<%=objListaParticipantes.getIdParticipante()%>','<%=objListaParticipantes.getNombre()%>','<%=objGrupo.getIdGrupo()%>','<%=oip.getId()%>')">Pagos Préstamo <%=oip.getId()%></A><br><br>
                        <%    }
                            }
                        }}%>
                    </TD>
                    <%}%>
                    <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista"><%=estatus%></A></TD>
		</TR>
		<%}}%>
            </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
    <TR>
    <%
    if((new sis.ejb.AccesoEJB().inicializaEjbParticipantes().siEncontroPagina(objGrupo.getIdGrupo(),plan,pagina-1, tamanioDePagina)) && pagina > 0){
        botonAnterior = "<A href='menuReportesParticipantesFA.jsp?pagina="+(pagina - 1)+"&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"'> <img  border='0' src='../imagenes/atras.gif' /> </A>";
    }
    if(new sis.ejb.AccesoEJB().inicializaEjbParticipantes().siEncontroPagina(objGrupo.getIdGrupo(),plan,pagina+1, tamanioDePagina) ){
        botonSiguiente = "<A href='menuReportesParticipantesFA.jsp?pagina="+(pagina + 1)+"&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"'><img  border='0' src='../imagenes/siguiente.gif' /> </A>";
    }

    for(int j=0; j < numeroDePaginas; j++){
        if(pagina == j){
            paginador = paginador.concat(" <font color='#90A38A' size='2'><b>"+(j+1) + "</b></font>");
	}else{
            paginador = paginador.concat(" <A href='menuReportesParticipantesFA.jsp?pagina=" + j + "&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"'>" + (j+1) + "</A>");
	}
    }
%>
	<TD colspan="4" align="center" BGCOLOR="#C9E0ED" class="lista">
		<%=botonAnterior%>
		<%=paginador%>
		<%=botonSiguiente%>
        </TD>
    </TR>
</TABLE>
<%} %>
</form>
</CENTER>
</body>
<%@ include file="../operacion/base.jsp" %>
