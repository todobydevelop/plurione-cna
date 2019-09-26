<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
	request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
}
if (((String) session.getAttribute("plan")).equals("2")) {
	request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
}

String ocultaNombre = "true";
String id = request.getParameter("id");
if((request.getParameter("ocultaNombre")!=null)) ocultaNombre = request.getParameter("ocultaNombre");

/*

*/
int idGrupo = Integer.parseInt(request.getParameter("idGrupo"));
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
	if((request.getParameter("orden") != null))
	{
		orden = request.getParameter("orden");
		if(request.getParameter("orden").equals(""))orden = "nombreParticipante ASC";
	}
	if((request.getParameter("buscar") != null) )
	criterioDeBusqueda = request.getParameter("buscar");

	if((request.getParameter("criterio") != null) )
	criterio = request.getParameter("criterio").trim().toUpperCase();

	if ((!criterio.equals("")) && (!criterioDeBusqueda.equals("")))
	{
		participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesGrupoPaginado(idGrupo,(String) session.getAttribute("plan"),pagina,tamanioDePagina,criterioDeBusqueda,criterio,orden);
		numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerNumeroDePaginas(tamanioDePagina,idGrupo, (String) session.getAttribute("plan"), criterioDeBusqueda, criterio);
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
		participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesGrupoPaginado(idGrupo,(String) session.getAttribute("plan"),pagina,tamanioDePagina,orden);
		numeroDePaginas = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerNumeroDePaginas(tamanioDePagina,idGrupo, (String) session.getAttribute("plan"));
		estiloTodos="display: block";  //muestra el boton mostrar todos
	}

%>
<%@include file="../operacion/menu.jsp"%>
<%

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
<CENTER>
	<BR>
	<BR>
	<TABLE width="60%" BGCOLOR="#0089CF" align="center">
		<TR>
			<TD CLASS="Subseccion">&nbsp;&nbsp;
				<B>INCIDENCIAS</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
					<CENTER>
						<form action="buscaParticipantes.jsp">
						<input type="hidden" name="idGrupo" value="<%=idGrupo%>" />
						<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
							<tr>
								<input type="hidden" name="ocultaNombre" value="false">
								<td class="texto" align="center">ID a buscar:</td>
							</tr>

<form action="menuReportesParticipantesFA.jsp?pagina=<%=pagina%>">
<table align="center">
     <tr >
       <TD CLASS="campo">Buscar por:</TD>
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

<%if(participantes.size()>0){ %>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARTICIPANTES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="buscaParticipantes.jsp?idGrupo=<%=idGrupo%>&pagina=<%=pagina+"&orden="+(orden.equals("claveParticipante ASC")?"claveParticipante DESC":"claveParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio%>">Clave<img border="0" src="../imagenes/flecha<%= orden.equals("claveParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
					<TD BGCOLOR="#1369A2"><A  CLASS="Subseccion2" HREF="buscaParticipantes.jspidGrupo=<%=idGrupo%>&pagina=<%=pagina+"&orden="+(orden.equals("nombreParticipante ASC")?"nombreParticipante DESC":"nombreParticipante ASC")+"&buscar="+criterioDeBusqueda+"&criterio="+criterio%>">Nombre Participante<img border="0" src="../imagenes/flecha<%= orden.equals("nombreParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
				</TR>
				<%
				for (int i=0; i<participantes.size(); i++)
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
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#" onclick="javascript:window.open('registraIncidencias.jsp?nombre=<%=objListaParticipantes.getNombre()+"&expediente="+objListaParticipantes.getClaveParticipante()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=650 , left=10,top=10');"><%=objListaParticipantes.getClaveParticipante()%></A></TD>
					<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#" onclick="javascript:window.open('registraIncidencias.jsp?nombre=<%=objListaParticipantes.getNombre()+"&expediente="+objListaParticipantes.getClaveParticipante()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=1000, height=650 , left=10,top=10');"><%=objListaParticipantes.getNombre()%></A></TD>
</tr>
<%}%>
     <%
      if( (new sis.ejb.AccesoEJB().inicializaEjbParticipantes().siEncontroPagina(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),pagina-1, tamanioDePagina)) && pagina > 0)
      {
        botonAnterior = "<A href='buscaParticipantes.jsp?idGrupo="+idGrupo+"&pagina="+(pagina - 1)+"&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"'> <img  border='0' src='../imagenes/atras.gif' /> </A>";
	  }
	  if(new sis.ejb.AccesoEJB().inicializaEjbParticipantes().siEncontroPagina(objGrupo.getIdGrupo(),(String) session.getAttribute("plan"),pagina+1, tamanioDePagina) )
      {
        botonSiguiente = "<A href='buscaParticipantes.jsp?idGrupo="+idGrupo+"&pagina="+(pagina + 1)+"&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"'><img  border='0' src='../imagenes/siguiente.gif' /> </A>";
	  }

	  for(int j=0; j < numeroDePaginas; j++)
      {
        if(pagina == j)
        {
          paginador = paginador.concat(" <font color='#90A38A' size='2'><b>"+(j+1) + "</b></font>");
		}
        else
        {
          paginador = paginador.concat(" <A href='buscaParticipantes.jsp?idGrupo="+idGrupo+"&pagina=" + j + "&orden="+orden+"&buscar="+criterioDeBusqueda+"&criterio="+criterio+"'>" + (j+1) + "</A>");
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
			</center>
		</td>
	</TR>
</TABLE>
<%}%>
							<br>
						</TABLE>
						<br>
						</form>
					</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../operacion/base.jsp"%>
