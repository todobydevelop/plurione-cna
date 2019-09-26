<%@page contentType="text/html; charset=utf-8" import="sis.obj.*,sis.neg.*,java.util.*,sis.dat.*" session="true" %>
<%@page import="java.util.Map.Entry"%>
<SCRIPT LANGUAGE='JavaScript' >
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
    function elementoSeleccionado(tipo) {
        if(tipo===1){
            parametros = $('formCombosDinamicos').serialize();
            visualizaURL('datosSelectsFiltrosClasificacionEtiquetas.jsp', {'parametros': parametros, contenedor: 'divCombos', loading: 'avance'});
        }
    }
</script>
<script src="../popcalendar.js" type="text/javascript"></script>
<script src="../resources/reportes.js" type="text/javascript" ></script>
<script src="../resources/prototype.js" type="text/javascript" ></script>
<script src="../resources/general.js" type="text/javascript" ></script>
<%
    ObjGrupo grupo = (ObjGrupo) session.getAttribute("ObjGrupo");
    if (grupo != null) {
        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(grupo.getIdGrupo());
        if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3") || ((String) session.getAttribute("plan")).equals("4")) {
            request.setAttribute("swf", "menuReportesFA.swf?tasa=" + (String) parametros.get("8") + "&solicitante=" + ((ObjUsuario) session.getAttribute("ObjUsuario")).getNombre() + "&fechaFin=" + HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametros.get("2"))) + "&verIndividuales=" + (String) session.getAttribute("tipoUsuario"));
        }
        if (((String) session.getAttribute("plan")).equals("2")) {
            request.setAttribute("swf", "menuReportesPP.swf");
        }
    }
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    try{
    long longfechaUltimoMovineto = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(grupo.getIdGrupo(), plan);
    String FechaUltimoMovimiento = HerramientasFecha.convierteLongACadenaCorta(longfechaUltimoMovineto);
%>

<!--*************************************START DIV PARA FILTROS *************************************************************** --->
<div id="divFiltros"  align="center"  style="margin:30px">
    <form  id="formCombosDinamicos" name="formCombosDinamicos" >
        <p class="lista" align="left">Fecha<INPUT size="10"  readonly="readonly"  value="<%=FechaUltimoMovimiento%>" name="fechaSeleccionada1"  id="fechaSeleccionada1">
            <SCRIPT type="text/javascript"><!--

    if (!document.layers) {
        document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaSeleccionada1,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
    }//-->
            </SCRIPT>
            &nbsp;&nbsp;Paginado por:
            <input type="text" value="100" id="paginadoPor" name="paginadoPor"  size="4">
        </p>
        <div id="divCombos" align="center">
        <%//Codigo para combos
            //TODO activar para clasificacion 6� parametro
           String clasificacionTitulos[] = {"Region", "Sucursal", "Nomina"};//,"Puesto"};-->cuando se agrege ala clasificacion
            for (int tipo = 0; tipo < clasificacionTitulos.length; tipo++) {
                String divCombo = "";
                String combo = "";
                ArrayList datosCombo = new ArrayList();
                datosCombo = new sis.neg.NegClasificacion().getDatosComboFiltrosClasificacion(grupo.getIdGrupo(), tipo + 1);
                divCombo = "<div  CLASS='lista' id='divClasificacion" + (tipo + 1) + "' style='float:left'>" + clasificacionTitulos[tipo];
                combo = "<br><select id='selectClasificacion" + (tipo + 1) + "' " + "name='selectClasificacion" + (tipo + 1) + "' onChange='elementoSeleccionado(" + (tipo + 1) + ")' >"
                        + "<option value='0' selected='selected' >Sin Filtro</option>";
                for (int i = 0; i < datosCombo.size(); i++) {
                    DatComboClasificion datoCombo = ((DatComboClasificion) datosCombo.get(i));
                    combo += "<option value='" + datoCombo.getValor() + "'>" + datoCombo.getCampo() + "</option>";
                }
                combo += "</select>";
                divCombo += (combo + "</div>");
                out.println(divCombo);
            }
        %>
        </div>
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
    <script  type="text/javascript">
    $('Filtrar').onclick = function(){
    parametros = $('formCombosDinamicos').serialize();
            visualizaURL('resultadoFiltrosClasificacion.jsp', {'parametros': parametros, contenedor: 'divResultadoCombosDinamicos', loading: 'avance'});
    };
    </script>
    </div>
<%}catch(Exception e){
String mensajeDeError = "filtrosClasificacionEtiquetas.jsp";
mensajeDeError+=e.getMessage()+"\n";
StackTraceElement elements[] = e.getStackTrace();
for (int i=0; i<elements.length; i++ ){
    mensajeDeError+=elements[i]+"\n";
}

sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),106,1,objGrupo.getIdGrupo(), new Date().getTime(),-999,mensajeDeError,new Date().getTime(),new Date().getTime(),plan);
%>
    
    <BR><BR>
    <CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>FILTROS CLASIFICACION</B></TD></TR>
    <TR>
	<TD BGCOLOR="#FFFFFF">
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                <TR>
                    <TD CLASS="textoMensaje"><p>Ocurrió un error al mostrar los filtros de clasificación.</p></TD>
                    <!--<%=e.getMessage()%>-->
		</TR>
            </TABLE>
            <BR>
	</TD>
    </TR>
</TABLE>
                </CENTER>
                <!--
                    <%
                    for (int i=0; i<elements.length; i++ ){
                        StackTraceElement element = elements[i];
                    %>
                    <%=element%>
                    <%}
}%>
    <!--************************************* END DIV PARA FILTROS *************************************************************** --->
    <%@ include file="../operacion/base.jsp" %>