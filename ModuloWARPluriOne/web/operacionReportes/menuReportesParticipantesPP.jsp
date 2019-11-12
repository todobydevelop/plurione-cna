<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.dat.*" session="true" %>
<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuReportesFA_DoFSCommand(command, args) {
	var menuReportesFAObj = InternetExplorer ? menuReportesFA : document.menuReportesFA;
	if (command == "_blank") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}
function menuReportesPP_DoFSCommand(command, args) {
	var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
	if (command == "_blank") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
	}
	if (command == "cerrar") {
		window.close();
	}
}

// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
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
Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());
if(grupo != null){
String tipoArchivoAportacion = (String)parametros.get("59");

if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuReportesFA.swf?tasa="+(String)parametros.get("8")+"&solicitante="+((ObjUsuario) session.getAttribute("ObjUsuario")).getNombre()+"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametros.get("2")))+"&verIndividuales="+(String) session.getAttribute("tipoUsuario"));}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "menuReportesPP.swf");}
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
	Vector participantesMovExtraordinarios = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenParticipantesConMovimientosExtraordinarios(objGrupo.getIdGrupo());

	if(request.getParameter("pagina") != null) pagina = Integer.parseInt(request.getParameter("pagina"));
	if((request.getParameter("orden") != null))
	{
		orden = request.getParameter("orden");
		if(request.getParameter("orden").equals(""))orden = "nombreParticipante ASC";
	}
	if((request.getParameter("buscar") != null) )
	criterioDeBusqueda = request.getParameter("buscar");

	if((request.getParameter("criterio") != null) )
	criterio = request.getParameter("criterio").trim().toUpperCase();

	if(objUsuario.getTipo() == 5||objUsuario.getTipo() == 6){
       if (!criterioDeBusqueda.equals(""))
      {
        if(!criterioDeBusqueda.equals("porTodos")){
          participantes = ejbP.traerTodosParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,criterioDeBusqueda,criterio,orden,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes);
          numeroDePaginas = ejbP.traerNumeroDePaginasDepositosExtraordinarios(tamanioDePagina,objGrupo.getIdGrupo(), plan);
        }else{
          participantes = ejbP.traerTodosParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,orden,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes);
          numeroDePaginas = ejbP.traerNumeroDePaginasDepositosExtraordinarios(tamanioDePagina,objGrupo.getIdGrupo(), plan);
        }
      }
	}else{
      if (!criterioDeBusqueda.equals(""))
      {
        if(!criterioDeBusqueda.equals("porTodos")){
          participantes = ejbP.traerListaParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,criterioDeBusqueda,criterio,orden,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes);
          numeroDePaginas = ejbP.traerNumeroDePaginas(tamanioDePagina,objGrupo.getIdGrupo(), plan, criterioDeBusqueda, criterio);
        }else{
          participantes = ejbP.traerListaParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,orden,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes);
          numeroDePaginas = ejbP.traerNumeroDePaginas(tamanioDePagina,objGrupo.getIdGrupo(), plan);
        }
      }
	}

	String estiloBusqueda="display: none";
	String estiloNombre="display: none";
	String estiloClave="display: none";
	String estiloTodos="display: none";

	if(criterioDeBusqueda.equals("porNombre"))
	{
		estiloBusqueda="display: block";
		estiloNombre="display: block";
		estiloClave="display: none";
	}else if(criterioDeBusqueda.equals("porClave"))
	{
		estiloBusqueda="display: block";
		estiloNombre="display: none";
		estiloClave="display: block";
	}

	int paginado = Integer.parseInt((String)parametros.get("94")) ;
/*
	if((objUsuario.getTipo() == 3) || (objUsuario.getTipo() == 4) || (objUsuario.getTipo() == 5)|| (objUsuario.getTipo() == 6)){
		if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
			for (int i = 0; i < participantes.size(); i++)
			{
				boolean tieneMovExtraordinarios = false;

				for (int j = 0; j < participantesMovExtraordinarios.size(); j++)
				{
					ObjListaParticipantes objListaParticipantes= (ObjListaParticipantes)(participantes.elementAt(i));
					ObjParticipante objParticipante = (ObjParticipante)participantesMovExtraordinarios.get(j);

					if(objListaParticipantes.getIdParticipante() == objParticipante.getIdParticipante())
					{
						tieneMovExtraordinarios = true;
						break;
					}
				}
				if (!tieneMovExtraordinarios)
				{
					participantes.remove(i--);
				}
			}
		}
	}*/
	long longfechaUltimoMovineto=new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);
	String FechaUltimoMovimiento=HerramientasFecha.convierteLongACadenaCorta(longfechaUltimoMovineto);
%>
<script src= "../ocultaComponentes.js" type="text/javascript"></script>
<script type="text/javascript">

var reportesFiniquito = 0;
var reportesEstadoCta = 0;

function validaCombo(Objeto)
	{
		var id = Objeto.value;

		showElemento('busqueda');

		if(id == "porNombre")
		{
			show_hide_Elemento(id,'porClave')
			hideElemento('porTodos')
		}
		else if(id == "porClave")
		{
			show_hide_Elemento(id,'porNombre')
			hideElemento('porTodos')
		}
		else if((id == "0"))
		{
			hideElemento('busqueda')
			hideElemento('porTodos')
		}
		else if(id == "porTodos")
		{
			hideElemento('busqueda')
                        hideElemento('porTodos')
                        showElemento('ruedita');
                        document.getElementById("forma1").submit();
		}

		document.forms[0].criterio.value = "";
	}

	function validaBusqueda()
	{
		var forma = document.forms[0];
		if(forma.criterio.value == "")
		{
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

function generaReporteFiniquitoTodos(pagina,grupoNombre,idUsuario,tipoUsuario,plan,idGrupo,tamanioPagina,type)
{
    var fechaSeleccionada=document.getElementById('fechaSeleccionada1');

if(plan=="2"){
    if(type=="web")
    {
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantesPP.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga=web'+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls")
    {
        parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantesPP.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="doc")
    {
        parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantesPP.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="pdf")
    {
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantesPP.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}else{
    if(type=="web")
    {
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga=web'+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls")
    {
        parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="doc")
    {
        parent.location='/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="pdf")
    {
        javascript:window.open('/sistemaFondos/participantesReportes/pagReporteFiniquitoTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&tipoUsuario='+tipoUsuario+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }

}
}
function generaReporteResumenTodos(pagina,grupoNombre,idUsuario,tipoUsuario,plan,idGrupo,tamanioPagina,type)
{
    var fechaSeleccionada=document.getElementById('fechaSeleccionada2');

    if(type=="web")
    {
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPPTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls")
    {
        parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPPTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="doc")
    {
        parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPPTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="pdf")
    {
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPPTodosParticipantes.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&tipoUsuario='+tipoUsuario+'&plan='+plan+'&idGrupo='+idGrupo+'&pagina='+pagina+'&tamanioPagina='+tamanioPagina+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}

function generaReporteFiniquitoIndividual(grupoNombre,idParticipante,idUsuario,plan,ran,type)
{
    var fechaSeleccionada=document.getElementById('fechaSeleccionadaReportes');

    if(type=="web")
    {
        javascript:window.open('/sistemaFondos/participantesReportes/estadoDeCuentaPP.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&idParticipante='+idParticipante+'&ran='+ran+'&plan='+plan+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls")
    {
        parent.location='/sistemaFondos/participantesReportes/estadoDeCuentaPP.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&idParticipante='+idParticipante+'&ran='+ran+'&plan='+plan+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="doc")
    {
        parent.location='/sistemaFondos/participantesReportes/estadoDeCuentaPP.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&idParticipante='+idParticipante+'&ran='+ran+'&plan='+plan+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value;
    }
    if(type=="pdf")
    {
        javascript:window.open('/sistemaFondos/participantesReportes/estadoDeCuentaPP.jsp?nombreGrupo='+grupoNombre+'&idUsuario='+idUsuario+'&idParticipante='+idParticipante+'&ran='+ran+'&plan='+plan+'&descarga='+type+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
}

function generaReporteResumenIndividual(idParticipante,idUsuario,plan,type)
{
    var fechaSeleccionada=document.getElementById('fechaSeleccionadaReportes');

    if(type=="web")
    {
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPP.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&plan='+plan+'&fechaSeleccionada='+fechaSeleccionada.value,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
    }
    if(type=="xls")
    {
        parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPP.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&plan='+plan+'&fechaSeleccionada='+fechaSeleccionada.value+'&descarga='+type;
    }
    if(type=="doc")
    {
		parent.location='/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPP.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&plan='+plan+'&fechaSeleccionada='+fechaSeleccionada.value+'&descarga='+type;
    }
    if(type=="pdf")
    {
        javascript:window.open('/sistemaFondos/participantesReportes/pagResumenEstadoDeCuentaPP.jsp?idParticipante='+idParticipante+'&idUsuario='+idUsuario+'&plan='+plan+'&fechaSeleccionada='+fechaSeleccionada.value+'&descarga='+type,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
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
</script>
</head>
<body onLoad="iniciaVista()">
<body>

<BR><BR>
<CENTER>
<form action="menuReportesParticipantesPP.jsp?pagina=<%=pagina%>" id="forma1" name="forma1">
<table align="center">
	<tr >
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
%>
<script src="../popcalendar.js"></script>
<div align="left">
	<ul>
		<li><A HREF="#" CLASS="lista" onClick="javascript:window.open('../participantesReportes/pagCartaBienvenidaUltimaAportacion.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=650, height=630 , left=10,top=10');return false">Ver las Cartas de Bienvenida de la última aportación.</a></li>
		<li><A HREF="#" CLASS="lista" onClick="javascript:window.open('../participantesReportes/pagCartaBienvenidaTodosParticipantes.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=650, height=630 , left=10,top=10');return false">Ver las Cartas de Bienvenida de todos los participantes.</a></li>
		<li><A HREF="reportesIndividualesPorBloquesPP.jsp?tasa=<%=parametros.get("8")%>&fechaFin=<%=parametros.get("2")%>&paginado=<%=paginado%>&fechaUltimoMovimiento=<%=FechaUltimoMovimiento%>" CLASS="lista">Reportes Individuales por bloques</A></li>
                <li><A HREF="reporteSegmentosDefinidos.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&paginado=<%=paginado%>&fechaUltimoMovimiento=<%=FechaUltimoMovimiento%>" CLASS="lista">Reportes por Segmentos Definidos</A></li>
        <%if(!(plan.equals("2"))){%>
            <li><A HREF="#" CLASS="lista" onClick="javascript:window.open('../participantesReportes/pagDatosParticipantes.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Ver el estatus de todos los participantes</a></li>
		<%}%>
        <li><A HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/pagDatosParticipantesIndividual.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Ver Login y password de participantes</a></li>
		<%String isClasificacion=(String)parametros.get("93").toString().substring(0,2);
		if(isClasificacion.equals("Si")){
		%>
		<li><A HREF="filtrosClasificacion.jsp" CLASS="lista">Aplicar filtros de Clasificación</a></li>
		<%}%>
	</ul>
</div>
<%}%>
<%if(participantes.size() != 0)
{
%>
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
					<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="menuReportesParticipantesPP.jsp?pagina=<%=pagina+"&orden="+(orden.equals("claveParticipante ASC")?"claveParticipante DESC":"claveParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio%>">Clave<img border="0" src="../imagenes/flecha<%= orden.equals("claveParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
						<TD BGCOLOR="#1369A2"><A  CLASS="Subseccion2" HREF="menuReportesParticipantesPP.jsp?pagina=<%=pagina+"&orden="+(orden.equals("nombreParticipante ASC")?"nombreParticipante DESC":"nombreParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio%>">Nombre Participante<img border="0" src="../imagenes/flecha<%= orden.equals("nombreParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Carta de Usuario</TD>
						<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Personas Designadas</TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Beneficiarios Aportaciones</TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Beneficiarios Seguros</TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Seguros</TD>
						<%}%>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estado de Cuenta Individual</TD>
						<!--<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Estado de Cuenta</TD>-->
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Resumen Estado de Cuenta</TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Detalle de Movimientos</TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estatus</TD>
				</TR>
				<%	for (int i=0; i<participantes.size(); i++)
				{
				ObjListaParticipantes objListaParticipantes = new ObjListaParticipantes();
				objListaParticipantes = (ObjListaParticipantes)(participantes.elementAt(i));
				int est = objListaParticipantes.getEstatusCuenta();
				String estatus = "";
				if(est==1){ estatus = "aportó"; }
				else if(est==2){ estatus = "no aportó"; }
				else if(est==3 || est>300){ estatus = "liquidado"; }

				if(!(((objListaParticipantes.getClaveParticipante() == "999999999") | (objListaParticipantes.getNombre().equals("PARTICIPANTE EMPRESA"))) & ((String)parametros.get("59")).equals("4"))){
				%>
				<TR >
					<TD BGCOLOR="#C9E0ED" class="lista"><%=objListaParticipantes.getClaveParticipante()%></TD>
					<TD BGCOLOR="#C9E0ED" class="lista"><%=objListaParticipantes.getNombre()%></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onClick="javascript:window.open('../participantesReportes/pagCartaBienvenida.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=650, height=800 , left=10,top=10');return false">ver</A></TD>
					<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onClick="javascript:window.open('../participantesReportes/pagBeneficiariosUniversidades.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false">ver</A></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onClick="javascript:window.open('../participantesReportes/pagBeneficiariosAportaciones.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false">ver</A></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onClick="javascript:window.open('../participantesReportes/pagBeneficiariosSeguros.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false">ver</A></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onClick="javascript:window.open('../participantesReportes/pagSeguros.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false">ver</A></TD>
					<%}%>
					<!-- zzz -->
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
					<TD BGCOLOR="#C9E0ED" align="center">
						<A CLASS="lista" HREF="#" onClick="generaReporteDetalleIndividual('<%=objListaParticipantes.getIdParticipante()%>','<%=objUsuario.getIdUsuario()%>','web');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A>
						<A CLASS="lista" HREF="../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()%>&descarga=xls"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
						<A CLASS="lista" HREF="../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()%>&descarga=doc"><img alt="Word" src="../imagenes/doc_icon.gif" border="0" /></A>
					</TD>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista"><%=estatus%></A></TD>
				</TR>
				<%}}%>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
	<TR >
	<%
	if( (new sis.ejb.AccesoEJB().inicializaEjbParticipantes().siEncontroPagina(objGrupo.getIdGrupo(),plan,pagina-1, tamanioDePagina)) && pagina > 0)
	{
		botonAnterior = "<A href='menuReportesParticipantesPP.jsp?pagina="+(pagina - 1)+"&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"'> <img  border='0' src='../imagenes/atras.gif' /> </A>";
	}
	if(new sis.ejb.AccesoEJB().inicializaEjbParticipantes().siEncontroPagina(objGrupo.getIdGrupo(),plan,pagina+1, tamanioDePagina) )
	{
		botonSiguiente = "<A href='menuReportesParticipantesPP.jsp?pagina="+(pagina + 1)+"&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"'><img  border='0' src='../imagenes/siguiente.gif' /> </A>";
	}

	for(int j=0; j < numeroDePaginas; j++)
	{
		if(pagina == j)
		{
			paginador = paginador.concat(" <font color='#90A38A' size='2'><b>"+(j+1) + "</b></font>");
		}
		else
		{
			paginador = paginador.concat(" <A href='menuReportesParticipantesPP.jsp?pagina=" + j + "&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"'>" + (j+1) + "</A>");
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
</CENTER>
</form>
<%@ include file="../operacion/base.jsp" %>
