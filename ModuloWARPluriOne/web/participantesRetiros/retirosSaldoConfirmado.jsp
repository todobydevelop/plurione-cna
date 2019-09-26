<%@page import="sis.ejb.EjbRetirosRemote"%>
<%@page import="sis.ejb.EjbParametrosRemote"%>
<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    String plan = request.getParameter("plan");
    Hashtable parametrosB = null;
    EjbParametrosRemote ejbParametros = new sis.ejb.AccesoEJB().inicializaEjbParametros();

    if(((ObjParticipante)session.getAttribute("ObjParticipante"))!=null){
        parametrosB = ejbParametros.obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());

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

        if(plan.equals("1"))request.setAttribute("swf", "menuFondodeAhorroParticipante.swf?requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&botPres="+botPres+"&botRepPres="+reportePrestamos+"&botRetiro="+botRetiro+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&idUsuario=1");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRepPres="+reportePrestamos+"&botRetiro="+botRetiro+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());}
%>
<%@ include file="../participantes/menu.jsp" %>
<%if(objParticipante!=null){

    if(permisosPlan.get("1") != null)	   plan = "1";
    else if(permisosPlan.get("2") != null) plan = "2";
    if(permisosPlan.get("3") != null)      plan = "3"; 
    
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");
        
    EjbRetirosRemote er = new sis.ejb.AccesoEJB().inicializaEjbRetiros();
    
    double solRetiroApo1 = request.getParameter("solRetiroApo1")==null?0.0:Double.parseDouble(request.getParameter("solRetiroApo1"));
    double solRetiroApo2 = request.getParameter("solRetiroApo2")==null?0.0:Double.parseDouble(request.getParameter("solRetiroApo2"));
    double solRetiroApo3 = request.getParameter("solRetiroApo3")==null?0.0:Double.parseDouble(request.getParameter("solRetiroApo3"));
    double solRetiroApo4 = request.getParameter("solRetiroApo4")==null?0.0:Double.parseDouble(request.getParameter("solRetiroApo4"));
    double solRetiro5 = request.getParameter("solRetiro5")==null?0.0:Double.parseDouble(request.getParameter("solRetiro5"));
    double solRetiro6 = request.getParameter("solRetiro6")==null?0.0:Double.parseDouble(request.getParameter("solRetiro6"));
    double solTotal = request.getParameter("solTotal")==null?0.0:Double.parseDouble(request.getParameter("solTotal"));
    
    boolean resultado = false;
    if(solRetiroApo1 > 0) {
        resultado = er.insertaSolicitud(objParticipante.getIdCuenta(), 1, 1, solRetiroApo1);
    }
    if(solRetiroApo2 > 0) {
        resultado = er.insertaSolicitud(objParticipante.getIdCuenta(), 1, 2, solRetiroApo2);
    }
    if(solRetiroApo3 > 0) {
        resultado = er.insertaSolicitud(objParticipante.getIdCuenta(), 1, 3, solRetiroApo3);
    }
    if(solRetiroApo4 > 0) {
        resultado = er.insertaSolicitud(objParticipante.getIdCuenta(), 1, 4, solRetiroApo4);
    }
    if(solRetiro5 > 0) {
        resultado = er.insertaSolicitud(objParticipante.getIdCuenta(), 1, 5, solRetiro5);
    }
    if(solRetiro6 > 0) {
        resultado = er.insertaSolicitud(objParticipante.getIdCuenta(), 1, 6, solRetiro6);
    }
    if(solTotal > 0) {
        resultado = er.insertaSolicitud(objParticipante.getIdCuenta(), 1, 7, solTotal);
    }
%>

<body>
    <table width="60%" bgcolor="#0089CF" align="center">
        <tr><td class="Subseccion">&nbsp;&nbsp;<b>SOLICITUD DE RETIROS</b></td></tr>
        <tr>
            <td bgcolor="#FFFFFF">
                <br/>
                <center>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="4">&nbsp;</TD></TR>
                    <%if(resultado){%>
                    
                   <TR><h3 style="color:red;" align="center">Las solicitudes fueron enviadas correctamente.</h3></TR>
                    <%} else {%>
                        <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="4"><SPAN CLASS="listaMensaje"><B>Ninguna solicitud fue procesada, favor de contactar al administrador para revisar el problema.</B></SPAN></TD></TR>
                    <%}%>
                    <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="4">&nbsp;</TD></TR>
                    <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="4">&nbsp;</TD></TR>
                </TABLE>
                </center>
            </td>
        </tr>
    </table>
                    
</body>
<%}else{%>
<jsp:forward page="../participantes/index.jsp" />
<%}%>
<%@ include file="../participantes/base.jsp" %>