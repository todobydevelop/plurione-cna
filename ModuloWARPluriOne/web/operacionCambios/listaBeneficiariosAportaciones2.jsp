<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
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
Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Aportacion");
Vector listaBeneficiarios = new Vector();
for (int i = 0; i < listaObjPC.size(); i++) {
	int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
	ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
	listaBeneficiarios.add(objBeneficiario);
}
Hashtable tipoMovimiento = null;
if(((String) session.getAttribute("plan")).equals("3")){
	tipoMovimiento = new Hashtable();
	tipoMovimiento.put("1","Aportación Patrimonial");
	tipoMovimiento.put("2","Aportación Ordinaria");
	tipoMovimiento.put("3","Aportación Universitaria");
	tipoMovimiento.put("4","Aportación Extraordinaria");
}

int total = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios
String mensaje = request.getParameter("mensaje");
%>
<CENTER>
	<BR>
	<BR>
	<TABLE width="80%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>BENEFICIARIOS PARTICIPANTE</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
				<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<%if (listaBeneficiarios.size() > 0) {				%>

					<%if (mensaje != null) {					%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%></TD>
						</TR>
					<%}					%>
						<TR BGCOLOR="#0089CF" CLASS="Subseccion">
							<TH>TIPO DE APORTACION</TH>
							<TH>NOMBRE</TH>
							<TH>DESCRIPCIÓN</TH>
							<TH>PORCENTAJE</TH>
							<TH>ELIMINAR</TH>
						</TR>
						<%
						for (int i = 0; i < listaBeneficiarios.size(); i++) {
							ObjBeneficiario objBeneficiario = (ObjBeneficiario) listaBeneficiarios.get(i);
							total += objBeneficiario.getPorcentaje();
							%>
							<TR>
								<TD BGCOLOR="#EAF4FF">
								<%= tipoMovimiento.get(""+objBeneficiario.getEdad()) %>
								</TD>
								<TD BGCOLOR="#EAF4FF">
								<%= objBeneficiario.getNombre() %>
								</TD>
								<TD BGCOLOR="#EAF4FF">
								<%= objBeneficiario.getDescripcion() %>
								</TD>
								<TD align="center" BGCOLOR="#EAF4FF">
								<%=objBeneficiario.getPorcentaje() %>%
								</TD>
								<TD BGCOLOR="#EAF4FF" class="lista" align="center">
									<A HREF = "eliminarBeneficiario.jsp?idBeneficiario=<%= objBeneficiario.getIdBeneficiario() %>&idParticipante=<%= idParticipante %>&tipo=4">
									Eliminar
									</A>
								</TD>
							</TR>
							<%}					%>
							<TR>
								<TD height="30" colspan="3" align="right" CLASS="campo">total:</TD>
								<TD align="center"><%= total %>								%
								</TD>
							</TR>
							<TR>
								<TD height="40" align="center" colspan="4">
									<A HREF="agregarBeneficiarioSeguro.jsp?idParticipante=<%= idParticipante %>">
									<img src="../imagenes/botonAgregar.gif" border="0"/>
									</A>
								</TD>
							</TR>
							<%} else { //fin del if		%>
							ESTE PARTICIPANTE NO TIENE BENEFICIARIOS
							<TR><TD>
								<A HREF="agregarBeneficiarioSeguro.jsp?idParticipante=<%= idParticipante %>">
									<img src="../imagenes/botonAgregar.gif" border="0"/>
								</A>
							</TD>
							</TR>
							<%}	%>
				</TABLE>
				</CENTER>
				<BR>
</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../operacion/base.jsp"%>
