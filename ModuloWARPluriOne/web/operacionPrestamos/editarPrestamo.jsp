<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<%
    ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
    ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
if (objUsuario != null) {
	String [] mecanicaIntereses = sis.neg.NegConstantes.mecanicaIntereses;

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");
	String fechaPrestamo = request.getParameter("fechaPrestamo");
	long fecha = Long.parseLong(fechaPrestamo);
	String lista = request.getParameter("lista");
    String monto = request.getParameter("monto");
    String plan = (String) session.getAttribute("plan");
    String idCuenta = request.getParameter("idCuenta");
	if(lista!=null){

	NegPrestamos negPrestamos = new NegPrestamos();

	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
	String tasa = (String) parametros.get("8");
	String comision = (String) parametros.get("9");
	boolean resultado = false;
	Hashtable validaPrestamo = new Hashtable();
	Vector idPartcicipantes = new Vector();
	Vector partcicipantes = new Vector();
	Vector validos = new Vector();
	Vector noValidos = new Vector();


	idPartcicipantes.addElement(lista);



	partcicipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesSeleccionadaPorId(idPartcicipantes,objGrupo.getIdGrupo());

	validaPrestamo = negPrestamos.validaParticipantes(partcicipantes,objGrupo.getIdGrupo(),plan,fecha);
	validos = (Vector)validaPrestamo.get("validos");
	noValidos = (Vector)validaPrestamo.get("noValidos");

	String cadTipo = null;
	String encabezado="Tasa %";

	if(HerramientasStrings.contains(mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))],"fija")){
		cadTipo=mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))] + " - " + (String) parametros.get("49");
		if("Interés Diferente por Préstamo".equals((String) parametros.get("49"))) encabezado="Interés";
	}else{
		cadTipo=mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))];
	}

	if(HerramientasStrings.contains(mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))],"Monto por préstamo por anticipado")) encabezado="Monto Interes";

	if(lista==null){
	%>
<jsp:forward page="../operacionPrestamos/listaParticipantes.jsp"></jsp:forward>
<%}else{%>
<html>
	<link rel="stylesheet" href="../general.css">
	<head>
	<title>Sistema</title>
	</head>
	<body topmargin="0">

	<TABLE CELLSPACING="0" CELLPADDING="0" BORDER="0" WIDTH="100%" HEIGHT="100%">
		<TR valign="top">
			<TD HEIGHT="100%" WIDTH="100%" valign="top" COLSPAN="3">
				<TABLE HEIGHT="100%" WIDTH="100%" CELLSPACING="0" CELLPADDING="0">
					<TR>
						<TD width="190" valign="top">

						</TD>
						<TD HEIGHT="100%" valign="top">
							<center>

<script language="javascript">
<!--
function LP_data(){
var key=window.event.keyCode;//codigo de tecla.
if (key < 46 || key > 57){//si no es numero
window.event.keyCode=0;//anula la entrada de texto.
}}
-->
</script>

<BR><BR>
<CENTER>
<form name="listaPrestamos" method="post" action="../operacionPrestamos/editarPrestamoAccion.jsp?ran?<%=Math.random()%>" >
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Modificar PRESTAMOS <%=cadTipo%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<%if(validos.size()>0){%>
			<TR>
				<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="8">Participantes V&aacute;lidos</TD>
			</TR>
			<TR>
				<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tasa</TD>
			</TR>
			<input type="hidden" name="fechaPrestamo" value="<%=fechaPrestamo%>">
			<input type="hidden" name="numeroParticipantes" value="<%=validos.size()%>">
			<input type="hidden" name="encabezado" value="<%=encabezado%>">
			<%	for (int i=0; i<validos.size(); i++){
					ObjParticipanteDescripcion objParticipanteDescripcion = (ObjParticipanteDescripcion)validos.elementAt(i);
					ObjParticipante objParticipante = objParticipanteDescripcion.getObjParticipante();
			%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
					<input type="hidden" name="idParticipante" value="<%=objParticipante.getIdParticipante()%>">
					<input type="hidden" name="montoMaximo" value="monto">
					<input type="hidden" name="nombre" value="<%=objParticipante.getNombre()%>">
                    <input type="hidden" name="idCuenta" value="<%=idCuenta%>">
					<input type="hidden" name="montito" value="<%=monto%>" size="8" onKeypress="LP_data()" >
                    <TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="tasa" value="<%=tasa%>" size="8" onKeypress="LP_data()" ></TD>
					<input type="hidden" name="numeroDePagos" value="<%=request.getParameter("numeroDePagos")%>" size="8" onKeypress="LP_data()" >
				</TR>
				<%}}
				if(noValidos.size()>0){
					%>
					<TR>
				<TD align="center" colspan="8">&nbsp;</TD>
					</TR>
					<TR>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="8">Participantes que no pueden solicitar pr&eacute;stamo.</TD>
					</TR>
					<TR>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="2">Nombre Participante</TD>
						<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center" colspan="6">Causa</TD>
					</TR>
					<%	for (int i=0; i<noValidos.size(); i++){
						ObjParticipanteDescripcion objParticipanteDescripcion = (ObjParticipanteDescripcion)noValidos.elementAt(i);
						ObjParticipante objParticipante = objParticipanteDescripcion.getObjParticipante();
			%>
				<TR>
					<TD BGCOLOR="#C9E0ED" CLASS="lista" colspan="2"><%=objParticipante.getNombre()%></TD>
					<TD BGCOLOR="#C9E0ED" align="center" colspan="6" class="lista"><%=objParticipanteDescripcion.getDescripcion()%></TD>
				</TR>
				<%}}%>
			</TABLE>
			<%if(validos.size()>0){%>
			<INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif" onclick="javascript:opener.location.reload(true);">
				<%}%>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%}}%>
</center><BR></TD></TR></TABLE></TD></TR><TR>
</TR>
</TABLE></body></html>

<%} else {
	response.sendRedirect("../clientes/entradaUsuario.jsp");
	%>
<%}%>
