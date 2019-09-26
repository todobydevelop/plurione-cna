<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp"%>
<%
long hi=new Date().getTime();
NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
DecimalFormat df = (DecimalFormat) nf;
df.applyPattern("$###,###,###,##0.00");
double sumaCantidadesDepositadas = 0;
DigitoVerificador digitoVerificador = new DigitoVerificador();
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
String contrato = "0";
contrato += digitoVerificador.completaReferencia((String)parametros.get("7"));

Vector listaParticipantesVirtuales = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesVirtuales(objGrupo.getIdGrupo());
Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantesConCuenta(objGrupo.getIdGrupo(), plan);
%>
<script src="../popcalendar.js" type="" ></script>

<BR><BR>
<CENTER>
<TABLE width="73%" BGCOLOR="#0089CF">
<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>LISTA DE PARTICIPANTES VIRTUALES A ASIGNAR</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<form name="listaDepositosNoIdentificados" action="traspasarDepositoParticipanteExistente.jsp">
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
			<TR>
				<TD width="10%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Aplicar</TD>
				<TD width="10%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Fecha de Aplicación</TD>
                <TD width="10%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Monto</TD>
				<TD width="10%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Intereses</TD>
                <TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Participante</TD>
				<input type="hidden" name="numeroDeTransacciones" value="<%=listaParticipantesVirtuales.size()%>">
			</TR>
			<%for (int i=0; i<listaParticipantesVirtuales.size(); i++){
                    ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)listaParticipantesVirtuales.elementAt(i);
					ObjParticipante op = null;
			%>
			<TR>
            <%boolean aplicado = true;

			if(osmfa.estatus == -1){
				aplicado = false;
			}

			//Aqui tiene que caer el parametro del request true o false
            if(aplicado==false){
				op = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipantePorCuenta(osmfa.idCuenta);
				%>
            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><input type="checkbox" disabled="disabled" name="lista<%=i%>"></TD>
			<TD BGCOLOR="#C9E0ED">
				<INPUT size="20" value="<%=HerramientasFecha.convierteLongACadenaMesDiaAnio(Long.parseLong(op.getPassword()))%>" name="fechaAportacion<%=i%>">
					<SCRIPT type=""> <!--
					if (!document.layers) {
						document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, listaDepositosNoIdentificados.fechaAportacion<%=i%>,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
					}//-->
					</SCRIPT>
				</TD>
            <%}else{ %>
                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><input type="checkbox" name="lista<%=i%>"></TD>
				<TD BGCOLOR="#C9E0ED">
				<INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date())%>" name="fechaAportacion<%=i%>">
					<SCRIPT type=""> <!--
					if (!document.layers) {
						document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, listaDepositosNoIdentificados.fechaAportacion<%=i%>,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
					}//-->
					</SCRIPT>
				</TD>
            <%}%>
				<input type="hidden" name="monto<%=i%>" value="<%=osmfa.aportacionExtraordinaria%>">
				<input type="hidden" name="intereses<%=i%>" value="<%=osmfa.intAportacionExtraordinaria%>">
                <input type="hidden" name="cuentaVirutal<%=i%>" value="<%=osmfa.idCuenta%>">

				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=osmfa.aportacionExtraordinaria%></TD>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=osmfa.intAportacionExtraordinaria%></TD>
            <%if(aplicado==false){

				%>
			<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=op.getLogin()%></TD>
            <%}else{%>
				<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><select size="1" name="participantes<%=i%>">
                                                                      <%for(int j = 0; j < participantes.size(); j++){
                                                                           ObjParticipanteCuenta objParticipanteCuenta = (ObjParticipanteCuenta)participantes.elementAt(j);%>
                                                                           <option value="<%=objParticipanteCuenta.getIdCuenta()%>"><%=objParticipanteCuenta.getNombre()%></option>
                                                                       <%}%>
                                                                       <hr>
                                                                   </select></TD>
            <%}%>
			</TR>
			<%}%>
			</TABLE>
			<a href="#" onClick="submit()"><img src="../imagenes/botonAplicar.gif" border="0" alt=""/></a>
			&nbsp;&nbsp;
			<A HREF="listaTipoDepositos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
			</form>
			<CENTER>
			<div align="center">
</TD>
	</TR>
</TABLE>
</CENTER>
<%long hf=new Date().getTime();%>
<%@ include file="../operacion/base.jsp" %>
