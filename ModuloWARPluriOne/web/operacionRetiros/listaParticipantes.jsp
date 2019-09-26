<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	Vector participantes = new Vector();

	String orden = "idParticipante ASC";

	if((request.getParameter("orden") != null))
	{
		orden = request.getParameter("orden");
		if(request.getParameter("orden").equals(""))orden = "nombreParticipante ASC";
	}

	participantes =  new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosParticipantesActivosDeUnGrupoConOrden(objGrupo.getIdGrupo(),plan,orden,null);
	long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
%>

<script>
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
</script>
<script src="../popcalendar.js" ></script>

<BR><BR>
<CENTER>
<FORM name="form1" method="post" action="../operacionRetiros/listaParticipantesRetiro.jsp">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RETIROS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<TR>
				<TD align="right" colspan="2" class="texto">Fecha</TD>
				<TD align="left" colspan="3"><input type="text" name="fecha" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" size="8" readonly="readonly" >
					<SCRIPT> <!--
					if (!document.layers) {
						document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, form1.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
					}//-->
					</SCRIPT>
				</TD>
			</TR>
			<TR>
				<TD align="left" colspan="4"><input type="checkbox" name="checkbox11" value="checkbox" onClick="ChequearTodos(this);"> Seleccionar todos los participantes</TD>
			</TR>
			<TR>
				<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="listaParticipantes.jsp?orden=<%=orden.equals("idParticipante ASC")?"idParticipante DESC":"idParticipante ASC" %>">Id<img border="0" src="../imagenes/flecha<%= orden.equals("idParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
				<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="listaParticipantes.jsp?orden=<%=orden.equals("claveParticipante ASC")?"claveParticipante DESC":"claveParticipante ASC" %>">Clave<img border="0" src="../imagenes/flecha<%= orden.equals("claveParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
				<TD BGCOLOR="#1369A2"><A CLASS="Subseccion2" HREF="listaParticipantes.jsp?orden=<%=orden.equals("nombreParticipante ASC")?"nombreParticipante DESC":"nombreParticipante ASC" %>">NombreParticipante<img border="0" src="../imagenes/flecha<%= orden.equals("nombreParticipante ASC")?"Abajo.JPG":"Arriba.JPG" %>"/></A></TD>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Solicitar Retiro</TD>
			</TR>
			<%	for (int i=0; i<participantes.size(); i++){
				ObjListaParticipantes objListaParticipantes = new ObjListaParticipantes();
				objListaParticipantes = (ObjListaParticipantes)(participantes.elementAt(i));
			%>
			<TR>
				<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objListaParticipantes.getIdParticipante()%></A></TD>
				<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objListaParticipantes.getClaveParticipante()%></A></TD>
				<TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=objListaParticipantes.getNombre()%></A></TD>
				<TD BGCOLOR="#C9E0ED" align="center"><input type="checkbox" name="lista" value="<%=objListaParticipantes.getIdParticipante()%>"></TD>
			</TR>
			<%}%>
			</TABLE>
			<INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
