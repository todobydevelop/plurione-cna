<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuCajadeAhorroParticipante_DoFSCommand(command, args) {
	var menuCajadeAhorroParticipanteObj = InternetExplorer ? menuCajadeAhorroParticipante : document.menuCajadeAhorroParticipante;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}
function menuReportesPP_DoFSCommand(command, args) {
	var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
	}
	if (command == "cerrar") {
		window.close();
	}
}

// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuCajadeAhorroParticipante_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuCajadeAhorroParticipante_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');

	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuReportesPP_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuReportesPP_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');
}
//-->
</SCRIPT>
<%
	String plan = request.getParameter("plan");

	Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
	int botMulti = 0;
	int botPres  = 0;
        int botRetiro  = 0;
        int botDescuento  = 0;
        int botDescuentoCuota  = 0;
        
        int bflex1 = 0;
        int bflex2 = 0;
        int bflex3 = 0;
        int bflex4 = 0;
        
        int reportePrestamos = 0;
	if(((String)parametrosB.get("59")).equals("3")){ //Si es la Caja de Ahorro Multiplan
		botMulti = 1;
	}
	if(((String)parametrosB.get("10")).equals("Si") & ((String)parametrosB.get("190")).equals("Si")){ //Se admiten préstamos
		botPres = 1;
	}
        if(((String)parametrosB.get("217")).equals("Si")){
            botRetiro = 1;
        }
        if(((String)parametrosB.get("212")).equals("Si")){//Empresa tipo Jabil
            botDescuento = 1;
        }
        if(((String)parametrosB.get("248")).equals("Si") | ((String)parametrosB.get("212")).equals("Si")){//Empresa admite descuentos
            botDescuentoCuota = 1;
        }
        if(((String)parametrosB.get("168")).equals("Si")){
            reportePrestamos = 4;
        }
        
        if(((String)parametrosB.get("240")).equals("Si")){
            bflex1 = 1;
        }
        if(((String)parametrosB.get("241")).equals("Si")){
            bflex2 = 1;
        }
        if(((String)parametrosB.get("242")).equals("Si")){
            bflex3 = 1;
        }
        if(((String)parametrosB.get("243")).equals("Si")){
            bflex4 = 1;
        }
        
    String requestTituloFondo=(String)parametrosB.get("99");
	if(plan.equals("1"))request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&botRepPres="+reportePrestamos+"&plan="+plan+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
%>
<%@ include file="../participantes/menu.jsp" %>
<%
Map nombres = new TreeMap();
ObjAportacionesBeneficiario oabTotal = new ObjAportacionesBeneficiario();

NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("##0");

Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(objParticipante.getIdParticipante(), plan, "Aportacion");
Vector listaBeneficiarios = new Vector();

boolean existe = false;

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
	}
}}catch(Exception e){
e.printStackTrace();
}
	ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
	String dirWeb 			  = texto.getString("dirWeb");
	String dirInterno 			= texto.getString("dirInterno");

double total = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios
String mensaje = request.getParameter("mensaje");

  	Hashtable parametros 			=	new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
    Hashtable parametrosEtiquetas = null;
    if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
    }
%>
<CENTER>
	<BR>
	<BR>
	<TABLE width="80%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">&nbsp;&nbsp;
				<B>BENEFICIARIOS APORTACIONES</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<CENTER>
				<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<%if (!(nombres.isEmpty())) {%>
					<%if (mensaje != null) {%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%></TD>
						</TR>
					<%}%>
					<TR BGCOLOR="#0089CF" CLASS="Subseccion">
						<TH rowspan="2">NOMBRE</TH>
						<TH colspan="4">APORTACION </TH>
						<TH rowspan="2">PARENTESCO</TH>
					</TR>
					<TR BGCOLOR="#0089CF" CLASS="Subseccion">
						<TH><%=(String)(parametrosEtiquetas.get("1001"))%></TH>
						<TH><%=(String)(parametrosEtiquetas.get("1002"))%></TH>
						<TH><%=(String)(parametrosEtiquetas.get("1003"))%></TH>
						<TH><%=(String)(parametrosEtiquetas.get("1026"))%></TH>
					</TR>
						<%Iterator a = nombres.entrySet().iterator();

						while(a.hasNext()) {
							Map.Entry e = (Map.Entry)a.next();
							ObjAportacionesBeneficiario oab = (ObjAportacionesBeneficiario)e.getValue();

							oabTotal.patrimonial += oab.patrimonial;
							oabTotal.ordinaria += oab.ordinaria;
							oabTotal.universitaria += oab.universitaria;
							oabTotal.extraordinaria += oab.extraordinaria;

							%>
							<TR BGCOLOR="#EAF4FF" class="campoReporte" align="center">
								<TD ><%=oab.nombre%></TD>
                                                                <TD><%=sis.neg.HerramientasFormato.formatoNumeroS$(oab.patrimonial)%>%</TD>
								<TD><%=sis.neg.HerramientasFormato.formatoNumeroS$(oab.ordinaria)%>%</TD>
								<TD><%=sis.neg.HerramientasFormato.formatoNumeroS$(oab.universitaria)%>%</TD>
								<TD><%=sis.neg.HerramientasFormato.formatoNumeroS$(oab.extraordinaria)%>%</TD>
								<TD><%=oab.descripcion%></TD>
							</TR>
							<%}%>
							<TR  BGCOLOR="#EAF4FF" class="campoReporte" align="center">
								<TD >Total</TD>
								<TD><%=sis.neg.HerramientasFormato.formatoNumeroS$(oabTotal.patrimonial)%>%</TD>
								<TD><%=sis.neg.HerramientasFormato.formatoNumeroS$(oabTotal.ordinaria)%>%</TD>
								<TD><%=sis.neg.HerramientasFormato.formatoNumeroS$(oabTotal.universitaria)%>%</TD>
								<TD><%=sis.neg.HerramientasFormato.formatoNumeroS$(oabTotal.extraordinaria)%>%</TD>
								<TD>&nbsp;</TD>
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
<%@ include file="../participantes/base.jsp" %>
