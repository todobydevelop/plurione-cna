<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
	String plan = request.getParameter("plan");
%>
<%

int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
int idGrupo = Integer.parseInt(request.getParameter("idGrupo"));
int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
String mensaje="";

	Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");

Vector listaSeguros = new sis.ejb.AccesoEJB().inicializaEjbSeguros().traerSeguros(idCuenta);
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
				<B>Poliza de Seguro</B>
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
						</TR>
					<%
					  for (int i = 0; i < listaSeguros.size(); i++) {
					    ObjSeguro objSeguro = (ObjSeguro) listaSeguros.get(i);
					%>
						<TR>
							<TD BGCOLOR="#EAF4FF" class="campoReporte">
								<%= objSeguro.getMecanica() %>
							</TD>
							<TD BGCOLOR="#EAF4FF" class="campoReporte">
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
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%= sis.neg.HerramientasFormato.formatoNumero(objSeguro.getMonto()) %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%= objSeguro.getNumeroPoliza() %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%= objSeguro.getAseguradora() %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
							<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(objSeguro.getInicioVigencia())%>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%=sis.neg.HerramientasFecha.convierteLongACadenaCorta(objSeguro.getFinVigemcia())%>
							</TD>
						</TR>
						<%}			%>
						<TR>
							<TD height="40" align="center" colspan="7">

				<%} else { //fin del if		%>
					ESTE PARTICIPANTE NO TIENE POLIZA DE SEGURO
				<%}	%>
					</TABLE>
				</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
</form>
