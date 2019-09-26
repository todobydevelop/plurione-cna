<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
	String plan = request.getParameter("plan");
	if(plan.equals("1"))
		request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf");
	if(plan.equals("2"))
		request.setAttribute("swf", "../clientes/menuPlandePensionesCliente.swf");
	if(plan.equals("3")||plan.equals("4"))
		request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf");
%>
<%@ include file="../clientes/menu.jsp"%>

<%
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
	Vector participantesMovExtraordinarios = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenParticipantesConMovimientosExtraordinarios(objGrupo.getIdGrupo());

	if(request.getParameter("pagina") != null) pagina = Integer.parseInt(request.getParameter("pagina"));
	if((request.getParameter("orden") != null))
	{
		orden = request.getParameter("orden");
		if(request.getParameter("orden").equals(""))orden = "nombreParticipante ASC";
	}
    if((request.getParameter("buscar") != null) ){
     criterioDeBusqueda = request.getParameter("buscar");
    }
    if((request.getParameter("criterio") != null) )
      criterio = request.getParameter("criterio").trim().toUpperCase();

    if ((!criterio.equals("")) && (!criterioDeBusqueda.equals("")))
	{
		participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,criterioDeBusqueda,criterio,orden);
		numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerNumeroDePaginas(tamanioDePagina,objGrupo.getIdGrupo(), plan, criterioDeBusqueda, criterio);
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
		participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesGrupoPaginado(objGrupo.getIdGrupo(),plan,pagina,tamanioDePagina,orden);
		numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerNumeroDePaginas(tamanioDePagina,objGrupo.getIdGrupo(), plan);
		estiloTodos="display: block";  //muestra el boton mostrar todos
	}

/*
	if((objUsuario.getTipo() == 3) || (objUsuario.getTipo() == 4) || (objUsuario.getTipo() == 5)){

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
}}*/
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

</script>
<BR><BR>
<CENTER>
<form action="menuReportesParticipantes.jsp?pagina=<%=pagina%>&plan=<%=plan%>">
<table align="center">
     <tr >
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
	   <TD><input type="submit" value="mostrar" id="porTodos" style="<%=estiloTodos%>"></TD>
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
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARTICIPANTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="menuReportesParticipantes.jsp?plan=<%=plan%>&pagina=<%=pagina+"&orden="+(orden.equals("claveParticipante ASC")?"claveParticipante DESC":"claveParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio%>">Clave<img border="0" src="../imagenes/flecha<%= orden.equals("claveParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
						<TD BGCOLOR="#1369A2"><A  CLASS="Subseccion2" HREF="menuReportesParticipantes.jsp?plan=<%=plan%>&pagina=<%=pagina+"&orden="+(orden.equals("nombreParticipante ASC")?"nombreParticipante DESC":"nombreParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio%>">Nombre Participante<img border="0" src="../imagenes/flecha<%= orden.equals("nombreParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Carta de Usuario</TD>
						<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Personas Designadas</TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Beneficiarios Aportaciones</TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Beneficiarios Seguros</TD>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Seguros</TD>
						<%}%>
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Finiquito</TD>
						<!--<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Estado de Cuenta</TD>-->
						<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" >Resumen Estado de Cuenta</TD>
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
				%>
				<TR >
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objListaParticipantes.getClaveParticipante()%></A></TD>
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objListaParticipantes.getNombre()%></A></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagCartaBienvenida.jsp?plan=<%=plan%>&idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=650, height=800 , left=10,top=10');">ver</A></TD>
					<%if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){%>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagBeneficiariosUniversidades.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');">ver</A></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagBeneficiariosAportaciones.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&tipoUsuario="+objUsuario.getTipo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');">ver</A></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagBeneficiariosSeguros.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');">ver</A></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagSeguros.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&idGrupo="+objGrupo.getIdGrupo()+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');">ver</A></TD>
					<%}%>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagReporteFiniquito.jsp?nombreGrupo=<%=objGrupo.getNombre()%>&idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan+"&ran="+Math.random()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=800 , left=10,top=10');">ver</A></TD>
					<!--<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/estadoDeCuentaIndividualFA2sinMenus.jsp?idParticipante=<%//=objListaParticipantes.getIdParticipante()%>&idUsuario=<%//=objUsuario.getIdUsuario()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=yes, menubar=no, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=100,top=100');">ver</A></TD>-->
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../participantesReportes/pagResumenEstadoDeCuentaFA.jsp?idParticipante=<%=objListaParticipantes.getIdParticipante()%>&idUsuario=<%=objUsuario.getIdUsuario()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=100,top=100');">ver</A></TD>
					<TD BGCOLOR="#C9E0ED" align="center"><A CLASS="lista"><%=estatus%></A></TD>
				</TR>
				<%}%>
			</TABLE>
			<CENTER>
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
