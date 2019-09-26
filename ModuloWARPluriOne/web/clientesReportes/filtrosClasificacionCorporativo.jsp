<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.dat.*" session="true" %>
<%@page import="java.util.Map.Entry"%>
<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuReportesFA_DoFSCommand(command, args) {
	var menuReportesFAObj = InternetExplorer ? menuReportesFA : document.menuReportesFA;
	if (command == "_blank") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}
function menuReportesPP_DoFSCommand(command, args) {
	var menuReportesPPObj = InternetExplorer ? menuReportesPP : document.menuReportesPP;
	if (command == "_blank") {
		window.open(args ,'_blank','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=no,scrollbars=yes,resizable=no');
	}
	if (command == "cerrar") {
		window.close();
	}
}

// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuReportesFA_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuReportesFA_DoFSCommand(command, args)\n');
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
<script type="text/javascript" >
 function deshabilita(objc){
	 var filtro=objc.value;
	 if(filtro==0){
		 for(var i=1;i<objc.length;i++){
			 objc[i].selected=false;
		 }
	 }
 }
  function habilita(objc){
	  var filtro=objc.value;
	  for(var i=1;i<objc.length;i++){
	 	 objc[i].selected=true;
	 }

 }
 </script>
 <script src="../popcalendar.js" type="text/javascript"></script>
 <script src="../resources/reportes.js" type="text/javascript" ></script>
<script src="../resources/prototype.js" type="text/javascript" ></script>
 <script src="../resources/general.js" type="text/javascript" ></script>
<%
ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");
if(request.getParameter("idGrupo")!=null){
            grupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
    }
if(grupo != null){
Hashtable parametros   = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());
String requestTituloFondo=(String)request.getParameter("requestTituloFondo");
}
%>
<%@ include file="../clientes/menu.jsp" %>
<%	long longfechaUltimoMovineto=new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(grupo.getIdGrupo(),plan);
	String FechaUltimoMovimiento=HerramientasFecha.convierteLongACadenaCorta(longfechaUltimoMovineto);
	%>

	<!--*************************************START DIV PARA FILTROS *************************************************************** --->
<div id="divFiltros"  align="center"  style="margin:30px">
 <form  id="formCombosDinamicos" name="formCombosDinamicos" >
	<input type="hidden" value="100" id="paginadoPor" name="paginadoPor"  size="4">

	<%//Codigo para combos
	//TODO activar para clasificacion 6º parametro
		String clasificacionTitulos[]={"Region","Sucursal","Nomina","Contrato","Participante"};//,"Puesto"};-->cuando se agrege ala clasificacion
		for(int tipo=0;tipo<clasificacionTitulos.length;tipo++){
			String divCombo="";
			String combo="";
			ArrayList datosCombo=new ArrayList();
			datosCombo=new sis.neg.NegClasificacion().getDatosCombo(grupo.getIdGrupo(),tipo+1);
			divCombo="<div  CLASS='lista' id='divClasificacion"+(tipo+1)+"' style='float:left'>"+clasificacionTitulos[tipo];
			combo="<br><select  multiple='multiple' id='selectClasificacion"+(tipo+1)+"' "+"name='selectClasificacion"+(tipo+1)+"' onChange='deshabilita(this)' onDblClick='habilita(this)'  >"+
						"<option value='0' selected='selected' >Sin Filtro</option>";
			for(int i=0;i<datosCombo.size();i++){
				DatComboClasificion datoCombo=((DatComboClasificion)datosCombo.get(i));
				combo+="<option value='"+datoCombo.getValor()+"'>"+datoCombo.getCampo()+"</option>";
			}
			combo+="</select>";
			divCombo+=(combo+"</div>");
			out.println(divCombo);
	}
	%>
	<div style='clear:left;margin-left:30px' >
		<input type="button" value="Filtrar" id="Filtrar" name="Filtrar">
	</div>
	</form>
	<div id="avance" style="display: none">
		<img alt="" src="../imagenes/ajax-loader.gif" />
	</div>
	<!--Resultado de los filtros por Ajax-->
	<div id="divResultadoCombosDinamicos" style="clear:left" align="left" >
	</div>
	<!-- Codigo para enviar combos por ajax-->
	<script  type="text/javascript" >
    $('Filtrar').onclick=function(){
        parametros=$('formCombosDinamicos').serialize();
		visualizaURL('resultadoFiltrosClasificacion.jsp?idGrupo=<%=grupo.getIdGrupo()%>',{'parametros': parametros, contenedor: 'divResultadoCombosDinamicos', loading: 'avance'});
    }
    </script>
</div>
<!--************************************* END DIV PARA FILTROS *************************************************************** --->
<%@ include file="../clientes/base.jsp" %>
