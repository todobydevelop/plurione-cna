<%@ page contentType="text/html" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	long hi=new Date().getTime();

	NegPrepagos negPrepagos	= new NegPrepagos();
	int numeroParticipantes = 0;
	if(request.getParameter("numeroParticipantes")!=null) numeroParticipantes = Integer.parseInt(request.getParameter("numeroParticipantes"));

	String descripcion="";

	Vector participantes = new Vector();

	double prAc=0;
	long fecha = 0;
	fecha = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha"));

        String segmentarPrestamos = request.getParameter("segmentarPrestamos");

	for (int i=0; i<numeroParticipantes; i++){
		String montoCapital = request.getParameter("montoCapital"+i);
		String montoIntereses = request.getParameter("montoIntereses"+i);
		String clave = request.getParameter("clave"+i);
                

		if(montoCapital.equals("")) montoCapital = "0.0";
		if(montoIntereses.equals("")) montoIntereses = "0.0";

		ObjPrepago objPrepago = new ObjPrepago();
		objPrepago.setIdGrupo(objGrupo.getIdGrupo());
		objPrepago.setClaveParticipante(clave);
		objPrepago.setFecha(fecha);
		objPrepago.setMontoCapital(Double.parseDouble(montoCapital));
		objPrepago.setMontoIntereses(Double.parseDouble(montoIntereses));

                if(segmentarPrestamos.equals("Si")){
                    String idReferencia = request.getParameter("idReferencia"+i);
                    objPrepago.setIdReferencia(Integer.parseInt(idReferencia));
		}

                participantes.addElement(objPrepago);
	}
	Hashtable verificados = null;

        if(segmentarPrestamos.equals("Si")){
            verificados = negPrepagos.prepagoPorLista(objGrupo.getIdGrupo(),participantes,plan,1);
        }else{
            verificados = negPrepagos.prepagoPorLista(objGrupo.getIdGrupo(),participantes,plan,0);
        }
               

	Vector participantesNormal = (Vector)verificados.get("participantesNormal");
	Vector participantesExcedido = (Vector)verificados.get("participantesExcedido");
        Vector participantesSinPrestamo = (Vector)verificados.get("participantesSinPrestamo");

	double saldoCapital = 0.0, saldoIntereses = 0.0;
	HerramientasFormato hf				= new HerramientasFormato();
	NumberFormat nf 					= NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df 					= (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

if(participantesNormal.size()<0 & participantesExcedido.size()<0 & participantesSinPrestamo.size()<0 ){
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
<form name="listaParticipantesPrepagoConfirmado" method="post" action="../operacionPrepagos/confirmaListaParticipantesPrepago.jsp">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PAGOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<input type="hidden" name="fecha" value="<%=request.getParameter("fecha")%>"/>
				<TR>
					<TD colspan="5">&nbsp;</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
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
						<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" colspan="4"><b>Participantes Con Pr&eacute;stamo</b></TD>
					</TR>

				<%}
					ObjPrepago objPrepago = (ObjPrepago)(participantesNormal.elementAt(i));
				%>
					<TR>
						<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objPrepago.getNombre()%></TD>
						<input type="hidden" name="idCuentaN<%=i%>" value="<%=objPrepago.getIdCuenta()%>">
                                                <input type="hidden" name="idReferenciaN<%=i%>" value="<%=objPrepago.getIdReferencia()%>">
						<input type="hidden" name="saldoPrestamoN<%=i%>" value="<%=objPrepago.getSaldoPrestamo()%>">
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoNCapital<%=i%>" value="<%= objPrepago.getMontoCapital()%>" size="8" onKeypress="LP_data()" ></TD>
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoNIntereses<%=i%>" value="<%= objPrepago.getMontoIntereses()%>" size="8" onKeypress="LP_data()" ></TD>
						<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%=df.format(objPrepago.getSaldoPrestamo())%></TD>
					</TR>
					<%
					saldoCapital += objPrepago.getMontoCapital();
					saldoIntereses += objPrepago.getMontoIntereses();
				}%>

				<%for (int i=0; i<participantesExcedido.size(); i++){

										if(i==0){%>

					<TR>
						<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" colspan="4"><b>Participantes con Pago Excedido</b></TD>
					</TR>

				<%}
					ObjPrepago objPrepago = (ObjPrepago)(participantesExcedido.elementAt(i));
					%>
					<TR>
						<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objPrepago.getNombre()%></TD>
						<input type="hidden" name="idCuentaE<%=i%>" value="<%=objPrepago.getIdCuenta()%>">
                                                <input type="hidden" name="idReferenciaE<%=i%>" value="<%=objPrepago.getIdReferencia()%>">
						<input type="hidden" name="saldoPrestamoE<%=i%>" value="<%=objPrepago.getSaldoPrestamo()%>">
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoECapital<%=i%>" value="<%= objPrepago.getMontoCapital()%>" size="8" onKeypress="LP_data()" ></TD>
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoEIntereses<%=i%>" value="<%= objPrepago.getMontoIntereses()%>" size="8" onKeypress="LP_data()" ></TD>
						<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%=df.format(objPrepago.getSaldoPrestamo())%></TD>
					</TR>
					<%
					saldoCapital += objPrepago.getMontoCapital();
					saldoIntereses += objPrepago.getMontoIntereses();
				}%>
                                
                                
                                <%for (int i=0; i<participantesSinPrestamo.size(); i++){

										if(i==0){%>

					<TR>
						<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" colspan="4"><b>Participantes sin Pr&eacute;stamo</b></TD>
					</TR>

				<%}
					ObjPrepago objPrepago = (ObjPrepago)(participantesSinPrestamo.elementAt(i));
					%>
					<TR>
						<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objPrepago.getNombre()%></TD>
						<input type="hidden" name="idCuentaSP<%=i%>" value="<%=objPrepago.getIdCuenta()%>">
                                                <input type="hidden" name="idReferenciaSP<%=i%>" value="<%=objPrepago.getIdReferencia()%>">
						<input type="hidden" name="saldoPrestamoSP<%=i%>" value="<%=objPrepago.getSaldoPrestamo()%>">
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoSPCapital<%=i%>" value="<%= objPrepago.getMontoCapital()%>" size="8" onKeypress="LP_data()" ></TD>
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoSPIntereses<%=i%>" value="<%= objPrepago.getMontoIntereses()%>" size="8" onKeypress="LP_data()" ></TD>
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

