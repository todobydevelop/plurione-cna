<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<style type="text/css">
.imprimir_movimientos_negrita{
	font-size : 10px;
	font-weight: bold;
	font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
	color:#000000;
	padding: 0 1;
}
</style>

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


        long fechaL =0;
        if(tipoUsuario == 1 | tipoUsuario == 2){
            fechaL = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(), plan) ;
        }else{
            fechaL = sis.neg.HerramientasFecha.obtenFinDia(sis.neg.HerramientasFecha.convierteCadenaCortaALongReal((String)parametros.get("92")));
        }
        //        new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(), plan) ;
        //String fecha = (String)request.getParameter("fechaCadena");
        //long fechaTmp = sis.neg.HerramientasFecha.convierteCadenaALong(fecha.toString());
        long fechaLong = sis.neg.HerramientasFecha.obtenFinDia(fechaL);
      ;
        //1.- Aportación Universitaria 2.- Intereses Universitarios 3.- Retiros Universitarios
        double[] valoresUniv = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().getMontosUniversitarios(idCuenta, fechaLong);
        valoresUniv[0] = valoresUniv[0]/listaBeneficiarios.size();
        valoresUniv[1] = valoresUniv[1]/listaBeneficiarios.size();
        valoresUniv[2] = valoresUniv[2]/listaBeneficiarios.size();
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
                                <TR>
                                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                                    <TR>
                                        <td align="right" class="imprimir_movimientos_negrita">Fecha de Actualizaci&oacute;n: <%=sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(fechaL)) %></td>
                                    </tr>
                                </TABLE>
                                </TR>
				<form name="estadoDeCuentaParticipanteFA" action="" method="POST">
				<CENTER>
					<BR>
						<BR>
							<TABLE width="80%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>Personas Designadas</B>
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
							<TH>FECHA ALTA</TH>
                                                        <TH>EDAD DE ALTA</TH>
							<TH>FECHA DE NACIMIENTO</TH>
							<TH>EDAD ACTUAL</TH>
							<TH>OBJETIVO</TH>
							<TH>CANTIDAD ACUMULADA</TH>
							<TH>INTERESES</TH>
							<TH>RETIROS</TH>
							<TH>SALDO</TH>
						</TR>
					<%
                                          double cantidadAcumulada = 0.0, intereses = 0.0, retiros = 0.0;
					  for (int i = 0; i < listaBeneficiarios.size(); i++) {
                                                ObjBeneficiario objBeneficiario = (ObjBeneficiario) listaBeneficiarios.get(i);
                                                double subTotal = valoresUniv[0] + valoresUniv[1] - valoresUniv[2];
						cantidadAcumulada += valoresUniv[0];
						intereses += valoresUniv[1];
						retiros += valoresUniv[2];
					%>
						<TR>
							<TD BGCOLOR="#EAF4FF" class="campoReporte">
								<%= objBeneficiario.getNombre() %>
							</TD>
							<TD BGCOLOR="#EAF4FF" class="campoReporte">
								<%= objBeneficiario.getDescripcion() %>
							</TD>
                                                        <%if(objBeneficiario.getFechaAlta() == 0){%>
                                                        <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								No definida
							</TD>
                                                        <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								No definida
							</TD>
                                                        <%}else{%>
                                                        <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%= sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(objBeneficiario.getFechaAlta()))%>
							</TD>
                                                        <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
                                                            <%=Math.abs((int)((( objBeneficiario.getFechaNacimiento()-objBeneficiario.getFechaAlta())/(1000 * 60 * 60 * 24))/365))%>
							</TD>
                                                        <%}%>
                                                        <%if(objBeneficiario.getFechaNacimiento() == 0){%>
                                                        <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								No definida
							</TD>
                                                        <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								-
							</TD>
                                                        <%}else{%>
                                                        <TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%= sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(objBeneficiario.getFechaNacimiento())) %>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%= ((int)((( new Date().getTime() -objBeneficiario.getFechaNacimiento())/(1000 * 60 * 60 * 24))/365))%>
                                                                <%/*=(int)(sis.neg.HerramientasFecha.diferenciaDeDiasEfectivos(fechaLong,objBeneficiario.getFechaNacimiento()))/360*/%>
							</TD>
                                                        <%}%>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(objBeneficiario.getObjetivo()))%>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%=sis.neg.HerramientasFormato.formatoNumero(valoresUniv[0])%>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%=sis.neg.HerramientasFormato.formatoNumero(valoresUniv[1])%>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%=sis.neg.HerramientasFormato.formatoNumero(valoresUniv[2])%>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<%=sis.neg.HerramientasFormato.formatoNumero(subTotal)%>
							</TD>
						</TR>
					<%}%>
					<TR>
							<TD BGCOLOR="#EAF4FF">&nbsp;

							</TD>
							<TD BGCOLOR="#EAF4FF">&nbsp;

							</TD>
							<TD BGCOLOR="#EAF4FF">&nbsp;

							</TD>
							<TD BGCOLOR="#EAF4FF">&nbsp;

							</TD>
							<TD BGCOLOR="#EAF4FF">&nbsp;

							</TD>
                                                        <TD BGCOLOR="#EAF4FF">&nbsp;

							</TD>
							<TD BGCOLOR="#EAF4FF" class="campoReporte" >
                                                            <strong>Total</strong>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<strong><%=sis.neg.HerramientasFormato.formatoNumero(cantidadAcumulada)%></strong>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<strong><%=sis.neg.HerramientasFormato.formatoNumero(intereses)%></strong>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<strong><%=sis.neg.HerramientasFormato.formatoNumero(retiros)%></strong>
							</TD>
							<TD align="center" BGCOLOR="#EAF4FF" class="campoReporte">
								<strong><%=sis.neg.HerramientasFormato.formatoNumero(cantidadAcumulada + intereses - retiros)%></strong>
							</TD>
						</TR>
				<%} else { //fin del if		%>
					No se han dado de alta personas designadas.
				<%}	%>
					</TABLE>
				</CENTER>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
</form>
