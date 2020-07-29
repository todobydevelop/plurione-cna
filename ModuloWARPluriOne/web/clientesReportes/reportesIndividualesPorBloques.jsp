<%--
    Archivo   : reportesIndividualesPorBloques
    Creado el : 19/02/2013, 10:53:11 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.dat.*" session="true" %>
<%
    String idGrupo = request.getParameter("idGrupo");
    ObjGrupo objGrupo2 = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(idGrupo));

    String tasa = request.getParameter("tasa").trim(); //parametros.get("8")
    String fechaFin = request.getParameter("fechaFin").trim(); //parametros.get("2")
    Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo2.getIdGrupo());
    String parametrosFlash=(String)session.getAttribute("parametrosMenu");

    	String planB = request.getParameter("plan");
	if(planB.equals("1"))
		request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf"+parametrosFlash);
	if(planB.equals("2"))
		request.setAttribute("swf", "../clientes/menuPlandePensionesCliente.swf"+parametrosFlash);
	if(planB.equals("3"))
		request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf"+parametrosFlash);
        
%>
<%@ include file="../clientes/menu.jsp" %>
<%
    EjbParticipantesRemote ejbP = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    int paginado = Integer.parseInt(request.getParameter("paginado").trim());
    String fechaUltimoMovimiento = request.getParameter("fechaUltimoMovimiento").trim();
    int numeroParticipantes = ejbP.numeroParticipantesActivos(objGrupo.getIdGrupo(), plan);

    long residuo = numeroParticipantes % paginado;
    int numeroPaginas = (numeroParticipantes / paginado);
    if (residuo > 0.0)
    {
        numeroPaginas += 1;
    }

%>
<script src="../popcalendar.js" type="text/javascript"></script>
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

function generaReporteFiniquitoTodos(pagina,grupoNombre,idUsuario,tipoUsuario,plan,idGrupo,tamanioPagina,type,orden){
    var fechaSeleccionada=document.getElementById('fechaSeleccionada1');

    if(type=="web"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga=web'+'&fechaSeleccionada='+fechaSeleccionada.value+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls"){
        parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&orden='+orden;
    }
    if(type=="doc"){
        parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&orden='+orden;
    }
    if(type=="pdf"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="zip"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}

function generaReporteResumenTodos(pagina,grupoNombre,idUsuario,tipoUsuario,plan,idGrupo,tamanioPagina,type,orden){
    var fechaSeleccionada=document.getElementById('fechaSeleccionada2');

    if(type=="web"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls"){
        parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&orden='+orden;
    }
    if(type=="doc"){
        parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&orden='+orden;
    }
    if(type=="pdf"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="zip"){
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value+'&orden='+orden,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}

</script>
<body onLoad="iniciaVista()">
<BR><BR>
<CENTER>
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
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','web','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','web','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    
    <p class="lista"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" />
        Por Nombre (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','xls','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','xls','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    
    <p class="lista">
        <img alt="Word" src="../imagenes/doc_icon.gif" border="0" />
        Por Nombre (
        <%
                for (int j = 1; j <= numeroPaginas; j++)
                {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','doc','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                for (int j = 1; j <= numeroPaginas; j++)
                {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','doc','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    
    <p class="lista">
        <img alt="PDF" src="../imagenes/pdf2.gif" border="0" />
        Por Nombre (
        <%
                for (int j = 1; j <= numeroPaginas; j++)
                {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','pdf','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                for (int j = 1; j <= numeroPaginas; j++)
                {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','pdf','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    
    <p class="lista">
        <img alt="ZIP" src="../imagenes/zip_file_icon.gif" border="0" />
        Por Nombre (
        <%
                for (int j = 1; j <= numeroPaginas; j++)
                {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','zip','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                for (int j = 1; j <= numeroPaginas; j++)
                {%>
        <A HREF="#" CLASS="lista" onClick="generaReporteFiniquitoTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','zip','clave');return false"><%=j%></A>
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
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','web','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','web','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    
    <p class="lista"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" />
        Por Nombre (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','xls','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','xls','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    
    <p class="lista"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" />
        Por Nombre (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','doc','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','doc','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    <p class="lista"><img alt="PDF" src="../imagenes/pdf2.gif" border="0" />
        Por Nombre (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','pdf','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','pdf','clave');return false"><%=j%></A>
        <%}%> )
    </p>
    <p class="lista"><img alt="PDF" src="../imagenes/zip_file_icon.gif" border="0" />
        Por Nombre (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','zip','nombre');return false"><%=j%></A>
        <%}%>  ), Por # de Empleado (
        <%
                    for (int j = 1; j <= numeroPaginas; j++)
                    {%>
        &nbsp;<A HREF="#" CLASS="lista" onClick="generaReporteResumenTodos('<%=j%>','<%=objGrupo.getNombre()%>','<%=objUsuario.getIdUsuario()%>','<%=objUsuario.getTipo()%>','<%=plan%>','<%=objGrupo.getIdGrupo()%>','<%=paginado%>','zip','clave');return false"><%=j%></A>
        <%}%> )
    </p>
</div>
</td></TR>
</table>
</td></TR>
</TABLE>
<A HREF="javascript:history.back()"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
</body>
<%@ include file="../clientes/base.jsp" %>