<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReportes/menuReportesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReportes/menuReportesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp"%>
<%
long hi=new Date().getTime();
  if (objUsuario != null || objGrupo != null) {
	  NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	  DecimalFormat df = (DecimalFormat) nf;
	  df.applyPattern("$###,###,###,##0.00");


	  Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaCliente().obtenParticipantes(objGrupo.getIdGrupo(),plan);
	  Vector idCuentas = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaCliente().obtenIdCuentas(participantes,plan);
	  long fechaActualLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
	  Date fechaActual = new Date(fechaActualLong);
	  Hashtable totales = new sis.ejb.AccesoEJB().inicializaEjbEstadoDeCuentaCliente().obtenTotalesDeMovimientosDetallePensiones(idCuentas);
	  double abE = 0, abe = 0, iabE = 0, iabe = 0, aaE = 0, aae = 0, iaaE = 0, iaae = 0, tcE = 0;
	  double ace = 0, iace = 0, abee = 0, iabee = 0, aaee = 0, iaaee = 0, acee = 0, iacee = 0, tce = 0, stb = 0;
	  if(totales.get("Aportación de la Empresa Básica")!=null) abE=((Double)totales.get("Aportación de la Empresa Básica")).doubleValue();
	  if(totales.get("Interés de la Aportación de la Empresa Básica")!=null) iabE=((Double)totales.get("Interés de la Aportación de la Empresa Básica")).doubleValue();
	  if(totales.get("Aportación de la Empresa Adicional")!=null) aaE=((Double)totales.get("Aportación de la Empresa Adicional")).doubleValue();
	  if(totales.get("Interés de la Aportación de la Empresa Adicional")!=null) iaaE=((Double)totales.get("Interés de la Aportación de la Empresa Adicional")).doubleValue();
	  tcE = abE + iabE + aaE + iaaE;
	  if(totales.get("Aportación del Empleado Básica")!=null) abe=((Double)totales.get("Aportación del Empleado Básica")).doubleValue();
	  if(totales.get("Interés de la Aportación del Empleado Básica")!=null) iabe=((Double)totales.get("Interés de la Aportación del Empleado Básica")).doubleValue();
	  if(totales.get("Aportación del Empleado Adicional")!=null) aae=((Double)totales.get("Aportación del Empleado Adicional")).doubleValue();
	  if(totales.get("Interés de la Aportación del Empleado Adicional")!=null) iaae=((Double)totales.get("Interés de la Aportación del Empleado Adicional")).doubleValue();
	  if(totales.get("Aportación del Empleado Complementaria")!=null) ace=((Double)totales.get("Aportación del Empleado Complementaria")).doubleValue();
	  if(totales.get("Interés de la Aportación del Empleado Complementaria")!=null) iace=((Double)totales.get("Interés de la Aportación del Empleado Complementaria")).doubleValue();

	  if(totales.get("Aportación del Empleado Básica Excedida")!=null) abee=((Double)totales.get("Aportación del Empleado Básica Excedida")).doubleValue();
	  if(totales.get("Interés de la Aportación del Empleado Básica Excedida")!=null) iabee=((Double)totales.get("Interés de la Aportación del Empleado Básica Excedida")).doubleValue();
	  if(totales.get("Aportación del Empleado Adicional Excedida")!=null) aaee=((Double)totales.get("Aportación del Empleado Adicional Excedida")).doubleValue();
	  if(totales.get("Interés de la Aportación del Empleado Adicional Excedida")!=null) iaaee=((Double)totales.get("Interés de la Aportación del Empleado Adicional Excedida")).doubleValue();
	  if(totales.get("Aportación del Empleado Complementaria Excedida")!=null) acee=((Double)totales.get("Aportacion del Empleado Complementaria Excedida")).doubleValue();
	  if(totales.get("Interés de la Aportación del Empleado Complementaria Excedida")!=null) iacee=((Double)totales.get("Interés de la Aportación del Empleado Complementaria Excedida")).doubleValue();
	  tce = abe + iabe + aae + iaae + ace + iace + abee + iabee + aaee + iaaee + acee + iacee;
	  stb = tcE + tce;
	  Vector fon = new sis.ejb.AccesoEJB().inicializaEjbFondos().obtenFondos(objGrupo.getIdGrupo(),plan);
	  String[][] arr = {
				{
				"", ""}, {
				"", ""}, {
				"", ""}, {
				"", ""}, {
				"", ""}, {
				"", ""}, {
				"", ""}, {
				"", ""}, {
				"", ""}
		};
	  ObjFondo of = null;
	  for (int i = 0; i < fon.size(); i++) {
		  double val = 0;
		  of = (ObjFondo) (fon.elementAt(i));
		  if (totales.get(of.getDetalleFondo()) != null) {
			  arr[i][0] = of.getDetalleFondo();
arr[i][1] = df.format(Double.parseDouble("" + ((Double) totales.get(of.getDetalleFondo())).doubleValue()));
			}
		}
	  String strfecha = "" + HerramientasFecha.convierteFechaEspanol(fechaActual);
%>
<script src="../popcalendar.js" ></script>
<br><br>
<link rel="stylesheet" href="../general.css">
	<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
		<SPAN class="texto">
			<TR>
				<TD>
					<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
						<tr>
							<td width="34%" class="texto">
								<SPAN class="texto">
									<B>Nombre:</B>

							</td>
							<td width="11%" class="texto">
								<SPAN class="texto"><%=objGrupo.getNombre()%>
							</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<SPAN class="texto">
									<B>									  Fecha de actualizaci
										&oacute;
									  n:
</B>

							</td>
							<td width="13%" class="texto">
								<SPAN class="texto"><%=strfecha%>
							</td>
						</tr>
						<tr>
							<td width="34%" class="texto">&nbsp;</td>
							<td width="11%" class="texto">&nbsp;</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">&nbsp;</td>
							<td width="13%" class="texto">&nbsp;</td>
						</tr>
						<tr>
							<td width="34%" class="texto">
								<b>EMPRESA</b>
							</td>
							<td width="11%" class="texto">&nbsp;</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>EMPLEADO</b>
							</td>
							<td width="13%" class="texto">&nbsp;</td>
						</tr>
						<tr>
							<td width="34%" class="texto">
								<b>Aportaciones Básicas</b>
							</td>
							<td width="11%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(abE)%>
							</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>
									<SPAN class="texto">Aportaciones Básicas
								</b>
							</td>
							<td width="13%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(abe)%>
							</td>
						</tr>
						<tr>
							<td width="34%" class="texto">
								<b>Interés de Aportaciones Básicas</b>
							</td>
							<td width="11%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(iabE)%>
							</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>
									<SPAN class="texto">Interés de Aportaciones Básicas
								</b>
							</td>
							<td width="13%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(iabe)%>
							</td>
						</tr>
						<tr>
							<td width="34%" class="texto">
								<b>Aportaciones Adicionales</b>
							</td>
							<td width="11%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(aaE)%>
							</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>
									<SPAN class="texto">Aportaciones Adicionales
								</b>
							</td>
							<td width="13%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(aae)%>
							</td>
						</tr>
						<tr>
							<td width="34%" class="texto">
								<b>Interés de Aportaciones Adicionales</b>
							</td>
							<td width="11%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(iaaE)%>
							</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>
									<SPAN class="texto">Interés de Aportaciones Adicionales
								</b>
							</td>
							<td width="13%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(iaae)%>
							</td>
						</tr>
						<tr>
							<td width="34%" class="texto">&nbsp;</td>
							<td width="11%" class="texto" align="right">&nbsp;</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>
									<SPAN class="texto">Aportaciones</span>
								  Complementarias
</b>
							</td>
							<td width="13%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(ace)%>
							</td>
						</tr>
						<tr>
							<td width="34%" class="texto">
								<b>Total Cuentas Empresa</b>
							</td>
							<td width="11%" class="texto" align="right">
								<SPAN class="texto">
									<b><%=df.format(tcE)%>									</b>

							</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>
									<SPAN class="texto">Interés de Aportaciones Complementarias
								</b>
							</td>
							<td width="13%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(iace)%>
							</td>
						</tr>
						<tr>
							<td width="34%" class="texto">&nbsp;</td>
							<td width="11%" class="texto" align="right">&nbsp;</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">&nbsp;</td>
							<td width="13%" class="texto" align="right">&nbsp;</td>
						</tr>
						<tr>
							<td width="34%" class="texto">
								<b>FONDOS</b>
							</td>
							<td width="11%" class="texto" align="right">&nbsp;</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>
									<SPAN class="texto">Aportaciones Básicas Excedidas
								</b>
							</td>
							<td width="13%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(abee)%>
							</td>
						</tr>
						<tr>
							<td width="34%" class="texto">
								<b><%=arr[0][0]%>								</b>
							</td>
							<td width="11%" class="texto" align="right">
								<SPAN class="texto"><%=arr[0][1]%>
							</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>
									<SPAN class="texto">Interés de Aportaciones Básicas Excedidas
								</b>
							</td>
							<td width="13%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(iabee)%>
							</td>
						</tr>
						<tr>
							<td width="34%" class="texto">
								<b><%=arr[1][0]%>								</b>
							</td>
							<td width="11%" class="texto" align="right">
								<SPAN class="texto"><%=arr[1][1]%>
							</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>
									<SPAN class="texto">Aportaciones Adicionales Excedidas
								</b>
							</td>
							<td width="13%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(aaee)%>
							</td>
						</tr>
						<tr>
							<SPAN class="texto">
								<td width="34%" class="texto"><%=arr[2][0]%>								</td>
								<td width="11%" class="texto" align="right"><%=arr[2][1]%>								</td>
								<td width="3%" class="texto">&nbsp;</td>
								<td width="39%" class="texto">
									<b>
										<SPAN class="texto">Interés de Aportaciones Adicionales Excedidas
									</b>
								</td>
								<td width="13%" class="texto" align="right">
									<SPAN class="texto"><%=df.format(iaaee)%>
								</td>

						</tr>
						<tr>
							<SPAN class="texto">
								<td width="34%" class="texto"><%=arr[3][0]%>								</td>
								<td width="11%" class="texto" align="right"><%=arr[3][1]%>								</td>
								<td width="3%" class="texto">&nbsp;</td>
								<td width="39%" class="texto">
									<b>
										<SPAN class="texto">Aportaciones Complementarias Excedidas
									</b>
								</td>
								<td width="13%" class="texto" align="right">
									<SPAN class="texto"><%=df.format(acee)%>
								</td>

						</tr>
						<tr>
							<td width="34%" class="texto"><%=arr[4][0]%>							</td>
							<td width="11%" class="texto" align="right"><%=arr[4][1]%>							</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>
									<SPAN class="texto">Interés de Aportaciones Complementarias Excedidas
								</b>
							</td>
							<td width="13%" class="texto" align="right">
								<SPAN class="texto"><%=df.format(iacee)%>
							</td>
						</tr>
						<tr>
							<SPAN class="texto">
								<td width="34%" class="texto"><%=arr[5][0]%>								</td>
								<td width="11%" class="texto" align="right"><%=arr[5][1]%>								</td>
								<td width="3%" class="texto">&nbsp;</td>
								<td width="39%" class="texto">&nbsp;</td>
								<td width="13%" class="texto" align="right">&nbsp;</td>

						</tr>
						<tr>
							<td width="34%" class="texto"><%=arr[6][0]%>							</td>
							<td width="11%" class="texto" align="right"><%=arr[6][1]%>							</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>Total Cuentas Empleado</b>
							</td>
							<td width="13%" class="texto" align="right">
								<SPAN class="texto">
									<b><%=df.format(tce)%>									</b>

							</td>
						</tr>
						<tr>
							<SPAN class="texto">
								<td width="34%" class="texto"><%=arr[7][0]%>								</td>
								<td width="11%" class="texto" align="right"><%=arr[7][1]%>								</td>
								<td width="3%" class="texto">&nbsp;</td>
								<td width="39%" class="texto">&nbsp;</td>
								<td width="13%" class="texto" align="right">&nbsp;</td>

						</tr>
						<tr>
							<td width="34%" class="texto"><%=arr[8][0]%>							</td>
							<td width="11%" class="texto" align="right"><%=arr[8][1]%>							</td>
							<td width="3%" class="texto">&nbsp;</td>
							<td width="39%" class="texto">
								<b>Saldo Total Banco</b>
							</td>
							<td width="13%" class="texto" align="right">
								<SPAN class="texto">
									<b><%=df.format(stb)%></b>
							</td>
						</tr>
					</table>
				</TD>
			</TR>

	</TABLE>
	<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
		<TD align="center">&nbsp;</TD>
	</TABLE>
	<TABLE width="100%" border="0" cellspacing="0" cellpadding="10">
		<TD align="center">&nbsp;</TD>
	</TABLE>
<%
long hf=new Date().getTime();
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 60, 1, objGrupo.getIdGrupo(), hi, "2");
}%>
<%@ include file="../operacion/base.jsp" %>
