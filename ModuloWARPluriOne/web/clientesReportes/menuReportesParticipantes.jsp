<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
String parametrosFlash=(String)session.getAttribute("parametrosMenu");
String idGrupo = request.getParameter("idGrupo");

sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();
sis.ejb.EjbBitacoraDescripcionRemote ebdes = new sis.ejb.AccesoEJB().inicializaEjbBitacoraDescripcion();

	String planB = (String) session.getAttribute("plan");
        if(request.getParameter("idGrupo") == null){
	if(planB.equals("1"))
		request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf"+parametrosFlash);
	if(planB.equals("2"))
		request.setAttribute("swf", "../clientes/menuPlandePensionesCliente.swf"+parametrosFlash);
	if(planB.equals("3"))
		request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf"+parametrosFlash);
        }else{
            request.setAttribute("swf", "../operacion/centroVacio.swf"+parametrosFlash);
        }

%>
<%@ include file="../clientes/menu.jsp"%>
<%
        if(request.getParameter("idGrupo")!=null){
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
        }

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
	Hashtable parametros 		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	String parametroFechaFinDia=(String)parametros.get("92");

	if(request.getParameter("pagina") != null) pagina = Integer.parseInt(request.getParameter("pagina"));
	if((request.getParameter("orden") != null)){
		orden = request.getParameter("orden");
		if(request.getParameter("orden").equals(""))orden = "nombreParticipante ASC";
	}
    if((request.getParameter("buscar") != null) ){
     criterioDeBusqueda = request.getParameter("buscar");
    }
    if((request.getParameter("criterio") != null) )
      criterio = request.getParameter("criterio").trim().toUpperCase();

    if (!criterioDeBusqueda.equals("")){

        //SEGMENTOS
        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION ){
            if(!criterioDeBusqueda.equals("porTodos")){
                participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesGrupoPaginadoSeg(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,criterioDeBusqueda,criterio,orden,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes,(String)session.getAttribute("PatronClasificacion"));
                numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerNumeroDePaginasSeg(tamanioDePagina,objGrupo.getIdGrupo(), plan, criterioDeBusqueda, criterio,(String)session.getAttribute("PatronClasificacion"));
            }else{
                participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesGrupoPaginadoSeg(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,orden,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes,(String)session.getAttribute("PatronClasificacion"));
                numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerNumeroDePaginasSeg(tamanioDePagina,objGrupo.getIdGrupo(), plan,(String)session.getAttribute("PatronClasificacion"));
            }
        }else{
            if(!criterioDeBusqueda.equals("porTodos")){
                participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,criterioDeBusqueda,criterio,orden,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes);
                numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerNumeroDePaginas(tamanioDePagina,objGrupo.getIdGrupo(), plan, criterioDeBusqueda, criterio);
            }else{
                participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,orden,sis.neg.NegConstantes.EstatusParticipantes.idsTodosLosParticipantes);
                numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerNumeroDePaginas(tamanioDePagina,objGrupo.getIdGrupo(), plan);
            }
	}
    }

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

    Hashtable obtenerIdParticipantesConPrestamo = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerIdParticipantesConPrestamo(objGrupo.getIdGrupo(), plan);

    int paginado = Integer.parseInt((String)parametros.get("94")) ;
    long longfechaUltimoMovineto=new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);
    String FechaUltimoMovimiento=HerramientasFecha.convierteLongACadenaCorta(longfechaUltimoMovineto);

%>
<script src= "../ocultaComponentes.js" type="text/javascript"></script>
<script type="text/javascript">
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

    function generaCartaPagosUniversal(plan,idGrupo,type){
        if(type=="xls"){
            parent.location='/sistemaFondos/operacionReportes/reportePagosCalcUniversal.jsp?plan='+plan+'&idGrupo='+idGrupo+'&descarga='+type;
        }
        if(type=="pdf"){
            javascript:window.open('/sistemaFondos/operacionReportes/reportePagosCalcUniversal.jsp?plan='+plan+'&idGrupo='+idGrupo+'&descarga='+type,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        }
    }

    function enviaCronograma(id,nombre, idPrestamo, tasa, comision, numeroDePagos, formaDeDeposito){
        cad="../operacionPrestamos/cronogramasConLog.jsp?idParticipante="+id+"&nombre="+nombre+"&idPrestamo="+idPrestamo+"&grupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&opcion=completa";
        window.open(cad,'_blank','width=830,height=800,resizable=yes,scrollbars=yes,menubar=yes');
    }

    function enviaCronogramaLineal(id,nombre,idPrestamo){
        cad="../operacionPrestamos/cronogramaLineal.jsp?idParticipante="+id+"&nombre="+nombre+"&idPrestamo="+idPrestamo+"&grupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>";
        window.open(cad,'_blank','width=810,height=800,resizable=yes,scrollbars=yes,menubar=yes');
    }
    
    function reiniciarAcceso(id,nombre,idGrupo){
        cad="../participantesAcceso/reiniciarAcceso.jsp?idParticipante="+id+"&nombre="+nombre+"&idGrupo="+idGrupo;
        window.open(cad,'_blank','width=500,height=250,resizable=yes,scrollbars=yes,menubar=yes');
    }
    
    function generaDescarga(recurso){
	parent.location=recurso;
    }
    

</script>
<BR><BR>
<CENTER>
<form action="menuReportesParticipantes.jsp?pagina=<%=pagina%>&plan=<%=plan%>" id="forma1" name="forma1">
<div align="left">
<ul>
    <%if(objUsuario.getTipo() != sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION ){%>
    <li><A HREF="#" CLASS="lista" onClick="javascript:window.open('../participantesReportes/pagCartaBienvenidaUltimaAportacion.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=650, height=630 , left=10,top=10');return false">Ver las cartas de bienvenidas de la última aportación</a></li>
    <li><A HREF="#" CLASS="lista" onClick="javascript:window.open('../participantesReportes/pagCartaBienvenidaTodosParticipantes.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=650, height=630 , left=10,top=10');return false">Ver las cartas de usuario de todos los participantes</a></li>
    <%}%>
    <li><A HREF="reportesIndividualesPorBloques.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&tasa=<%=parametros.get("8")%>&fechaFin=<%=parametros.get("2")%>&paginado=<%=paginado%>&fechaUltimoMovimiento=<%=FechaUltimoMovimiento%>" CLASS="lista">Reportes Individuales por bloques</A></li>
    <li><A HREF="reporteSegmentosDefinidos.jsp?idGrupo=<%=objGrupo.getIdGrupo()%>&plan=<%=plan%>&paginado=<%=paginado%>&fechaUltimoMovimiento=<%=FechaUltimoMovimiento%>" CLASS="lista">Reportes por Segmentos Definidos</A></li>
    
    <%if(((String)parametros.get("248")).equals("Si")){%>
    <li><A HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/pagDatosParticipantesAdc.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Reporte de informaci&oacute;n participantes</a></li>
    <%}%>
    <li><A HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/pagDatosParticipantesIndividual.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Reporte de Login y Password</a></li>

    <%if(((String)(parametros.get("59"))).equals("6")){%>
    <li><A HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/reporteInfAdicional.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Información Adicional</a></li>
    <%}%>
    
    <%if(((String)(parametros.get("168"))).equals("Si")){%>
    <li><A HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/informacionDePrestamos.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Reporte de Pr&eacute;stamos con Id</a></li>
    <%}%>
    <%if(((String)(parametros.get("197"))).equals("Si")){%>
    <li>
        <a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/reporteDePrestamos.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Reporte de Pr&eacute;stamos</a>
    </li>
    <%}%>
    <%if(((String)(parametros.get("198"))).equals("Si")){%>
    <li>
        <a HREF="#" CLASS="lista" onClick="javascript:window.open('../clientesReportes/solicitudesParticipantes.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=no, location=no, directories=no, statusbar=no, menubar=no, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Verificar solicitudes de préstamos</a>
    </li>
    <%}%>
    
    <%if(((String)parametros.get("40")).equals("10")){%>
        <li><a HREF="#" CLASS="lista" onClick="javascript:window.open('../operacionReportes/reportePensionadas.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Reporte Pensionadas</a></li>
    <%}%>
    <%if(HerramientasStrings.contains((sis.neg.NegConstantes.mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))]),"Tasa variable sobre saldos insolutos")){
            if(((String) parametros.get("49")).equals(sis.neg.NegConstantes.INDICES_PARAMETROS[1])){
        %>
        <li><a HREF="#" CLASS="lista" onClick="javascript:window.open('/sistemaFondos/operacionReportes/reporteDescuentosTV.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false">Reporte general para descuentos de pr&eacute;stamos solicitados</a></li>
        <%}}%>
    <% if(((String) parametros.get("254")).equals("Si")){ %>
        <li><a href="#" class="lista" onclick="javascript:window.open('autorizarPrestamos.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');">Reporte de autorización de préstamos</a></li>
    <% } %>
    <%String isClasificacion=(String)parametros.get("185");
            if(isClasificacion.equals("Si")){

	%>
	<li><a HREF="filtrosClasificacion.jsp?plan=<%=plan%>" CLASS="lista">Aplicar filtros de Clasificación</a></li>
	<%}%>

    <%if(((String)parametros.get("40")).equals("8")){

   %>
    <li>
        <a HREF="#" CLASS="lista" onClick="javascript:window.open('/sistemaFondos/operacionReportes/reportePagosCalcUniversal.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>&descarga=web','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=900, height=630 , left=10,top=10');return false">Reporte de pagos Calculadora Universal <img alt="Word" src="../imagenes/ie_icon.gif" border="0" /></a>
        <A HREF="#" CLASS="lista" onClick="generaCartaPagosUniversal('<%=plan%>','<%=objGrupo.getIdGrupo()%>','pdf');return false"><img alt="PDF" src="../imagenes/pdf2.gif" border="0" /></A>
        <A HREF="#" CLASS="lista" onClick="generaCartaPagosUniversal('<%=plan%>','<%=objGrupo.getIdGrupo()%>','xls');return false"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0" /></A>
    </li>
    <%}%>
</ul>
</div>
<table align="center">
     <tr>
       <TD CLASS="campo">Buscar por:</TD>
	   <input type="hidden" name="plan" value="<%=plan%>">
       <td>
         <select name="buscar" onchange="validaCombo(this)">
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

<%if(participantes.size() != 0)
{%>

<script src="../popcalendar.js" type="text/javascript"></script>
<script type="text/javascript">
<!--
function generaDescarga(recurso, nFechas, type){
	var fecha = document.getElementById("fechaSeleccionada").value;
	var hiddenfecha=document.getElementById("hiddenfechaSeleccionada").value;
	var parametrofecha=Date.parse(hiddenfecha);
	var fechaCampo=Date.parse(fecha);
	recurso += "&descarga=" + type;
	if(fecha!=""){
		if(fechaCampo<=parametrofecha){
		recurso += "&fechaSeleccionada=" + fecha;
		}else{
		recurso += "&fechaSeleccionada=" + hiddenfecha;
		document.getElementById("hiddenfechaSeleccionada").value=hiddenfecha;
		}
	}
	//alert(recurso);
	parent.location=recurso;
}

function generaDescarga2(recurso, nFechas, type){
	var fecha = document.getElementById("fechaSeleccionada").value;
        var fecha2 = document.getElementById("hiddenfechaSeleccionada").value;
	recurso += "&descarga=" + type;
	if(fecha!=""){
		recurso += "&fechaSeleccionada=" + fecha + "&fechaSeleccionada2=" + fecha2;
	}
	alert(recurso);
	parent.location=recurso;
}
//-->
</script>

<TABLE BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARTICIPANTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<INPUT value="<%=parametroFechaFinDia%>" id="hiddenfechaSeleccionada" name="hiddenfechaSeleccionada"  type="hidden">
			<span class="lista">Fecha
			<INPUT size="10" value="<%=parametroFechaFinDia%>" id="fechaSeleccionada" name="fechaSeleccionada" readonly="readonly">
			<SCRIPT type="text/javascript">
                <!--
                if (!document.layers) {
                    document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, document.getElementById(\"fechaSeleccionada\"),  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                }
                //-->
			</SCRIPT>
			</span>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="menuReportesParticipantes.jsp?plan=<%=plan%>&pagina=<%=pagina+"&orden="+(orden.equals("claveParticipante ASC")?"claveParticipante DESC":"claveParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio%>">Clave<img border="0" src="../imagenes/flecha<%= orden.equals("claveParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
					<TD BGCOLOR="#1369A2"><A  CLASS="Subseccion2" HREF="menuReportesParticipantes.jsp?plan=<%=plan%>&pagina=<%=pagina+"&orden="+(orden.equals("nombreParticipante ASC")?"nombreParticipante DESC":"nombreParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio%>">Nombre Participante<img border="0" src="../imagenes/flecha<%= orden.equals("nombreParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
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
					<%}%>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estado de cuenta individual</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Resumen Estado de Cuenta</TD>
                                        <%if(((String)(parametros.get("168"))).equals("Si")){%>
                                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Reporte de Préstamos</TD>
                                        <%}%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Detalle de Movimientos</TD>
                    
                    <%if(((String)parametros.get("59")).equals("6")){%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Información Adicional</TD>
                    <%}%>
                    
                    <%if(((String)parametros.get("40")).equals("8")){%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Reporte de<BR>Préstamos Univ</TD>
                    <%}%>
                    <%if(((String)parametros.get("10")).equals("Si")){%>
                    <% if ( NegConstantes.MecanicaIntereses.mecanicasIntereses[Integer.parseInt((String) parametros.get("34"))] instanceof NegConstantes.tasaSobreSaldosInsolutos) {%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Simular préstamo - Tabla de Amortización</TD>
                    <%}}%>

                    <%if(((String)parametros.get("200")).equals("Si")){%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Cronogramas de pr&eacute;stamos solicitados</TD>
                    <%}%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Estatus</TD>
                    <%if(((String)parametros.get("212")).equals("Si")){%>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Reiniciar contraseña</TD>
                    <%}%>
                 </TR>
				<%
                for (int i=0; i<participantes.size(); i++){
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
					<TD BGCOLOR="#C9E0ED" class="lista" ><%=objListaParticipantes.getClaveParticipante()%></TD>
					<TD BGCOLOR="#C9E0ED" class="lista"><%=objListaParticipantes.getNombre()%></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagCartaBienvenida.jsp?plan=<%=plan%>&idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=650, height=800 , left=10,top=10');return false">ver</A></TD>
					<%if(((String)parametros.get("59")).equals("3")){%>
                                            <%if(((String)parametros.get("240")).equals("Si")){%>
                                            <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagBeneficiariosUniversidades.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false">ver</A></TD>
                                            <%}if(((String)parametros.get("241")).equals("Si")){%>
                                            <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagBeneficiariosAportaciones.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&tipoUsuario="+objUsuario.getTipo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false">ver</A></TD>
                                            <%}if(((String)parametros.get("242")).equals("Si")){%>
                                            <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagBeneficiariosSeguros.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false">ver</A></TD>
                                            <%}if(((String)parametros.get("243")).equals("Si")){%>
                                            <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagSeguros.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false">ver</A></TD>
                                            <%}%>
                                        <%}%>
                    <%if(plan.equals("2")){%>
					<TD BGCOLOR="#C9E0ED" align="center">
						<A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/estadoDeCuentaPP.jsp?nombreGrupo=<%=objGrupo.getNombre()%>&idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0"/></A>
						<A CLASS="lista" HREF="javascript:generaDescarga('../participantesReportes/estadoDeCuentaPP.jsp?nombreGrupo=<%=objGrupo.getNombre()%>&idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&ran="+Math.random()%>', 1, 'xls')" ><img alt="Excel" src="../imagenes/xls_icon.gif" border="0"/></A>
						<A CLASS="lista" HREF="javascript:generaDescarga('../participantesReportes/estadoDeCuentaPP.jsp?nombreGrupo=<%=objGrupo.getNombre()%>&idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&ran="+Math.random()%>', 1, 'doc')" ><img alt="Word" src="../imagenes/doc_icon.gif" border="0"/></A>
					</TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center">
						<A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagReporteFiniquito.jsp?nombreGrupo=<%=objGrupo.getNombre()%>&idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0"/></A>
						<A CLASS="lista" HREF="javascript:generaDescarga('../participantesReportes/pagReporteFiniquito.jsp?nombreGrupo=<%=objGrupo.getNombre()%>&idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&ran="+Math.random()%>', 1, 'xls')" ><img alt="Excel" src="../imagenes/xls_icon.gif" border="0"/></A>
						<A CLASS="lista" HREF="javascript:generaDescarga('../participantesReportes/pagReporteFiniquito.jsp?nombreGrupo=<%=objGrupo.getNombre()%>&idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&ran="+Math.random()%>', 1, 'doc')" ><img alt="Word" src="../imagenes/doc_icon.gif" border="0"/></A>
					</TD>
                    <%}%>
                    <%if(plan.equals("2")){%>
					<TD BGCOLOR="#C9E0ED" align="center">
						<A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagResumenEstadoDeCuentaPP.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=100,top=100');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0"/></A>
						<A CLASS="lista" HREF="javascript:generaDescarga('../participantesReportes/pagResumenEstadoDeCuentaPP.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0"/></A>
						<A CLASS="lista" HREF="javascript:generaDescarga('../participantesReportes/pagResumenEstadoDeCuentaPP.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>', 1, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0"/></A>
					</TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center">
						<A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagResumenEstadoDeCuentaFA.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=100,top=100');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0"/></A>
						<A CLASS="lista" HREF="javascript:generaDescarga('../participantesReportes/pagResumenEstadoDeCuentaFA.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0"/></A>
						<A CLASS="lista" HREF="javascript:generaDescarga('../participantesReportes/pagResumenEstadoDeCuentaFA.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>', 1, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0"/></A>
					</TD>
                    <%}%>

                    <%if(((String)(parametros.get("168"))).equals("Si")){%>
                                        <TD BGCOLOR="#C9E0ED" align="center">
						<A CLASS="lista" HREF="#" onClick="javascript:window.open('../participantesReportes/reporteDePrestamos.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idGrupo=<%=objGrupo.getIdGrupo()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=100,top=100');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" /></A>
					</TD>
                                        <%}%>


                    <%if(plan.equals("2")){%>
					<TD BGCOLOR="#C9E0ED" align="center">
						<A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=100,top=100');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0"/></A>
						<A CLASS="lista" HREF="javascript:generaDescarga2('../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0"/></A>
						<A CLASS="lista" HREF="javascript:generaDescarga2('../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>', 1, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0"/></A>
					</TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" align="center">
						<A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=100,top=100');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0"/></A>
						<A CLASS="lista" HREF="javascript:generaDescarga2('../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>', 1, 'xls')"><img alt="Excel" src="../imagenes/xls_icon.gif" border="0"/></A>
						<A CLASS="lista" HREF="javascript:generaDescarga2('../participantesReportes/pagReporteDeMovimientosFA.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>', 1, 'doc')"><img alt="Word" src="../imagenes/doc_icon.gif" border="0"/></A>
					</TD>
                    <%}%>
                    
                    <%if(((String)parametros.get("59")).equals("6")){%>
                    <TD BGCOLOR="#C9E0ED" align="center">
                        <A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/repInfoAdicional.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=400 , left=100,top=100');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0"/></A>
                    </TD>
                    <%}%>

                    <%if(((String)parametros.get("40")).equals("8")){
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

                    <%if(((String)parametros.get("10")).equals("Si")){%>
                    <% if ( NegConstantes.MecanicaIntereses.mecanicasIntereses[Integer.parseInt((String) parametros.get("34"))] instanceof NegConstantes.tasaSobreSaldosInsolutos) {%>
                    <TD BGCOLOR="#C9E0ED" align="center"><A HREF="#" CLASS="lista" onclick="javascript:window.open('../participantes/accesar.jsp?usr=<%=objListaParticipantes.getLogin()%>&psw=<%=objListaParticipantes.getPassword()%>&redirigir=true')">Ver</A></TD>
                    <%}}%>
                    

                    <%if(((String)parametros.get("200")).equals("Si")){
                     %>
                    <TD BGCOLOR="#C9E0ED" align="center">
                        <%if(obtenerIdParticipantesConPrestamo.containsKey(""+objListaParticipantes.getIdParticipante())){
                            Vector vecPrestamos = (Vector)obtenerIdParticipantesConPrestamo.get(""+objListaParticipantes.getIdParticipante());

                            if(vecPrestamos.size()>0){
                                for(int h=0; h<vecPrestamos.size();  h++){
                                    ObjInformacionPrestamo oip = (ObjInformacionPrestamo)vecPrestamos.get(h);
                        %>
                        <a href="#" onclick="enviaCronograma('<%=objListaParticipantes.getIdParticipante()%>','<%=objListaParticipantes.getNombre()%>','<%=oip.getId()%>')">Pr&eacute;stamo <%=oip.getId()%></a><br>
                        <%    }}
                        %>

                        <%}%>
                    </TD>
                    <%}%>
                    <TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista"><%=estatus%></A></TD>
                    <%if(((String)parametros.get("212")).equals("Si")){%>
                    <TD BGCOLOR="#C9E0ED" align="center"><a href="#" onclick="reiniciarAcceso('<%=objListaParticipantes.getIdParticipante()%>','<%=objListaParticipantes.getNombre()%>','<%=objGrupo.getIdGrupo()%>')">Reiniciar</a><br></TD>
                    <%}%>
		</TR>
		<%}%>
                <%}%>
	</TABLE>
	</CENTER>
	<BR>
        </TD>
	</TR>
    <TR >
      <%
      if( (new sis.ejb.AccesoEJB().inicializaEjbParticipantes().siEncontroPagina(objGrupo.getIdGrupo(),plan,pagina-1, tamanioDePagina)) && pagina > 0)
      {
        botonAnterior = "<A href='menuReportesParticipantes.jsp?plan="+plan+"&pagina="+(pagina - 1)+"&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"'> <img  border='0' src='../imagenes/atras.gif' /> </A>";
	  }
	  if(new sis.ejb.AccesoEJB().inicializaEjbParticipantes().siEncontroPagina(objGrupo.getIdGrupo(),plan,pagina+1, tamanioDePagina) )
      {
        botonSiguiente = "<A href='menuReportesParticipantes.jsp?plan="+plan+"&pagina="+(pagina + 1)+"&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"'><img  border='0' src='../imagenes/siguiente.gif' /> </A>";
	  }

	  for(int j=0; j < numeroDePaginas; j++)
      {
        if(pagina == j)
        {
          paginador = paginador.concat(" <font color='#90A38A' size='2'><b>"+(j+1) + "</b></font>");
		}
        else
        {
          paginador = paginador.concat(" <A href='menuReportesParticipantes.jsp?plan="+plan+"&pagina=" + j + "&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"'>" + (j+1) + "</A>");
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
<%@ include file="../clientes/base.jsp" %>