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

  Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Beneficiario");
  Vector listaBeneficiarios = new Vector();
  for (int i = 0; i < listaObjPC.size(); i++) {
    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
    ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
    listaBeneficiarios.add(objBeneficiario);
  }
  int total = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios
  String mensaje = request.getParameter("mensaje");
%>
<script language="javascript">
<!--
function LP_data(){
	var key=window.event.keyCode;//codigo de tecla.
	if (key < 46 || key > 57){//si no es numero
		window.event.keyCode=0;//anula la entrada de texto.
		}
}
-->

</script>
<script src="../popcalendar.js"></script>
<CENTER>
	<BR>
	<BR>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>BENEFICIARIOS PARTICIPANTE</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<FORM METHOD=POST ACTION="modificarBeneficiariosParticipanteConfirmado.jsp?idParticipante=<%=idParticipante%>" name="modificar">
				<CENTER>
				<%if (listaBeneficiarios.size() > 0) {				%>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
					<%if (mensaje != null) {					%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%>							</TD>
						</TR>
					<%}					%>
						<TR BGCOLOR="#0089CF" CLASS="Subseccion">
							<TH>NOMBRE</TH>
							<TH>PARENTESCO</TH>
							<TH>FECHA DE NACIMIENTO</TH>
							<TH>FECHA DE REGISTRO EN EL SISTEMA</TH>
							<TH>OBJETIVO</TH>
							<TH>AHORRO MENSUAL</TH>
						</TR>
					<%
					  for (int i = 0; i < listaBeneficiarios.size(); i++) {
					    ObjBeneficiario objBeneficiario = (ObjBeneficiario) listaBeneficiarios.get(i);
					    total += objBeneficiario.getPorcentaje();
					%>
						<input type="hidden" name="idBeneficiario" value="<%= objBeneficiario.getIdBeneficiario() %>"/>
						<TR>
							<TD BGCOLOR="#EAF4FF">
								<input type="text" name="nombre" size="32" value="<%= objBeneficiario.getNombre() %>"/>
							</TD>
							<TD BGCOLOR="#EAF4FF">
								<input type="text" name="descripcion" size="32" value="<%= objBeneficiario.getDescripcion() %>"/>
							</TD>
							<TD BGCOLOR="#EAF4FF">
								<INPUT size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(objBeneficiario.getFechaNacimiento())%>" name="fechaNacimiento" readonly="readonly" id="fechaNacimiento<%=i%>">
                                                                <SCRIPT> <!--
                                                                    if (!document.layers) {
                                                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaNacimiento<%=i%>,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                                                    }//-->
                                                                </SCRIPT>
							</TD>
							<TD BGCOLOR="#EAF4FF">
								<INPUT size="10" value="<%=HerramientasFecha.convierteLongACadenaCorta(objBeneficiario.getFechaAlta())%>" name="fechaAlta" readonly="readonly" id="fechaAlta<%=i%>">
                                                                <SCRIPT> <!--
                                                                    if (!document.layers) {
                                                                        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaAlta<%=i%>,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                                                    }//-->
                                                                </SCRIPT>
							</TD>
							<TD BGCOLOR="#EAF4FF">
								<input type="text" name="objetivo" size="32" value="<%= objBeneficiario.getObjetivo() %>" onKeypress="LP_data()"/>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<input type="text" name="porcentaje" size="10" value="<%= objBeneficiario.getPorcentaje() %>" onKeypress="LP_data()"/>
							</TD>
						</TR>
					<%}%>
					<tr>
						<table>
							<TR>
								<TD height="40" align="right">
									<A HREF="javascript:document.modificar.submit();">
										<img src="../imagenes/botonModificar.gif" border="0" alt=""/>
									</A>
								</TD>
								<TD height="40" align="right">
									<A HREF="listaBeneficiarios.jsp?idParticipante=<%= idParticipante %>">
										<img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
									</A>
								</TD>
							</TR>
						</table>
					</tr>
					</TABLE>
				<%} else { //fin del if								%>
					ESTE PARTICIPANTE NO TIENE BENEFICIARIOS
				<%}				%>
				</CENTER>
				</FORM>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../operacion/base.jsp"%>
