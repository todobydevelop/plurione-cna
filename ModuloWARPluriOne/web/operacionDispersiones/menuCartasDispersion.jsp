<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*,sis.dat.*" session="true"%>
<%

String operacion = request.getParameter("operacion");
String tipoLiq = request.getParameter("tipoLiq");
String tipo = request.getParameter("tipo");
String formaIngreso = request.getParameter("formaIngreso");

String revision = "";
NegPrestamos negPrestamos = new NegPrestamos();
NegPrestamos.VerificaPosibilidadPrestamo verifica = negPrestamos.new VerificaPosibilidadPrestamo();
%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String numPlan = (String) session.getAttribute("plan");
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());


if(formaIngreso.equals("0")){

    int pagina = 0;
	String orden = "nombreParticipante ASC";
	int tamanioDePagina = 0;
	int numeroDePaginas = 0;
	String botonAnterior = "";
	String botonSiguiente = "";
	String paginador = "";
	String criterioDeBusqueda = "";
	String criterio = "";
	Vector participantes = new Vector();


    tamanioDePagina = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().numeroParticipantesActivos(objGrupo.getIdGrupo(), plan);

	//tamanioDePagina = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().numeroParticipantesActivos(objGrupo.getIdGrupo(), plan);
    sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

	if(null != request.getParameter("pagina")) pagina = Integer.parseInt(request.getParameter("pagina"));
	if(null != request.getParameter("orden") ){
		orden = request.getParameter("orden");
		if(request.getParameter("orden").equals(""))orden = "nombreParticipante ASC";
	}
	if(null != request.getParameter("buscar"))
	criterioDeBusqueda = request.getParameter("buscar");

	if(null != request.getParameter("criterio"))
	criterio = request.getParameter("criterio").trim().toUpperCase();

    sis.ejb.EjbMovimientosRemote emr = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
    Hashtable totalesParticipante = null;
    Vector tipoDeMovimientos = (Vector)emr.obtieneTipoDeMovimientos(objGrupo.getIdGrupo(),plan);

    Hashtable elementoDispersiones = null;
    String idTemp = null;
    String datosFinales = null;

    Vector cuentasDuplicadas = new Vector();

    if(session.getAttribute("ArchivoDispersiones") != null){
        elementoDispersiones = (Hashtable)session.getAttribute("ArchivoDispersiones");
        Enumeration e = elementoDispersiones.keys();
        StringBuffer datos = new StringBuffer();

        while(e.hasMoreElements()){
            datos.append((String) e.nextElement());
            datos.append(",");
        }
        datosFinales = datos.substring(0,datos.length()-1);
        //session.removeAttribute("ArchivoDispersiones");
    }
    if(criterioDeBusqueda.equals("especifico")){

        totalesParticipante		= new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenSaldosParticipanteActivosDisp(new Date().getTime(),objGrupo.getIdGrupo(),numPlan,objUsuario.getTipo(),parametros,tipoDeMovimientos,"0","0",orden,datosFinales);
        participantes = (Vector)totalesParticipante.get("cuentasActivas");
    }else{
	if(objUsuario.getTipo() == 5||objUsuario.getTipo() == 6){
       if (!criterioDeBusqueda.equals("")){
        if(!criterioDeBusqueda.equals("porTodos")){
          participantes = epr.traerTodosParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,criterioDeBusqueda,criterio,orden,sis.neg.NegConstantes.EstatusParticipantes.idsParticipantesActivos);
          numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerNumeroDePaginasDepositosExtraordinarios(tamanioDePagina,objGrupo.getIdGrupo(), plan);
        }else{
          participantes = epr.traerTodosParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,orden,sis.neg.NegConstantes.EstatusParticipantes.idsParticipantesActivos);
          numeroDePaginas = epr.traerNumeroDePaginasDepositosExtraordinarios(tamanioDePagina,objGrupo.getIdGrupo(), plan);
        }
      }
	}else{
      if (!criterioDeBusqueda.equals("")){
        if(!criterioDeBusqueda.equals("porTodos")){
            if(criterioDeBusqueda.equals("porNombre")){
                totalesParticipante		= new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenSaldosParticipanteActivosAFecha(new Date().getTime(),objGrupo.getIdGrupo(),numPlan,objUsuario.getTipo(),parametros,tipoDeMovimientos,criterio,"0",orden,"0");
            }else{
                totalesParticipante		= new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenSaldosParticipanteActivosAFecha(new Date().getTime(),objGrupo.getIdGrupo(),numPlan,objUsuario.getTipo(),parametros,tipoDeMovimientos,"0",criterio,orden,"0");
            }
            participantes = (Vector)totalesParticipante.get("cuentasActivas");
            numeroDePaginas = epr.traerNumeroDePaginas(tamanioDePagina,objGrupo.getIdGrupo(), plan, criterioDeBusqueda, criterio);
        }else{
            totalesParticipante		= new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenSaldosParticipanteActivosAFecha(new Date().getTime(),objGrupo.getIdGrupo(),numPlan,objUsuario.getTipo(),parametros,tipoDeMovimientos,"0","0",orden,"0");
            participantes = (Vector)totalesParticipante.get("cuentasActivas");
            numeroDePaginas = epr.traerNumeroDePaginas(tamanioDePagina,objGrupo.getIdGrupo(), plan);
        }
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
	}else if(criterioDeBusqueda.equals("porTodos"))
	{
		estiloTodos="display: block";  //muestra el boton mostrar todos
	}

%>
<script src= "../ocultaComponentes.js" type="text/javascript"></script>
<script type="text/javascript">

var reportesFiniquito = 0;
var reportesEstadoCta = 0;
function enviaValores(plan,tipo,operacion,tipoLiq){

	var arraye=document.getElementsByName("checkbuton");
	var enviar=0;
	//alert(arraye.length);
	for(var i=0;i<arraye.length;i++){
		if(arraye[i].checked){
			enviar= enviar+1;
		}
	}
	if(enviar>0){
		parent.location="listasParticipantesCarta.jsp?plan="+plan+"&tipo="+tipo+"&operacion="+operacion+"&tipoLiq="+tipoLiq;
		document.form1.method="post"
                document.form1.action="menuCartasDispersion.jsp?pagina=<%=pagina%>"
                document.form1.submit();
	}else{
	alert("Debe seleccionar al menos un participante.");
	}

}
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
			showElemento('porTodos')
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
	function ChequearTodos(chkbox)
	{
		for (var i=0;i < document.forms["form1"].elements.length;i++)
		{
			var elemento = document.forms[0].elements[i];
			if (elemento.type == "checkbox")
			{
				elemento.checked = chkbox.checked
			}
		}
	}

function enviarFormulario (chkbox){
    if(checkvalidate(chkbox)){
        submit();
    }else{
        window.alert("Se debe de saleccionar al menos un participante");
    }
}

</script>

</head>
<body>
<BR><BR>
<%
String lista[] = null;
if(null != request.getParameterValues("checkbuton"))
{
lista = request.getParameterValues("checkbuton");


%>
<%if(pagina>0&lista.length>0){%>
<jsp:forward page="listasParticipantesCarta.jsp?plan=<%=numPlan%>">
	<jsp:param name="checkbuton" value="<%=lista%>"/>
    <jsp:param name="tipo" value="<%=tipo%>"/>
    <jsp:param name="operacion" value="<%=operacion%>"/>
    <jsp:param name="tipoLiq" value="<%=tipoLiq%>"/>
</jsp:forward>
<%}else if(pagina==0&lista.length>0){%>
<jsp:forward page="listasParticipantesCarta.jsp">
	<jsp:param name="checkbuton" value="<%=lista%>"/>
        <jsp:param name="plan" value="<%=numPlan%>"/>
        <jsp:param name="tipo" value="<%=tipo%>"/>
        <jsp:param name="operacion" value="<%=operacion%>"/>
        <jsp:param name="tipoLiq" value="<%=tipoLiq%>"/>
</jsp:forward>
<%}
}




%>
<form name="form1" action="menuCartasDispersion.jsp?pagina=<%=pagina%>" method="POST">
<CENTER>
<table align="center">
	<tr >
		<TD CLASS="campo">Buscar por:</TD>
		<td><input type="hidden" name="plan" value="<%=plan%>" /><input type="hidden" name="tipo" value="<%=tipo%>" /><input type="hidden" name="operacion" value="<%=operacion%>" /><input type="hidden" name="tipoLiq" value="<%=tipoLiq%>" /><input type="hidden" name="formaIngreso" value="<%=request.getParameter("formaIngreso")%>" />
			<select name="buscar" onChange="validaCombo(this)">
				<option value="0" selected>- Seleccione -</option>
				<option value="porTodos" <%if(criterioDeBusqueda.equals("porTodos")){%>selected<%}%>> Todos </option>
				<option value="porNombre" <%if(criterioDeBusqueda.equals("porNombre")){%>selected<%}%>> Nombre </option>
				<option value="porClave" <%if(criterioDeBusqueda.equals("porClave")){%>selected<%}%>> Clave </option>
			</select>
		</td>
		<TD><input type="submit" value="Mostrar" id="porTodos" style="<%=estiloTodos%>"></TD>
	</tr>
</table>

<div id="busqueda" style="<%=estiloBusqueda%>" >
	<table border=0 align=center >
		<tr>
			<TD CLASS="campo" id="porNombre" style="<%=estiloNombre%>">Nombre:</TD>
			<TD CLASS="campo" id="porClave" style="<%=estiloClave%>">Clave:</TD>
			<TD><input name="criterio" type="text" size="20" value="<%=criterio%>"></TD>
				<TD><input type="submit" value="Buscar"></TD>
		</tr>
	</table>
</div>
<%if(participantes.size() != 0){%>
<TABLE  BGCOLOR="#0089CF" width="70%">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARTICIPANTES PARA DISPERSION</B></TD></TR>
	<%if(criterioDeBusqueda.equals("porTodos")){ %>
	<TR>
		<TD align="left" BGCOLOR="#FFFFFF" class="lista">
			<input type="checkbox" name="checkbox11" value="checkbox" onClick="ChequearTodos(this);"> Seleccionar todos los participantes</TD>
	</TR>
	<%}%>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<td BGCOLOR="#1369A2" CLASS="Subseccion2"  align="center">#</td>
					<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="menuCartasDispersion.jsp?pagina=<%=pagina+"&orden="+(orden.equals("claveParticipante ASC")?"claveParticipante DESC":"claveParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"&plan="+plan+"&tipo="+tipo+"&operacion="+operacion+"&tipoLiq="+tipoLiq%>">Clave<img border="0" src="../imagenes/flecha<%= orden.equals("claveParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>" alt=""/></A></TD>
						<TD BGCOLOR="#1369A2"><A  CLASS="Subseccion2" HREF="menuCartasDispersion.jsp?pagina=<%=pagina+"&orden="+(orden.equals("nombreParticipante ASC")?"nombreParticipante DESC":"nombreParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"&plan="+plan+"&tipo="+tipo+"&operacion="+operacion+"&tipoLiq="+tipoLiq%>">Nombre Participante<img border="0" src="../imagenes/flecha<%= orden.equals("nombreParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>" alt=""/></A></TD>

                                                <%if(tipo.equals("0")){%>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
                        <%}else{%>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto m&aacute;ximo a prestar</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto prestado</TD>
                        <%}%>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">CLABE</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Banco</TD>
                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Seleccion</TD>
                        <input type="hidden" name="tipo" value="<%=tipo%>">
				</TR>
				<%
                    double saldoParticipante = 0;
                    double acumulado = 0;
                    Hashtable bancos = epr.traerBancos();
                    //Hashtable movsParticipantes = emr.obtenSaldosParticipantesFA(participantes, objGrupo.getIdGrupo());
                    boolean montoNegativo = false;

                    Hashtable participantesRepetidos = new Hashtable();

                    for (int i=0; i< participantes.size(); i++){
                        ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)participantes.elementAt(i);

					%>
				<TR>
					<TD BGCOLOR="#C9E0ED" class="lista" ALIGN="right"><%=i+1%></TD>
					<TD BGCOLOR="#C9E0ED" class="lista" ALIGN="right"><%=osmfa.identificadorReporte%></TD>
					<TD BGCOLOR="#C9E0ED" class="lista"><%=osmfa.nombre%></TD>
                    <%if(tipo.equals("0")){%>
                    <%if(osmfa.getSaldo() <= 0){montoNegativo = true;%>
                    <TD BGCOLOR="#FFE0ED" class="lista" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.getSaldo())%></TD>
                    <%}else{montoNegativo = false;%>
                    <TD BGCOLOR="#C9E0ED" class="lista" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfa.getSaldo())%></TD>
                    <%}}else{
                        ObjParticipante objParticipante=(ObjParticipante)epr.buscaParticipante(Integer.parseInt(osmfa.idParticipante));
                        //sis.dat.DatInformacionParticipante dip = (sis.dat.DatInformacionParticipante)epr.traeInformacionParticipante(objParticipante.getIdParticipante());
                        revision = negPrestamos.validaPrestamo(objParticipante,numPlan,new java.util.Date().getTime());
                        if(revision.equals("")){
                            saldoParticipante = verifica.maximoAPrestar(objGrupo.getIdGrupo(),osmfa.getSaldo()-osmfa.aportacionExtraordinaria-osmfa.intAportacionExtraordinaria+osmfa.retiroExtraordinarias,objParticipante,new java.util.Date());
                            sis.dat.DatDispersionPres dip = null;
                            if(null != request.getParameter("formaIngresoReal")){
                            dip = (sis.dat.DatDispersionPres) elementoDispersiones.get(""+osmfa.identificadorReporte);
                           }
                           if(saldoParticipante<=0){
                    %>
                        <TD BGCOLOR="#FFE0ED" class="lista" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(saldoParticipante)%></TD>
                        <%}else{%>
                        <TD BGCOLOR="#C9E0ED" class="lista" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(saldoParticipante)%></TD>
                        <%}%>
                        <%if(null != request.getParameter("formaIngresoReal")){%>
                        <input type="hidden" name="montoPrestamos" value="<%=dip.getMonto()%>">
                        <TD BGCOLOR="#C9E0ED" class="lista" ALIGN="right"><%=dip.getMonto()%></TD>
                        <%}else{%>
                        <TD BGCOLOR="#C9E0ED" class="lista" ALIGN="right"><input type="text" name="montoPrestamos"> </TD>
                        <%}%>
                    <%}else{
                            saldoParticipante = verifica.maximoAPrestar(objGrupo.getIdGrupo(),osmfa.getSaldo()-osmfa.aportacionExtraordinaria-osmfa.intAportacionExtraordinaria+osmfa.retiroExtraordinarias,objParticipante,new java.util.Date());
                            sis.dat.DatDispersionPres dip = null;
                            if(null != request.getParameter("formaIngresoReal")){
                            dip = (sis.dat.DatDispersionPres) elementoDispersiones.get(""+osmfa.identificadorReporte);
                           }
                           if(saldoParticipante<=0){
                    %>
                        <TD BGCOLOR="#FFE0ED" class="lista" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(saldoParticipante)%></TD>
                        <%}else{%>
                        <TD BGCOLOR="#C9E0ED" class="lista" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(saldoParticipante)%></TD>
                        <%}%>
                        <%if(null != request.getParameter("formaIngresoReal")){%>
                        <input type="hidden" name="montoPrestamos" value="<%=dip.getMonto()%>">
                        <TD BGCOLOR="#C9E0ED" class="lista" ALIGN="right"><%=dip.getMonto()%></TD>
                        <%}else{%>
                        <TD BGCOLOR="#C9E0ED" class="lista" ALIGN="right"><input type="text" name="montoPrestamos"> </TD>
                        <%}%>


                    <%}}%>
                    <%if(osmfa.clabe == null){%>
                    <TD BGCOLOR="#FFE0ED" class="lista" ALIGN="right"><A href="modificarClabeYBanco.jsp?plan=<%=plan%>&idParticipante=<%=osmfa.idParticipante%>&nombre=<%=osmfa.nombre%>&tipo=<%=tipo%>&operacion=<%=operacion%>&tipoLiq=<%=tipoLiq%>&orden=<%=orden%>&buscar=<%=criterioDeBusqueda%>&criterio=<%=criterio%>&formaIngreso=<%=formaIngreso%>">SIN ESPECIFICAR</A></TD>
                    <%}else{
                        if(!(null != participantesRepetidos.get(osmfa.clabe)) ){
                    %>
                    <TD BGCOLOR="#C9E0ED" class="lista" ALIGN="right"><A href="modificarClabeYBanco.jsp?plan=<%=plan%>&idParticipante=<%=osmfa.idParticipante%>&nombre=<%=osmfa.nombre%>&tipo=<%=tipo%>&operacion=<%=operacion%>&tipoLiq=<%=tipoLiq%>&orden=<%=orden%>&buscar=<%=criterioDeBusqueda%>&criterio=<%=criterio%>&formaIngreso=<%=formaIngreso%>"><%=osmfa.clabe%></A></TD>
                    <%}else{cuentasDuplicadas.addElement(osmfa.clabe); %>
                    <TD BGCOLOR="#FFFF66" class="lista" ALIGN="right"><A href="modificarClabeYBanco.jsp?plan=<%=plan%>&idParticipante=<%=osmfa.idParticipante%>&nombre=<%=osmfa.nombre%>&tipo=<%=tipo%>&operacion=<%=operacion%>&tipoLiq=<%=tipoLiq%>&orden=<%=orden%>&buscar=<%=criterioDeBusqueda%>&criterio=<%=criterio%>&formaIngreso=<%=formaIngreso%>"><%=osmfa.clabe%></A></TD>
                    <%

                    }participantesRepetidos.put(osmfa.clabe, osmfa.clabe);}%>
                    <%if(osmfa.banco == null){%>
                    <TD BGCOLOR="#FFE0ED" class="lista" ALIGN="right"><A href="modificarClabeYBanco.jsp?plan=<%=plan%>&idParticipante=<%=osmfa.idParticipante%>&nombre=<%=osmfa.nombre%>&tipo=<%=tipo%>&operacion=<%=operacion%>&tipoLiq=<%=tipoLiq%>&orden=<%=orden%>&buscar=<%=criterioDeBusqueda%>&criterio=<%=criterio%>&formaIngreso=<%=formaIngreso%>">SIN ESPECIFICAR</A></TD>
                    <%}else{%>
                    <TD BGCOLOR="#C9E0ED" class="lista" ALIGN="right"><A href="modificarClabeYBanco.jsp?plan=<%=plan%>&idParticipante=<%=osmfa.idParticipante%>&nombre=<%=osmfa.nombre%>&tipo=<%=tipo%>&operacion=<%=operacion%>&tipoLiq=<%=tipoLiq%>&orden=<%=orden%>&buscar=<%=criterioDeBusqueda%>&criterio=<%=criterio%>&formaIngreso=<%=formaIngreso%>"><%=bancos.get(osmfa.banco)%></A></TD>
                    <%}%>


                    <TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" <%if(criterioDeBusqueda.equals("especifico")){%> checked <%}%> name="checkbuton" value="<%=osmfa.idParticipante%>" <%if(null == osmfa.banco | "null".equals(osmfa.banco) | null == osmfa.clabe | montoNegativo == true ){%>disabled<%}%>/></TD>
                    <%}%>
				</TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>

                    <%if(cuentasDuplicadas.size() > 0){%>
                    <TR>
                        <TD bgcolor="#FFFF66" class="textoMensaje" COLSPAN="2"><strong>NOTA:</strong>
                            Las siguientes cuentas Clabe se encuentran duplicadas:
                        </TD>
                    </TR>
                    <%}%>
                    <%for(int i=0; i<cuentasDuplicadas.size(); i++){%>
                    <TR>
                        <TD bgcolor="#FFFFFF" class="textoMensaje" COLSPAN="2">
                            <%=(String)cuentasDuplicadas.elementAt(i)%>
                        </TD>
                    </TR>
                    <%}%>
	<tr>
		<td BGCOLOR="#FFFFFF" align="right">
			<input type="image" src="../imagenes/botonContinuar.gif" name="actualizar" onclick='enviaValores(<%=plan%>,<%=tipo%>,<%=operacion%>,"<%=tipoLiq%>")' >
		</td>
	</tr>
</TABLE>
<%}%>
</CENTER>
</form>
<%}else{

    String textoAyuda = "El archivo deberá elaborarse en formato de texto (txt, csv, ...) y el orden de los campos deberá de ser el siguiente: \"idParticipante";
    if(request.getParameter("tipo").equals("1")) textoAyuda +=",monto";
    textoAyuda +="\"";

%>

<script language="javascript">
    <!--
    function muestraAyuda(mostrar){
        if(mostrar){
            document.getElementById('mostrarAyuda').style.visibility='visible';
        }else{
            document.getElementById('mostrarAyuda').style.visibility='hidden';
        }
    }

    -->
</script>
<BR>
<BR>
<CENTER>
    <form name="validacionDatos" id="validacionDatos" action="validarArchivoCartasDispersion.jsp" method="POST" enctype="multipart/form-data" >
        <TABLE width="40%" BGCOLOR="#0089CF">
            <TR>
                <TD CLASS="Subseccion">&nbsp;&nbsp;
                    <B>DISPERSI&Oacute;N POR ARCHIVO - <%if(tipo.equals("0")){%>LIQUIDACION<%}else{%>PRESTAMO<%}%></B>
                </TD>
            </TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <table align="center">
                        <input type="hidden" name="tipoLiq" value="<%=tipoLiq%>">
                        <input type="hidden" name="plan" value="<%=numPlan%>">
                        <input type="hidden" name="tipo" value="<%=tipo%>">
                        <input type="hidden" name="operacion" value="<%=operacion%>">
                        <tr id="mostrarArchivo">
                            <td class="lista">Archivo :</td>
                            <td><input type="file" name="archivo" id="file"/></td>
                            <td><img src="../imagenes/ayuda.jpg" width="20" height="20" onmouseover="muestraAyuda(true)" onmouseout="muestraAyuda(false)"/></td>
                        </tr>
                        <tr><td colspan="3"><div id="mostrarAyuda" class="Contenidos2" style="visibility:hidden" ><%=textoAyuda%></div></td></tr>
                        <tr><td align="center" colspan="3">
                                <input type="image" src="../imagenes/botonContinuar.gif" onclick="submit()">
                            </td></tr>
                    </table>
                </TD>
            </TR>
        </TABLE>
    </form>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>

