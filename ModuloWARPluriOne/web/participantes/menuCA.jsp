<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<script src="../participantesReportes/participantesReportes.js"></script>
<meta http-equiv="Pragma" content="no-cache">
<meta http-equiv="expires" content="0">
<%

Hashtable permisosPlanTemp =  (Hashtable)session.getAttribute("permisosPlan");
if(permisosPlanTemp.size()>1){
    
    int idParticipanteTemp = Integer.parseInt((String)permisosPlanTemp.get("3"));
    ObjParticipante objParticipanteT = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(idParticipanteTemp);
    session.setAttribute("ObjParticipante", objParticipanteT);
    
    
}
session.setAttribute("planSeleccionado", "3");
String planS = request.getParameter("planS");

Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
//System.out.println("GruPOOO: " + ((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
int botMulti = 0;
int botPres  = 0;
int botRetiro  = 0;
int botDescuento  = 0;
int botDescuentoCuota  = 0;
int reportePrestamos = 0;

int bflex1 = 0;
int bflex2 = 0;
int bflex3 = 0;
int bflex4 = 0;

String requestTituloFondo=(String)parametrosB.get("99");
if(((String)parametrosB.get("59")).equals("3")){ //Si es la Caja de Ahorro Multiplan
botMulti = 1;
}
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


%>
<% request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&tasa="+(String)parametrosB.get("8")+"&solicitante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getNombre()+"&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametrosB.get("2")))+"&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&botRepPres="+reportePrestamos+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&requestTituloFondo="+requestTituloFondo+"&plan="+planS); %>
<%@ include file="../participantes/menu.jsp" %>
<%@ include file="../participantesPrestamo/mensajePrestamos.jsp" %>
<%@ include file="../participantes/base.jsp"%>
