<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
String parametrosFlash=(String)session.getAttribute("parametrosMenu");
String numPlan = request.getParameter("plan");
if(numPlan.equals("1")){
request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf?"+parametrosFlash);
}else if(numPlan.equals("3") | numPlan.equals("4")){
request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf?"+parametrosFlash);
}
%>
<%@ include file="../clientes/menu.jsp" %>
<%

	String mensajeArchivo = request.getParameter("mensajeArchivo");
	int pagina = 0;
	String orden = "nombreParticipante ASC";
	int tamanioDePagina = 20;
	int numeroDePaginas = 0;
	String botonAnterior = "";
	String botonSiguiente = "";
	String paginador = "";
	String criterioDeBusqueda = "";
	String criterio = "";

	Vector participantes = new Vector();
	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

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
       if (!criterioDeBusqueda.equals("")){
        if(!criterioDeBusqueda.equals("porTodos")){
          participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,criterioDeBusqueda,criterio,orden,sis.neg.NegConstantes.EstatusParticipantes.idsParticipantesActivos);
          numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerNumeroDePaginasDepositosExtraordinarios(tamanioDePagina,objGrupo.getIdGrupo(), plan);
        }else{
          participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,orden,sis.neg.NegConstantes.EstatusParticipantes.idsParticipantesActivos);
          numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerNumeroDePaginasDepositosExtraordinarios(tamanioDePagina,objGrupo.getIdGrupo(), plan);
        }
      }
	}else{
      if (!criterioDeBusqueda.equals("")){
        if(!criterioDeBusqueda.equals("porTodos")){
          participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,criterioDeBusqueda,criterio,orden,sis.neg.NegConstantes.EstatusParticipantes.idsParticipantesActivos);
          numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerNumeroDePaginas(tamanioDePagina,objGrupo.getIdGrupo(), plan, criterioDeBusqueda, criterio);
        }else{
          participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,orden,sis.neg.NegConstantes.EstatusParticipantes.idsParticipantesActivos);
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
	}else if(criterioDeBusqueda.equals("porTodos")){
		estiloTodos="display: block";
	}

%>
<script src= "../ocultaComponentes.js" type="text/javascript"></script>
<script type="text/javascript">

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
			showElemento('porTodos')
	}
		document.forms[0].criterio.value = "";
}

</script>
<BR><BR>
<CENTER>



<BR>
<form action="cambiarClabeYBanco.jsp?pagina=<%=pagina%>">
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">&nbsp;&nbsp;
				<B>Cambio de CLABE y Banco</B>
			</TD>
		</TR>
        <input type="hidden" name="plan" value="<%=plan%>">
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<CENTER><table align="center">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>Cambio de CLABE y Banco</B></TD>
	</TR>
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
<%if(participantes.size() != 0)
{
%>
<br>
<TABLE  BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARTICIPANTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">&nbsp;&nbsp;
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
				<TR>
					<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="cambiarClabeYBanco.jsp?pagina=<%=pagina+"&orden="+(orden.equals("claveParticipante ASC")?"claveParticipante DESC":"claveParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio%>&plan=<%=plan%>">Clave<img border="0" src="../imagenes/flecha<%= orden.equals("claveParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
					<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="cambiarClabeYBanco.jsp?pagina=<%=pagina+"&orden="+(orden.equals("nombreParticipante ASC")?"nombreParticipante DESC":"nombreParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio%>&plan=<%=plan%>">Nombre Participante<img border="0" src="../imagenes/flecha<%= orden.equals("nombreParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
                                        <TD BGCOLOR="#1369A2"><A CLASS="Subseccion2">Actualizar CLABE y Banco</A></TD>
				</TR>
				<%	for (int i=0; i<participantes.size(); i++)
				{
				ObjListaParticipantes objListaParticipantes = new ObjListaParticipantes();
				objListaParticipantes = (ObjListaParticipantes)(participantes.elementAt(i));

				if(!(((objListaParticipantes.getClaveParticipante() == "999999999") | (objListaParticipantes.getNombre().equals("PARTICIPANTE EMPRESA"))) & ((String)parametros.get("59")).equals("4"))){
				%>
				<TR >
					<TD BGCOLOR="#C9E0ED" class="lista"><%=objListaParticipantes.getClaveParticipante()%></TD>
					<TD BGCOLOR="#C9E0ED" class="lista"><%=objListaParticipantes.getNombre()%></TD>
                                        <TD BGCOLOR="#C9E0ED" class="lista"><div align="center"><a href="modificarClabeYBanco.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&nombre=<%=objListaParticipantes.getNombre()%>&plan=<%=plan%>&buscar=<%=criterioDeBusqueda%>&criterio=<%=criterio%>"><img src="../imagenes/botonActualizar.gif" width="100" height="15" border="0" /></a></div></TD>
				</TR>
				<%}}%>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
	<TR >
	<%
	if( (new sis.ejb.AccesoEJB().inicializaEjbParticipantes().siEncontroPagina(objGrupo.getIdGrupo(),plan,pagina-1, tamanioDePagina)) && pagina > 0){
		botonAnterior = "<A href='cambiarClabeYBanco.jsp?pagina="+(pagina - 1)+"&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"&plan="+numPlan+"'> <img  border='0' src='../imagenes/atras.gif' /> </A>";
	}
	if(new sis.ejb.AccesoEJB().inicializaEjbParticipantes().siEncontroPagina(objGrupo.getIdGrupo(),plan,pagina+1, tamanioDePagina) ){
		botonSiguiente = "<A href='cambiarClabeYBanco.jsp?pagina="+(pagina + 1)+"&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"&plan="+numPlan+"'><img  border='0' src='../imagenes/siguiente.gif' /> </A>";
	}

	for(int j=0; j < numeroDePaginas; j++){
		if(pagina == j){
			paginador = paginador.concat(" <font color='#90A38A' size='2'><b>"+(j+1) + "</b></font>");
		}else{
			paginador = paginador.concat(" <A href='cambiarClabeYBanco.jsp?pagina=" + j + "&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"&plan="+numPlan+"'>" + (j+1) + "</A>");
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
					<CENTER>
						<BR>


			</TD>
		</TR>
	</TABLE>
</form>
</CENTER>
<%@ include file="../clientes/base.jsp" %>