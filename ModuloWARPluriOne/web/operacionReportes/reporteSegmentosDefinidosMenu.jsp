<%-- 
    Archivo   : reporteSegmentosDefinidosMenu
    Creado el : 11/03/2013, 12:48:41 PM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.dat.*" session="true" %>
<%
ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");
Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());

String tipo = request.getParameter("tipo");

if(grupo != null){

    if(((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuReportesFA.swf?tasa="+(String)parametros.get("8")+"&solicitante="+((ObjUsuario) session.getAttribute("ObjUsuario")).getNombre()+"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametros.get("2")))+"&verIndividuales="+(String) session.getAttribute("tipoUsuario"));}
    if(((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "menuReportesPP.swf");}
}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    //Obtención de ids de los participantes
    String[] lista = request.getParameterValues("lista");
    String resultado = "";
    int numeroParticipantes = 0;
    if(lista != null) { // Viene de la página de herramienta de selección
        for (int i=0; i<lista.length; i++){
		resultado += lista[i] + ",";
	}
        numeroParticipantes = lista.length;
        resultado = resultado.substring(0, resultado.length()-1);
    } else { // Viene de la página de Archivo CSV
        resultado = ((String) session.getAttribute("participantes"));
        numeroParticipantes = resultado.split(",").length;
    }
    
    int paginado = Integer.parseInt(request.getParameter("paginado").trim());
    String fechaUltimoMovimiento = request.getParameter("fechaUltimoMovimiento").trim();
    long residuo = numeroParticipantes % paginado;
    int numeroPaginas = (numeroParticipantes / paginado);
    if (residuo > 0.0)
    {
        numeroPaginas += 1;
    }
    
%>
<script type="text/javascript">

var reportesFiniquito = 0;
var reportesEstadoCta = 0;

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


function generaReporteFiniquitoTodos(pagina,grupoNombre,idUsuario,tipoUsuario,plan,idGrupo,tamanioPagina,type,idsResultado,orden){
    var fechaSeleccionada=document.getElementById('fechaSeleccionada1');

    if(plan=="2"){
        
        if(type=="web"){
            javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantesPP.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga=web'+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        }
        if(type=="xls"){
            parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantesPP.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden;
        }
        if(type=="doc"){
            parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantesPP.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden;
        }
        if(type=="pdf"){
            javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantesPP.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        }
        
    }else{

    if(type=="web"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga=web'+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls"){
        parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden;
    }
    if(type=="doc"){
        parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden;
    }
    if(type=="pdf"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    
        }
}

function generaReporteResumenTodos(pagina,grupoNombre,idUsuario,tipoUsuario,plan,idGrupo,tamanioPagina,type,idsResultado,orden){
    var fechaSeleccionada=document.getElementById('fechaSeleccionada2');


if(plan == "2"){
        
        if(type=="web"){
            javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPPTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        }
        if(type=="xls"){
            parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPPTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden;
        }
        if(type=="doc"){
            parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPPTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden;
        }
        if(type=="pdf"){
            javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPPTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        }
        
    }else{

    if(type=="web"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls"){
        parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden;
    }
    if(type=="doc"){
        parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden;
    }
    if(type=="pdf"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&idsResultado='+idsResultado+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    
        }
}

</script>
<script src="../popcalendar.js" type=""></script>
<body onLoad="iniciaVista()">
<BR><BR>
<TABLE width="60%" BGCOLOR="#1369A2">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTES INDIVIDUALES POR BLOQUES</B></TD></TR>
    <TR><td BGCOLOR="#FFFFFF">
    <table>
    <TR><td>
<li><A HREF="#" CLASS="lista" onClick="mostrarCapa('rep1')">Estado de Cuenta Individual de todos los participantes por bloques: <img alt="FlechaAbajo" src="../imagenes/flechaAbajo.JPG" border="0"/></A></li>
<div id="rep1" align="left">
    <p class="lista">					Fecha<INPUT size="10" value="<%=fechaUltimoMovimiento%>" name="fechaSeleccionada1" readonly="readonly" id="fechaSeleccionada1">
        <SCRIPT> <!--

            if (!document.layers) {
                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaSeleccionada1,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
            }//-->
        </SCRIPT>
    </p>
    <p  class="lista"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" />
        Por Nombre (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','web','<%=resultado%>','nombre');return false"><%=j%></A>
        <%}%> ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','web','<%=resultado%>','clave');return false"><%=j%></A>
        <%}%> )
    </p>

    <p class="lista"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" />
        Por Nombre (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','xls','<%=resultado%>','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','xls','<%=resultado%>','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    
    <p class="lista">
        <img alt="Word" src="../imagenes/doc_icon.gif" border="0" />
        Por Nombre (
        <%
                for (int j = 1; j <= numeroPaginas; j++)
                {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','doc','<%=resultado%>','nombre');return false"><%=j%></A>
        <%}%>   ), Por # de Empleado (
        <%
                for (int j = 1; j <= numeroPaginas; j++)
                {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','doc','<%=resultado%>','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    
    <p class="lista">
        <img alt="PDF" src="../imagenes/pdf2.gif" border="0" />
        Por Nombre (
        <%
                for (int j = 1; j <= numeroPaginas; j++)
                {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','pdf','<%=resultado%>','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                for (int j = 1; j <= numeroPaginas; j++)
                {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','pdf','<%=resultado%>','clave');return false"><%=j%></A>
        <%}%> )
    </p>
</div>
</td></TR>
<TR><td>
<li><A HREF="#" CLASS="lista" onClick="mostrarCapa('rep2')">Resumen de Estado de cuenta de todos los participantes por bloques: <img alt="FlechaAbajo" src="../imagenes/flechaAbajo.JPG" border="0"/></A></li>
<div id="rep2" align="left">
    <p class="lista">
        Fecha<INPUT size="10" value="<%=fechaUltimoMovimiento%>" name="fechaSeleccionada2" readonly="readonly" id="fechaSeleccionada2">
        <SCRIPT> <!--
            if (!document.layers) {
                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaSeleccionada2,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
            }//-->
        </SCRIPT>
    </p>
    <p class="lista"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" />
        Por Nombre (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','web','<%=resultado%>','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','web','<%=resultado%>','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    
    <p class="lista"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" />
        Por Nombre (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','xls','<%=resultado%>','nombre');return false"><%=j%></A>
        <%}%>   ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','xls','<%=resultado%>','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    
    <p class="lista"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" />
        Por Nombre (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','doc','<%=resultado%>','nombre');return false"><%=j%></A>
        <%}%>    ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','doc','<%=resultado%>','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    
    <p class="lista"><img alt="PDF" src="../imagenes/pdf2.gif" border="0" />
        Por Nombre (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','pdf','<%=resultado%>','nombre');return false"><%=j%></A>
        <%}%>   ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','pdf','<%=resultado%>','clave');return false"><%=j%></A>
        <%}%>  )
    </p>
</div>
</td></TR>
<TR><td>
        <li><a HREF="#" CLASS="lista" onClick="javascript:window.open('../participantesReportes/pagCartaBienvenidaTodosParticipantes.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan+"&idsResultado="+resultado%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=650, height=630 , left=10,top=10');return false">Cartas de Bienvenida</a></li>
</td></TR>
</table>
</td></TR>
</TABLE>
<%if(null==tipo){%>
<A HREF="javascript:history.back()"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
<%}else{%>
<A HREF="reporteSegmentosDefinidosCSV.jsp?paginado=<%=paginado%>&fechaUltimoMovimiento=<%=fechaUltimoMovimiento%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
<%}%>
</body>
<%@ include file="../operacion/base.jsp" %>

