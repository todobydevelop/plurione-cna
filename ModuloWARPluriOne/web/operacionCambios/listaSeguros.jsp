<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
    request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
}
if (((String) session.getAttribute("plan")).equals("2")) {
    request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
}
%>
<%@include file="../operacion/menu.jsp"%>
<%
int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
String mensaje="";

Vector listaSeguros = new sis.ejb.AccesoEJB().inicializaEjbSeguros().traerSeguros(idCuenta);
%>

<CENTER>
	<BR>
	<BR>
	<TABLE width="80%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">&nbsp;&nbsp;
				<B>Información Seguros</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
				<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<%if (listaSeguros.size() > 0) {				%>

					<%if (mensaje != null) {					%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%></TD>
						</TR>
					<%}					%>
						<TR BGCOLOR="#0089CF" CLASS="Subseccion">
							<TH>DESCRIPCION</TH>
							<TH>FORMA DE PAGO</TH>
							<TH>MONTO</TH>
							<TH>NUMERO DE POLIZA</TH>
							<TH>ASEGURADORA</TH>
							<TH>INICIO VIGENCIA</TH>
							<TH>FIN VIGENCIA</TH>
							<TH>MODIFICAR</TH>
							<TH>ELIMINAR</TH>
						</TR>
					<%
					  for (int i = 0; i < listaSeguros.size(); i++) {
					    ObjSeguro objSeguro = (ObjSeguro) listaSeguros.get(i);
					%>
						<TR>
							<TD BGCOLOR="#EAF4FF" class="texto">
								<%= objSeguro.getMecanica() %>
							</TD>
							<TD BGCOLOR="#EAF4FF" class="texto">
							<% String formaDePago = "";
								if(objSeguro.getFormaPago()!=null){
									if((objSeguro.getFormaPago()).equals("1")){
										formaDePago = "Mensual";
									}else if((objSeguro.getFormaPago()).equals("2")){
										formaDePago = "Anual";
									}
								}
							%>
								<%=formaDePago%>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="texto">
								<%= sis.neg.HerramientasFormato.formatoNumero(objSeguro.getMonto()) %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="texto">
								<%= objSeguro.getNumeroPoliza() %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="texto">
								<%= objSeguro.getAseguradora() %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="texto">
                                                            <%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(objSeguro.getInicioVigencia()))%>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="texto">
								<%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(objSeguro.getFinVigemcia()))%>
							</TD>
							<TD BGCOLOR="#EAF4FF" class="lista" align="center">
								<A HREF = "modificarSegurosParticipante.jsp?numeroPoliza=<%= objSeguro.getNumeroPoliza() %>&mecanica=<%=objSeguro.getMecanica()%>&idParticipante=<%= idParticipante %>&inicioVigencia=<%=objSeguro.getInicioVigencia()%>&finVigencia=<%=objSeguro.getFinVigemcia()%>">
									Modificar
								</A>
							</TD>
							<TD BGCOLOR="#EAF4FF" class="lista" align="center">
								<A HREF = "confirmaEliminarSeguro.jsp?numeroPoliza=<%= objSeguro.getNumeroPoliza() %>&aseguradora=<%=objSeguro.getAseguradora()%>&idParticipante=<%= idParticipante %>&inicioVigencia=<%=objSeguro.getInicioVigencia()%>&finVigencia=<%=objSeguro.getFinVigemcia()%>">
									Eliminar
								</A>
							</TD>
						</TR>
						<%}%>
						<TR>
					<table>
						<TR>
							<TD>
								<A HREF="agregarSeguro.jsp?idParticipante=<%= idParticipante %>">
									<img src="../imagenes/botonAgregar.gif" border="0" alt=""/>
								</A>
							</TD>
							<TD height="40" align="center">
								<A HREF="modificarDatosParticipante.jsp?idParticipante=<%= idParticipante %>">
									<img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
								</A>
							</TD>
							</TR>
					</table>
				</tr>
				<%} else {%>
					Este participante no tiene seguros
					<TR>
						<table>
							<TR>
								<TD>
									<A HREF="agregarSeguro.jsp?idParticipante=<%= idParticipante %>">
									<img src="../imagenes/botonAgregar.gif" border="0" alt=""/>
								</A>
							</TD>
							<TD height="40" align="center">
								<A HREF="modificarDatosParticipante.jsp?idParticipante=<%= idParticipante %>">
									<img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
								</A>
							</TD>
							</TR>
						</table>
					</tr>
				<%}	%>
				</TABLE>
				</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../operacion/base.jsp"%>