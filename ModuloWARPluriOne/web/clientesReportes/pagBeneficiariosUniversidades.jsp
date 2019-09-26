<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
	int idParticipante = (Integer.valueOf(request.getParameter("idParticipante"))).intValue();
	ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipante);

	int idUsuario = 0;
	if(request.getParameter("idUsuario") != null)
	idUsuario = Integer.parseInt(request.getParameter("idUsuario"));

	ObjUsuario objUsuario = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().buscaUsuario(idUsuario);

	int tipoUsuario = objUsuario.getTipo();
	String plan = "";

	if(request.getParameter("plan")!=null) plan = request.getParameter("plan");
	else plan = (String)session.getAttribute("plan");


	long hi=new Date().getTime();
	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

	Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
	Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");

  Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Beneficiario");
  Vector listaBeneficiarios = new Vector();
  for (int i = 0; i < listaObjPC.size(); i++) {
    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
    ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
    listaBeneficiarios.add(objBeneficiario);
  }
  int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante,plan);

  double total = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios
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
					<TD><IMG src="<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%>"  alt=""></TD>
				</TR>
				<form name="estadoDeCuentaParticipanteFA" action="" method="POST">
				<CENTER>
					<BR>
						<BR>
							<TABLE width="80%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>Beneficiarios de Universidades</B>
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
							<TH>EDAD</TH>
							<TH>OBJETIVO</TH>
							<TH>CANTIDAD ACUMULADA</TH>
						</TR>
					<%
					  for (int i = 0; i < listaBeneficiarios.size(); i++) {
					    ObjBeneficiario objBeneficiario = (ObjBeneficiario) listaBeneficiarios.get(i);
						double saldo = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenerSaldoBeneficiario(idCuenta,1001,objBeneficiario.getIdBeneficiario());
					    total += saldo;
					%>
						<TR>
							<TD BGCOLOR="#EAF4FF">
								<%= objBeneficiario.getNombre() %>
							</TD>
							<TD BGCOLOR="#EAF4FF">
								<%= objBeneficiario.getDescripcion() %>
							</TD>
							<TD BGCOLOR="#EAF4FF">
								<%= objBeneficiario.getEdad() %>
							</TD>
							<TD BGCOLOR="#EAF4FF">
								<%= objBeneficiario.getObjetivo() %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<%=sis.neg.HerramientasFormato.formatoNumero(saldo)%>
							</TD>
						</TR>
					<%}%>
					<TR>
							<TD BGCOLOR="#EAF4FF">
								&nbsp;
							</TD>
							<TD BGCOLOR="#EAF4FF">
								&nbsp;
							</TD>
							<TD BGCOLOR="#EAF4FF">
								&nbsp;
							</TD>
							<TD BGCOLOR="#EAF4FF">
								Total:
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF">
								<%=sis.neg.HerramientasFormato.formatoNumero(total)%>
							</TD>
						</TR>
				<%} else { //fin del if		%>
					ESTE PARTICIPANTE NO TIENE BENEFICIARIOS DE UNIVERSIDADES
				<%}	%>
					</TABLE>
				</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
</form>
