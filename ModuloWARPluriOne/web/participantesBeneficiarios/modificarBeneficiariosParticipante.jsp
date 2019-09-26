<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../participantes/validaSession.jsp"   %>
<%
  if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
    request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
  }
  if (((String) session.getAttribute("plan")).equals("2")) {
    request.setAttribute("swf", "../participantes/menuPlandePensionParticipante.swf");
  }
%>
<%@include file="../participantes/menu.jsp"%>
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  String plan = ((String) session.getAttribute("plan"));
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
							<TH>DESCRIPCIÓN</TH>
							<TH>PORCENTAJE</TH>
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
							<TD align="center" BGCOLOR="#EAF4FF">
								<input type="text" name="porcentaje" size="10" value="<%= objBeneficiario.getPorcentaje() %>%"/>
							</TD>
						</TR>
					<%}					%>
						<TR>
							<TD height="30" colspan="2" align="right" CLASS="campo">total:</TD>
							<TD align="center"><%= total %>								%
							</TD>
						</TR>
						<TR>
							<TD height="40" align="right" colspan="3">
								<A HREF="javascript:document.modificar.submit();">
									<img src="../imagenes/botonModificar.gif" border="0" alt=""/>
								</A>
							</TD>
						</TR>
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
<%@include file="../participantes/base.jsp"%>
