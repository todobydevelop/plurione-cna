<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<%
	String plan = (String)request.getParameter("plan");
	if(plan.equals("1"))request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "../participantes/menuCajadeAhorroParticipante.swf");
%>

<%
Map nombres = new TreeMap();
ObjAportacionesBeneficiario oabTotal = new ObjAportacionesBeneficiario();

NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("##0");

int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
ObjParticipante objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipante);

int idGrupo = Integer.parseInt(request.getParameter("idGrupo"));
String tipoUsuario = "";
if(request.getParameter("tipoUsuario")!=null) tipoUsuario = request.getParameter("tipoUsuario");

Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Aportacion");
Vector listaBeneficiarios = new Vector();
boolean existe = false;
double validaMostrar = 0.0, validaMostrarTotal = 0.0;

try{

for (int i = 0; i < listaObjPC.size(); i++) {
	int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
	ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
		existe = false;
	Iterator a = nombres.entrySet().iterator();
	while(a.hasNext()) {
		Map.Entry e = (Map.Entry)a.next();
		ObjAportacionesBeneficiario oab = (ObjAportacionesBeneficiario)e.getValue();
		if(objBeneficiario.getNombre().equals(oab.nombre))existe=true;
	}
	if(!existe){
		ObjAportacionesBeneficiario oab = new ObjAportacionesBeneficiario();
		oab.descripcion = objBeneficiario.getDescripcion();
		oab.nombre = objBeneficiario.getNombre();
		if((objBeneficiario.getEdad())==1){
			oab.patrimonial = objBeneficiario.getPorcentaje();
		}else if((objBeneficiario.getEdad())== 2){
			oab.ordinaria = objBeneficiario.getPorcentaje();
		}else if((objBeneficiario.getEdad())== 3){
			oab.universitaria = objBeneficiario.getPorcentaje();
		}else if((objBeneficiario.getEdad())== 4){
			oab.extraordinaria = objBeneficiario.getPorcentaje();
		}
		nombres.put(objBeneficiario.getNombre(),oab);

		if(tipoUsuario.equals("3") || tipoUsuario.equals("4")){
			validaMostrarTotal += oab.patrimonial + oab.ordinaria + oab.universitaria;
		}else{
			validaMostrarTotal += oab.patrimonial + oab.ordinaria + oab.universitaria + oab.extraordinaria;
		}

	}else{
		ObjAportacionesBeneficiario oab = (ObjAportacionesBeneficiario)nombres.get(objBeneficiario.getNombre());
		oab.descripcion = objBeneficiario.getDescripcion();
		oab.nombre = objBeneficiario.getNombre();
		if((objBeneficiario.getEdad())==1){
			oab.patrimonial = objBeneficiario.getPorcentaje();
		}else if((objBeneficiario.getEdad())== 2){
			oab.ordinaria = objBeneficiario.getPorcentaje();
		}else if((objBeneficiario.getEdad())== 3){
			oab.universitaria = objBeneficiario.getPorcentaje();
		}else if((objBeneficiario.getEdad())== 4){
			oab.extraordinaria = objBeneficiario.getPorcentaje();
		}
		nombres.put(objBeneficiario.getNombre(),oab);

		if(tipoUsuario.equals("3") || tipoUsuario.equals("4")){
			validaMostrarTotal += oab.patrimonial + oab.ordinaria + oab.universitaria;
		}else{
			validaMostrarTotal += oab.patrimonial + oab.ordinaria + oab.universitaria + oab.extraordinaria;
		}

	}

}}catch(Exception e){
e.printStackTrace();
}

	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");

double total = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios
String mensaje = request.getParameter("mensaje");

  	Hashtable parametros 			=	new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
    Hashtable parametrosEtiquetas = null;
    if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(idGrupo);
    }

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
				<B>Beneficiarios de Aportaciones</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
				<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<%if (!(nombres.isEmpty()) & validaMostrarTotal > 0.0) {%>
					<%if (mensaje != null) {%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%></TD>
						</TR>
					<%}%>
					<TR BGCOLOR="#0089CF" CLASS="Subseccion">
						<TH rowspan="2">NOMBRE</TH>
						<%if(((String)parametros.get("164")).equals("Si")){%>
						<TH colspan="3">APORTACION </TH>
						<%}else{%>
						<TH colspan="4">APORTACION </TH>
						<%}%>
						<TH rowspan="2">PARENTESCO</TH>
					</TR>
					<TR BGCOLOR="#0089CF" CLASS="Subseccion">
						<TH><%=(String)(parametrosEtiquetas.get("1001"))%></TH>
						<TH><%=(String)(parametrosEtiquetas.get("1002"))%></TH>
						<TH><%=(String)(parametrosEtiquetas.get("1003"))%></TH>
                                                <%if(((String)parametros.get("164")).equals("No")){%>
						<TH><%=(String)(parametrosEtiquetas.get("1026"))%></TH>
						<%}%>
					</TR>
						<%Iterator a = nombres.entrySet().iterator();

						while(a.hasNext()) {
							Map.Entry e = (Map.Entry)a.next();
							ObjAportacionesBeneficiario oab = (ObjAportacionesBeneficiario)e.getValue();

							oabTotal.patrimonial += oab.patrimonial;
							oabTotal.ordinaria += oab.ordinaria;
							oabTotal.universitaria += oab.universitaria;
							oabTotal.extraordinaria += oab.extraordinaria;

							if(tipoUsuario.equals("3") || tipoUsuario.equals("4")){
								validaMostrar = oab.patrimonial + oab.ordinaria + oab.universitaria;
							}else{
								validaMostrar = oab.patrimonial + oab.ordinaria + oab.universitaria + oab.extraordinaria;
							}

							if(validaMostrar > 0.0){
							%>
							<TR BGCOLOR="#EAF4FF" class="campoReporte">
								<Td ><%=oab.nombre%></Td>
                                                                <Td><%=sis.neg.HerramientasFormato.formatoNumeroS$(oab.patrimonial)%>%</Td>
								<Td><%=sis.neg.HerramientasFormato.formatoNumeroS$(oab.ordinaria)%>%</Td>
								<Td><%=sis.neg.HerramientasFormato.formatoNumeroS$(oab.universitaria)%>%</Td>
								<%if(((String)parametros.get("164")).equals("No")){%>
								<Td><%=sis.neg.HerramientasFormato.formatoNumeroS$(oab.extraordinaria)%>%</Td>
								<%}%>
								<Td><%=oab.descripcion%></Td>
							</TR>
							<%}}

							if(validaMostrarTotal > 0.0){
							%>
							<TR BGCOLOR="#EAF4FF"  class="campoReporte">
								<Td >Total</Td>
								<Td><%=sis.neg.HerramientasFormato.formatoNumeroS$(oabTotal.patrimonial)%>%</Td>
								<Td><%=sis.neg.HerramientasFormato.formatoNumeroS$(oabTotal.ordinaria)%>%</Td>
								<Td><%=sis.neg.HerramientasFormato.formatoNumeroS$(oabTotal.universitaria)%>%</TD>
								<%if(((String)parametros.get("164")).equals("No")){%>
								<Td><%=sis.neg.HerramientasFormato.formatoNumeroS$(oabTotal.extraordinaria)%>%</Td>
								<%}}%>
								<Td>&nbsp;</Td>
							</TR>
							<%} else { //fin del if		%>
							No se han dado de alta beneficiarios de aportaciones.
							<%}	%>
				</TABLE>
				</CENTER>
				<BR>
		</TD>
		</TR>
	</TABLE>
</CENTER>
</form>
