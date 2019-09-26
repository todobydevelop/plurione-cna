<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%

long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
if(fechaUltimoCalculoLong == 0) fechaUltimoCalculoLong = new Date().getTime();

int tipoOrigen = Integer.parseInt(request.getParameter("origen"));
int tipoDestino = Integer.parseInt(request.getParameter("destino"));

		String planA = plan;
		if(plan.equals("3")||plan.equals("4")){
                    planA = "1";
                }
		Hashtable movimientosActivos = null;

		if (tipoOrigen == 0 || tipoOrigen==1 || tipoDestino == 0 || tipoDestino==1)
		{
			movimientosActivos = new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento(planA,objGrupo.getIdGrupo());
		}
    Hashtable parametros		= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
%>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
<FORM name="form1" method="post" action="../operacionTransferencias/seleccionaTiposMovimientosConfirmados.jsp">
<input type="hidden" name="tipoOrigen" value="<%= tipoOrigen %>"/>
<input type="hidden" name="tipoDestino" value="<%= tipoDestino %>"/>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ORIGEN / DESTINO DE LA TRANSFERENCIA</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
				<CENTER>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
						<tr>
							<TD CLASS="Subseccion" BGCOLOR="#0089CF">Fecha de Transferencia:</TD>
							<TD BGCOLOR="#C9E0ED">
								<INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fechaTransferencia">
									<SCRIPT type=""> <!--
									if (!document.layers) {
										document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, form1.fechaTransferencia,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
									}//-->
									</SCRIPT>
							</TD>
						</tr>
						<tr>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
						</tr>
						<tr>
							<td BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Origen: <%= (tipoOrigen == 0)?"Participante Origen":(tipoOrigen==1?"Participantes de la Empresa " + objGrupo.getNombre():"Cuentas de la Empresa " + objGrupo.getNombre()) %></td>
							<td BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Destino: <%= (tipoDestino == 0)?"Participante Destino":(tipoDestino==1?"Participantes de la Empresa " + objGrupo.getNombre():"Cuentas de la Empresa " + objGrupo.getNombre()) %></td>
						</tr>
						<tr>
							<td class="campoReporte" bgcolor="#C9E0ED">
								<% if (tipoOrigen == 0){
									Vector participantesActivos = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesActivos(objGrupo.getIdGrupo(), plan);
									%>
									<select name="origen">
									<% for (int i = 0;i < participantesActivos.size(); i++){
										ObjListaParticipantes objListaParticipantes = (ObjListaParticipantes)participantesActivos.get(i);
										%>
										<option value="<%= objListaParticipantes.getIdParticipante() %>"><%= objListaParticipantes.getNombre() %></option>
										<%}%>
									</select>

									<%if (tipoDestino ==1){ %>
									<br />
									<input type="checkbox" name="incluirOrigen"/>Repartir incluyendo al participante
									<%} %>

									<%}else if (tipoOrigen == 1){%>
									<input type="hidden" name="origen" value="<%= objGrupo.getIdGrupo() %>">
									Participantes de la Empresa <%= objGrupo.getNombre() %>
									<%}else{%>
									<input type="hidden" name="origen" value="<%= objGrupo.getIdGrupo() %>">
									Cuentas de la Empresa <%= objGrupo.getNombre() %>
									<%}%>
								</td>

								<td class="campoReporte" bgcolor="#C9E0ED">
								<% if (tipoDestino == 0){
									Vector participantesActivos = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerListaParticipantesActivos(objGrupo.getIdGrupo(), plan);
									%>
									<select name="destino">
									<% for (int i = 0;i < participantesActivos.size(); i++){
										ObjListaParticipantes objListaParticipantes = (ObjListaParticipantes)participantesActivos.get(i);
										%>
										<option value="<%= objListaParticipantes.getIdParticipante() %>"><%= objListaParticipantes.getNombre() %></option>
										<%}%>
									</select>

									<% if (tipoOrigen==1){ %>
									<br />
									<input type="checkbox" name="incluirDestino"/>Repartir incluyendo al participante
									<%}%>

									<%}else if (tipoDestino == 1){%>
									<input type="hidden" name="destino" value="<%= objGrupo.getIdGrupo() %>">
									Participantes de la Empresa <%= objGrupo.getNombre() %>
									<%}else{%>
									<input type="hidden" name="destino" value="<%= objGrupo.getIdGrupo() %>">
									Cuentas de la Empresa <%= objGrupo.getNombre() %>
									<%}%>
								</td>
						</tr>
						<tr>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
						</tr>
						<TR>
							<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center"><%= (tipoOrigen == 1 || tipoOrigen == 0)?"Tipo de Movimiento de Origen":"Cuenta de Empresa de Origen" %></TD>
							<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center"><%= (tipoDestino == 1 || tipoDestino == 0)?"Tipo de Movimiento de Destino":"Cuenta de Empresa de Destino" %></TD>
						</TR>

						<TR>
							<TD BGCOLOR="#C9E0ED" align="center">
								<select name="movimientoOrigen">
								<% if (tipoOrigen == 0 || tipoOrigen == 1){
									java.util.Enumeration e = movimientosActivos.keys();

									while (e.hasMoreElements())
									{
										String idTipoMovimiento = (String)e.nextElement();
										ObjTipoMovimiento objTipoMovimiento = (ObjTipoMovimiento)movimientosActivos.get(idTipoMovimiento);
										%>
										<option value="<%= objTipoMovimiento.getIdTipoMovimiento() %>"><%= objTipoMovimiento.getTipoMovimiento() %></option>
										<%}
										} else{%>
										<option value="1"><%=(String)parametros.get("156")%></option>
										<option value="2">Intereses por repartir al Final de Fondo</option>
										<option value="3">Comisiones por Dispersión</option>
										<option value="4">Fondo de Contingencia</option>
										<%}%>
								</select>
							</TD>
							<TD BGCOLOR="#C9E0ED" align="center">
								<select name="movimientoDestino">
								<% if (tipoDestino == 0 || tipoDestino == 1){
									java.util.Enumeration e = movimientosActivos.keys();

									while (e.hasMoreElements())
									{
										String idTipoMovimiento = (String)e.nextElement();
										ObjTipoMovimiento objTipoMovimiento = (ObjTipoMovimiento)movimientosActivos.get(idTipoMovimiento);
										%>
										<option value="<%= objTipoMovimiento.getIdTipoMovimiento() %>"><%= objTipoMovimiento.getTipoMovimiento() %></option>
										<%}
										} else{%>
										<option value="1"><%=(String)parametros.get("156")%></option>
										<option value="2">Intereses por repartir al Final de Fondo</option>
										<option value="3">Comisiones por Dispersión</option>
										<option value="4">Fondo de Contingencia</option>
										<%}%>
								</select>
							</TD>

						</TR>

						<tr>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
						</tr>
						<TR>
							<TD BGCOLOR="#0089CF" CLASS="Subseccion" align="center">Monto a Transferir: </TD>
							<TD BGCOLOR="#C9E0ED" align="center"><input type="text" name="monto" /></TD>
						</TR>
						<tr>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
						</tr>
					</TABLE>
					<a href="#" onClick="form1.submit()"><img src="../imagenes/botonEnviar.gif" border="0" alt=""/></a>
					&nbsp;
					&nbsp;
					&nbsp;
					<A HREF="menuTransferencias.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
					<CENTER>
						<BR>
</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
