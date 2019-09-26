<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
	String plan = (String)request.getParameter("plan");
	if(plan.equals("1"))request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "../participantes/menuCajadeAhorroParticipante.swf");
%>

<%
int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
int idGrupo = Integer.parseInt(request.getParameter("idGrupo"));
Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Seguro");
Vector listaBeneficiarios = new Vector();
for (int i = 0; i < listaObjPC.size(); i++) {
	int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
	ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
	listaBeneficiarios.add(objBeneficiario);
}

	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");

int total = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios
String mensaje = request.getParameter("mensaje");
%>
	<link rel="stylesheet" href="../general.css">
	<TABLE width="100%" border="0" cellspacing="0" cellpadding="10"><SPAN class="texto">
	<TR valign="top">
		<TD valign="top" colspan="1"><IMG src="<%=dirWeb+"plecaSuperior.gif"%>" width="850" height="38" alt=""></TD>
	</TR>
		<TR><TD>
			<table border="0" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#111111" width="100%" id="AutoNumber1">
				<TR>
					<TD><IMG src="<%=dirWeb+"logoPluri.gif"%>"  alt=""></TD>
					<TD><IMG src="<%=dirInterno + nombresImagenes.get(""+idGrupo)%>"  alt=""></TD>
				</TR>
				<form name="estadoDeCuentaParticipanteFA" action="" method="POST">
				<CENTER>
					<BR>
						<BR>
							<TABLE width="80%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>Beneficiarios de Seguros</B>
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
							<TH>NOMBRE</TH>
							<TH>PARENTESCO</TH>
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
								<%=objBeneficiario.getPorcentaje() %>%
							</TD>
							<TD BGCOLOR="#EAF4FF" class="lista" align="center">
								<A HREF = "eliminarBeneficiario.jsp?idBeneficiario=<%= objBeneficiario.getIdBeneficiario() %>&idParticipante=<%= idParticipante %>&tipo=3">
									Eliminar
								</A>
							</TD>
						</TR>
					<%}%>
						<TR>
							<TD height="30" colspan="2" align="right" CLASS="campo">total:</TD>
							<TD align="center"><%= total %>								%
							</TD>
						</TR>

				<%} else { //fin del if		%>
					ESTE PARTICIPANTE NO TIENE BENEFICIARIOS DE SEGUROS
				<%}	%>
					</TABLE>
				</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
</form>
