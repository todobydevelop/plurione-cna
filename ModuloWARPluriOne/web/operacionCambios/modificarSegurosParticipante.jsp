<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
  String numeroPoliza = request.getParameter("numeroPoliza");
  String numeroPolizaAnt = request.getParameter("numeroPolizaAnt");
  String mecanica = request.getParameter("mecanica");

  ObjSeguro objSeguro = null;
  if(numeroPolizaAnt == null){
	  objSeguro = new sis.ejb.AccesoEJB().inicializaEjbSeguros().traerSeguro(numeroPoliza,mecanica);
  }else{
	  objSeguro = new sis.ejb.AccesoEJB().inicializaEjbSeguros().traerSeguro(numeroPolizaAnt,mecanica);
  }

  String mensaje = request.getParameter("mensaje") == null? "":request.getParameter("mensaje");



  String[] formaDePago  =	{"Mensual","Anual"};
%>
<script src="../popcalendar.js" type="" ></script>
<CENTER>
	<BR>
	<BR>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>SEGUROS PARTICIPANTE</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<FORM METHOD=POST ACTION="modificarSegurosParticipanteConfirmado.jsp?idParticipante=<%=idParticipante%>" name="modificar">
				<CENTER>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
					<%if (mensaje != null) {					%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%>							</TD>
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
						</TR>
						<TR>
							<TD BGCOLOR="#EAF4FF">
								<input type="text" name="mecanica" size="20" value="<%= objSeguro.getMecanica() %>"/>
							</TD>
							<TD align="left"><SELECT size="1" name="formaPago">
								<%
								for(int i=0;i<formaDePago.length;i++){
									String cad="";
                                                                        if((Integer.parseInt(objSeguro.getFormaPago())-1)==i) cad="selected";
									 %>
									<OPTION <%=cad%>><%=formaDePago[i]%></OPTION>
								<%}%>
									</SELECT>
								</TD>
							<TD BGCOLOR="#EAF4FF">
								<input type="text" name="monto" size="10" value="<%= objSeguro.getMonto() %>"/>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<input type="text" name="numeroPoliza" size="10" value="<%=objSeguro.getNumeroPoliza()%>"/>
								<input type="hidden" name="numeroPolizaAnt" value="<%=objSeguro.getNumeroPoliza()%>"/>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<input type="text" name="aseguradora" size="20" value="<%= objSeguro.getAseguradora() %>"/>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<input type="text" name="inicioVigencia" size="20" value="<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(objSeguro.getInicioVigencia())%>" readonly="readonly"/>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<input type="text" name="finVigencia" size="20" value="<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(objSeguro.getFinVigemcia())%>" readonly="readonly"/>
							</TD>
						</TR>
						<TR>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>
								<SCRIPT type=""> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, modificar.inicioVigencia,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</SCRIPT>
							</TD>
							 <TD>
								<SCRIPT type=""> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, modificar.finVigencia,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</SCRIPT>
							</TD>
						</TR>
						<TR>
							<TD height="40" align="center" colspan="7">
								<A HREF="javascript:document.modificar.submit();">
									<img src="../imagenes/botonModificar.gif" border="0" alt=""/>
                                                                </A>&nbsp;&nbsp;&nbsp;
                                                                <A HREF="listaSeguros.jsp?idParticipante=<%= idParticipante %>">
									<img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
								</A>
							</TD>
						</TR>
					</TABLE>
				</CENTER>
				</FORM>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../operacion/base.jsp"%>
