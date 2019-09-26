<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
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
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "menuReportesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "menuReportesPP.swf");}
  
  //String FechaUltimoMovimiento= HerramientasFecha.convierteLongACadenaCorta(new Date().getTime());
String fechaIni = sis.neg.HerramientasFecha.convierteLongACadenaCorta((sis.neg.HerramientasFecha.obtenPrimerDiaMes(new java.util.Date())).getTime());
String fechaFin = sis.neg.HerramientasFecha.convierteLongACadenaCorta((sis.neg.HerramientasFecha.obtenUltimoDiaMes(new java.util.Date())).getTime());
%>
<%@ include file="../operacion/menu.jsp"%>
<script type="text/javascript">

    function generaReporte(idGrupo,tipo){
        
    var fechaSeleccionada=document.getElementById('fechaSeleccionadaReportes');
    var fechaSeleccionada2=document.getElementById('fechaSeleccionadaReportesFinal');
        if(tipo=='HTML'){
            javascript:window.open('../operacionReportes/reporteDepositosExtr.jsp?fechaIni='+fechaSeleccionada.value+'&fechaFin='+fechaSeleccionada2.value+'&idGrupo='+idGrupo+"&tipo="+tipo,"_blank","toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10");
        }else{
            parent.location='/sistemaFondos/operacionReportes/reporteDepositosExtr.jsp?fechaIni='+fechaSeleccionada.value+'&fechaFin='+fechaSeleccionada2.value+'&idGrupo='+idGrupo+"&tipo="+tipo;
        }
    }

</script>
<script src="../popcalendar.js"></script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF" aling="left">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEPOSITOS REFERENCIADOS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <table border="0" cellpadding="0" cellspacing="0" width="60%">
                <p class="lista"  style="text-align:center"> Fecha inicio
                    <INPUT size="10" value="<%=fechaIni%>" name="fechaSeleccionadaReportes" readonly="readonly" id="fechaSeleccionadaReportes">
                    <SCRIPT> <!--
                        if (!document.layers) {
                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaSeleccionadaReportes,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
			}//-->
                    </SCRIPT>
                    Fecha Fin
                    <INPUT size="10" value="<%=fechaFin%>" name="fechaSeleccionadaReportesFinal" readonly="readonly" id="fechaSeleccionadaReportesFinal">
                    <SCRIPT> <!--
                        if (!document.layers) {
                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaSeleccionadaReportesFinal,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
			}//-->
                    </SCRIPT>
                </p>
                <tr><td><A HREF="#" onClick="generaReporte('<%=objGrupo.getIdGrupo()%>','HTML')">Visualizar Reporte</A><br></td></tr>
                <tr><td><A HREF="#" onClick="generaReporte('<%=objGrupo.getIdGrupo()%>','XLS')">Descargar Reporte</A></td></tr>
            </table>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>