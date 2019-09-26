<%@ page contentType="text/html" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String rutaArchivosPrepagos			= ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosPrepagos");

	Vector participantesNormal 			= new Vector();
	Vector participantesExcedido		= new Vector();
	Vector participantesSinPrestamo 	= new Vector();
	HerramientasFormato hf				= new HerramientasFormato();
	NumberFormat nf 					= NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df 					= (DecimalFormat) nf;
	String nombreArchivo				= request.getParameter("nombreArchivo");

	long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);

	Hashtable participantes = (Hashtable)session.getAttribute("ArchivoPrepagos");

        String segmentarPrestamos = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 168);
        
        ////////////////////if(segmentarPrestamos.equals("Si")){
        ////////////////////    participantesNormal = (Vector)participantes.get("participantesNormal");
        ////////////////////}else{
            participantesNormal = (Vector)participantes.get("participantesNormal");
            participantesExcedido = (Vector)participantes.get("participantesExcedido");
            participantesSinPrestamo = (Vector)participantes.get("participantesSinPrestamo");
            //System.out.println("33");
	////////////////////}
        session.removeAttribute("ArchivoPrepagos");
	double saldoCapital = 0.0, saldoIntereses = 0.0;
	df.applyPattern("$###,###,###,##0.00");


if(participantesNormal.size()<0 & participantesExcedido.size()<0 & participantesSinPrestamo.size()<0){
%>
<jsp:forward page="../operacionPrepagos/solicitarPorCSV.jsp"></jsp:forward>
<%}else{%>
<script src="../popcalendar.js" ></script>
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
<form name="listaPrepagos" method="post" action="../operacionPrepagos/confirmaListaParticipantesPrepago.jsp">
<input type="hidden" name="nombreArchivo" value="<%=rutaArchivosPrepagos+nombreArchivo%>"/>
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PAGOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD align="right" colspan="2" class="texto">Fecha</TD>
					<TD align="left" colspan="6"><input type="text" name="fecha" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" size="8" readonly="readonly" ><SCRIPT> <!--
					if (!document.layers) {
						document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, listaPrepagos.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
					}//-->
					</SCRIPT>
					</TD>
				</TR>
				<TR>
					<TD colspan="5">&nbsp;</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
                                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave</TD>
                                        <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id Préstamo</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Capital</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Intereses</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo Pr&eacute;stamos</TD>
				</TR>
				<input type="hidden" name="numeroParticipantesN" value="<%=participantesNormal.size()%>">
				<input type="hidden" name="numeroParticipantesE" value="<%=participantesExcedido.size()%>">
				<input type="hidden" name="numeroParticipantesSP" value="<%=participantesSinPrestamo.size()%>">
				<%
				for (int i=0; i<participantesNormal.size(); i++){
										if(i==0){%>
					<TR>
						<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" colspan="6"><b>Participantes Con Pr&eacute;stamo</b></TD>
					</TR>
				<%}
					ObjPrepago objPrepago = (ObjPrepago)(participantesNormal.elementAt(i));
				%>
					<TR>
						<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objPrepago.getNombre()%></TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objPrepago.getClaveParticipante()%></TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objPrepago.getIdReferencia()%></TD>
						<input type="hidden" name="idCuentaN<%=i%>" value="<%=objPrepago.getIdCuenta()%>">
                                                <input type="hidden" name="idReferenciaN<%=i%>" value="<%=objPrepago.getIdReferencia()%>">
						<input type="hidden" name="saldoPrestamoN<%=i%>" value="<%=objPrepago.getSaldoPrestamo()%>">
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" value="<%= objPrepago.getMontoCapital()%>" disabled="disabled" size="8" onKeypress="LP_data()" ></TD>
						<input type="hidden" name="montoNCapital<%=i%>" value="<%= objPrepago.getMontoCapital()%>"/>
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" value="<%= objPrepago.getMontoIntereses()%>" disabled="disabled" size="8" onKeypress="LP_data()" ></TD>
						<input type="hidden" name="montoNIntereses<%=i%>" value="<%= objPrepago.getMontoIntereses()%>"/>
						<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%=df.format(objPrepago.getSaldoPrestamo())%></TD>
					</TR>
					<%
					saldoCapital += objPrepago.getMontoCapital();
					saldoIntereses += objPrepago.getMontoIntereses();
				}%>

				<%for (int i=0; i<participantesExcedido.size(); i++){

										if(i==0){%>

					<TR>
						<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" colspan="6"><b>Participantes con Pago Excedido</b></TD>
					</TR>

				<%}
					ObjPrepago objPrepago = (ObjPrepago)(participantesExcedido.elementAt(i));
					%>
					<TR>
						<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objPrepago.getNombre()%></TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objPrepago.getClaveParticipante()%></TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objPrepago.getIdReferencia()%></TD>
						<input type="hidden" name="idCuentaE<%=i%>" value="<%=objPrepago.getIdCuenta()%>">
                                                <input type="hidden" name="idReferenciaE<%=i%>" value="<%=objPrepago.getIdReferencia()%>">
						<input type="hidden" name="saldoPrestamoE<%=i%>" value="<%=objPrepago.getSaldoPrestamo()%>">
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" value="<%= objPrepago.getMontoCapital()%>" disabled="disabled" size="8" onKeypress="LP_data()" ></TD>
						<input type="hidden" name="montoECapital<%=i%>" value="<%= objPrepago.getMontoCapital()%>"/>
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" value="<%= objPrepago.getMontoIntereses()%>" disabled="disabled" size="8" onKeypress="LP_data()" ></TD>
						<input type="hidden" name="montoEIntereses<%=i%>" value="<%= objPrepago.getMontoIntereses()%>"/>
						<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%=df.format(objPrepago.getSaldoPrestamo())%></TD>
					</TR>
					<%
					saldoCapital += objPrepago.getMontoCapital();
					saldoIntereses += objPrepago.getMontoIntereses();
				}%>


				<%for (int i=0; i<participantesSinPrestamo.size(); i++){

					if(i==0){%>

					<TR>
						<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" colspan="6"><b>Participantes Sin Pr&eacute;stamo</b></TD>
					</TR>

				<%}
					ObjPrepago objPrepago = (ObjPrepago)(participantesSinPrestamo.elementAt(i));
%>
					<TR>
						<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objPrepago.getNombre()%></TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objPrepago.getClaveParticipante()%></TD>
                                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objPrepago.getIdReferencia()%></TD>
						<input type="hidden" name="idCuentaSP<%=i%>" value="<%=objPrepago.getIdCuenta()%>">
                                                <input type="hidden" name="idReferenciaSP<%=i%>" value="<%=objPrepago.getIdReferencia()%>">
						<input type="hidden" name="saldoPrestamoSP<%=i%>" value="<%=objPrepago.getSaldoPrestamo()%>">
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" value="<%= objPrepago.getMontoCapital()%>" disabled="disabled" size="8" onKeypress="LP_data()" ></TD>
						<input type="hidden" name="montoSPCapital<%=i%>" value="<%= objPrepago.getMontoCapital()%>"/>
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" value="<%= objPrepago.getMontoIntereses()%>" disabled="disabled" size="8" onKeypress="LP_data()" ></TD>
						<input type="hidden" name="montoSPIntereses<%=i%>" value="<%= objPrepago.getMontoIntereses()%>"/>
						<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%=df.format(objPrepago.getSaldoPrestamo())%></TD>
					</TR>
					<%
					saldoCapital += objPrepago.getMontoCapital();
					saldoIntereses += objPrepago.getMontoIntereses();
				}%>

				<TR>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
					</TR>
					<TR>
						<TD CLASS="lista" align="center"><B>Monto</B></TD>
                                                <TD CLASS="lista" align="center"><B>&nbsp;</B></TD>
                                                <TD CLASS="lista" align="center"><B>&nbsp;</B></TD>
						<TD CLASS="lista" align="center"><B><%=df.format(saldoCapital)%></B></TD>
						<TD CLASS="lista" align="center"><B><%=df.format(saldoIntereses)%></B></TD>
						<td>&nbsp;</td>
					</TR>
					<TR>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
					</TR>
			</TABLE>
			<INPUT TYPE="image" SRC="../imagenes/botonEnviar.gif">
			<CENTER>
			<BR>
</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>

