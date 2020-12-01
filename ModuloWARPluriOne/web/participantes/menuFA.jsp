<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>

<SCRIPT LANGUAGE='JavaScript' type="">
<!--
var InternetExplorer = navigator.appName.indexOf("Microsoft") != -1;
// Handle all the the FSCommand messages in a Flash movie
function menuFondodeAhorroParticipante_DoFSCommand(command, args) {
	var menuFondodeAhorroParticipanteObj = InternetExplorer ? menuFondodeAhorroParticipante : document.menuFondodeAhorroParticipante;
	if (command == "ventanaHerramienta") {
		window.open(args ,'ventanaHerramienta','width=800,height=670,toolbar=no,location=no,directories=no,status=no,menubar=yes,scrollbars=yes,resizable=yes');
	}
	if (command == "cerrar") {
		window.close();
	}
}

// Hook for Internet Explorer
if (navigator.appName && navigator.appName.indexOf("Microsoft") != -1 && navigator.userAgent.indexOf("Windows") != -1 && navigator.userAgent.indexOf("Windows 3.1") == -1) {
	document.write('<SCRIPT LANGUAGE=VBScript\> \n');
	document.write('on error resume next \n');
	document.write('Sub menuFondodeAhorroParticipante_FSCommand(ByVal command, ByVal args)\n');
	document.write('  call menuFondodeAhorroParticipante_DoFSCommand(command, args)\n');
	document.write('end sub\n');
	document.write('</SCRIPT\> \n');


}
//-->
</SCRIPT>
<%
Hashtable parametrosB = null;
int botPres  = 0;
int botRetiro  = 0;
int botDescuento  = 0;
int botDescuentoCuota  = 0;
int reportePrestamos = 0;
Hashtable permisosPlanTemp =  (Hashtable)session.getAttribute("permisosPlan");
if(permisosPlanTemp.size()>1){
    
    int idParticipanteTemp = Integer.parseInt((String)permisosPlanTemp.get("1"));
    ObjParticipante objParticipanteT = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipanteTemp);
    session.setAttribute("ObjParticipante", objParticipanteT);
}

if((ObjParticipante)session.getAttribute("ObjParticipante")!=null){
parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
if(((String)parametrosB.get("10")).equals("Si") & ((String)parametrosB.get("190")).equals("Si")){//Se admiten préstamos y se permitieron para este perfil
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
    
    session.setAttribute("planSeleccionado", "1");

String requestTituloFondo=(String)parametrosB.get("99");
request.setAttribute("swf", "menuFondodeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&idUsuario=1"+"&tasa="+(String)parametrosB.get("8")+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&solicitante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getNombre()+"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametrosB.get("2")))+
"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&requestTituloFondo="+requestTituloFondo);
}
%>
<%@ include file="../participantes/menu.jsp"%>
<%@ include file="../participantesPrestamo/mensajePrestamos.jsp" %>
<%@ include file="../participantes/base.jsp"%>