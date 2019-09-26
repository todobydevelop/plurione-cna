<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../participantes/validaSession.jsp"   %>
<%
	String plan = request.getParameter("plan");
	if(plan.equals("1"))request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "../participantes/menuCajadeAhorroParticipante.swf");
%>
<%@include file="../participantes/menu.jsp"%>
<%
  int idParticipante = objParticipante.getIdParticipante();
  Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Beneficiario");
  Vector listaBeneficiarios = new Vector();

  for (int i = 0; i < listaObjPC.size(); i++) {
    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
    ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
    listaBeneficiarios.add(objBeneficiario);
  }

  Vector listaObjPC2 = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Seguro");
  Vector listaBeneficiarios2 = new Vector();

  for (int i = 0; i < listaObjPC2.size(); i++) {
    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
    ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
    listaBeneficiarios2.add(objBeneficiario);
  }

  int total = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios
  String mensaje = request.getParameter("mensaje");
%>
<CENTER>
	<BR>
	<BR>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">&nbsp;&nbsp;	<B>BENEFICIARIOS PARTICIPANTE</B></TD>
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
								<%= objBeneficiario.getNombre() %>
							</TD>
							<TD BGCOLOR="#EAF4FF">
								<%= objBeneficiario.getDescripcion() %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<%= objBeneficiario.getPorcentaje() %>
							</TD>
							<TD BGCOLOR="#EAF4FF" class="lista" align="center">
								<A HREF = "eliminarBeneficiario.jsp?idBeneficiario=<%= objBeneficiario.getIdBeneficiario() %>&idParticipante=<%= idParticipante %>">
									Eliminar
								</A>
							</TD>
						</TR>
					<%}					%>
						<TR>
							<TD height="30" colspan="2" align="right" CLASS="campo">total:</TD>
							<TD align="center"><%= total %>								%
							</TD>
						</TR>
						<TR>
							<TD height="40" align="right" colspan="4">
								<A HREF="modificarBeneficiariosParticipante.jsp?idParticipante=<%= idParticipante %>">
									<img src="../imagenes/botonModificar.gif" border="0" alt=""/>
								</A>

				<%} else { //fin del if		%>
					<TD class="texto" align="center"> ESTE PARTICIPANTE NO TIENE BENEFICIARIOS</TD>
					<TR><TD align="center">
				<%}	%>
								<A HREF="agregarBeneficiario.jsp?idParticipante=<%= idParticipante %>">
									<img src="../imagenes/botonAgregar.gif" border="0"/>
								</A>
							</TD>
						</TR>
					</TABLE>
				</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../participantes/base.jsp"%>

