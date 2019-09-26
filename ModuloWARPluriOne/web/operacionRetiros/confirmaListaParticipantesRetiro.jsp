<%@ page contentType="text/html" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	long hi=new Date().getTime();
	String descripcion="";
	double retAc=0;
	long fecha =0;
	NegValidacionPrestamo negValidacionPrestamo = new NegValidacionPrestamo();
	int erroresMonto = 0;
	boolean verificaMonto = true;
	int numeroParticipantes = Integer.valueOf(request.getParameter("numeroParticipantes")).intValue();
	int contadorPrestamo=0;

	fecha = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha"));

	for (int i=0; i<numeroParticipantes; i++){
		String montoE = request.getParameter("montoE"+i);
		if(montoE.equals("")) montoE = "0.0";
		verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoE);
		if(verificaMonto == false) erroresMonto++;

		String montoP = request.getParameter("montoP"+i);
		if(montoP.equals("")) montoP = "0.0";
		verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoP);
		if(verificaMonto == false) erroresMonto++;
	}

if(participantesConRetiro.size()<0){
%>
<jsp:forward page="../operacionRetiros/solicitarPorCSV.jsp"></jsp:forward>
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
<form name="listaRetiros" method="post" action="../operacionRetiros/solicitaRetiro.jsp">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RETIROS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD align="right" colspan="2" class="texto">Fecha</TD>
					<TD align="left" colspan="3"><input type="text" name="fecha" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date())%>" size="8" readonly="readonly" ><SCRIPT> <!--
					if (!document.layers) {
						document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, listaPrestamos.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
					}//-->
					</SCRIPT>
					</TD>
				</TR>
				<TR>
					<TD colspan="5">&nbsp;</TD>
				</TR>
				<TR>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Empresa</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Empresa(Maximo)</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Participante</TD>
					<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Participante(Maximo)</TD>
				</TR>
				<input type="hidden" name="numeroParticipantes" value="<%=participantesConRetiro.size()%>">
				<%	for (int i=0; i<participantesConRetiro.size(); i++){
					ObjRetiro objRetiro = (ObjRetiro)(participantesConRetiro.elementAt(i));
					ObjParticipante objParticipante = new ObjParticipante();
					objParticipante = mbdParticipantes.buscaParticipantePorClave(objRetiro.getClaveParticipante(),objGrupo.getIdGrupo());
					saldo = mbdRetiros.obtenSaldosEmpEmpl(objParticipante.getIdParticipante(),objParticipante.getIdGrupo(),plan);
					%>
					<TR>
						<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
						<input type="hidden" name="claveParticipante<%=i%>" value="<%=objRetiro.getClaveParticipante()%>">
						<%if(objRetiro.getMontoE()>saldo[0]){%>
						<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoE<%=i%>" value="<%= objRetiro.getMontoE()%>" size="8" onKeypress="LP_data()" ></TD>
							<%}else{%>
							<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoE<%=i%>" value="<%= objRetiro.getMontoE()%>" size="8" onKeypress="LP_data()" ></TD>
								<%}%>
								<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%=df.format(saldo[0])%></TD>
								<%if(objRetiro.getMontoP()>saldo[1]){%>
								<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoP<%=i%>" value="<%= objRetiro.getMontoP()%>" size="8" onKeypress="LP_data()" ></TD>
									<%}else{%>
									<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="montoP<%=i%>" value="<%= objRetiro.getMontoP()%>" size="8" onKeypress="LP_data()" ></TD>
										<%}%>
										<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%=df.format(saldo[1])%></TD>
					</TR>
					<%
					saldoEmpresa		+= saldo[0];
					saldoEmpleado		+= saldo[1];
					saldoEmpresaSel		+= objRetiro.getMontoE();
					saldoEmpleadoSel	+= objRetiro.getMontoP();
					}%>
					<TR>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
					</TR>
					<TR>
						<TD CLASS="lista" align="center"><B>Montos</B></TD>
						<TD CLASS="lista" align="center"><B><%=df.format(saldoEmpresaSel)%></B></TD>
						<TD CLASS="lista" align="center"><B><%=df.format(saldoEmpresa)%></B></TD>
						<TD CLASS="lista" align="center"><B><%=df.format(saldoEmpleadoSel)%></B></TD>
						<TD CLASS="lista" align="center"><B><%=df.format(saldoEmpleado)%></B></TD>
					</TR>
					<TR>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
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
