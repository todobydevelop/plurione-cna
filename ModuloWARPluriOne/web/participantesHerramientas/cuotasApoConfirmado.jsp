<%@page import="sis.dat.DatInformacionParticipante"%>
<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page import="sis.ejb.EjbParametrosRemote"%>
<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    String plan = request.getParameter("plan");
    String mensajeError = "";
    Hashtable parametrosB = null;
    EjbParametrosRemote ejbParametros = new sis.ejb.AccesoEJB().inicializaEjbParametros();

    if(((ObjParticipante)session.getAttribute("ObjParticipante"))!=null){
        parametrosB = ejbParametros.obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());

        if(((String)parametrosB.get("40")).equals("8")){
        %>
        <jsp:forward page="../participantesPrestamo/calcPagosUniversal.jsp"></jsp:forward>
        <%}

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

        if(plan.equals("1"))request.setAttribute("swf", "menuFondodeAhorroParticipante.swf?requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&idUsuario=1");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());}
        
%>
<%@ include file="../participantes/menu.jsp" %>
<%if(objParticipante!=null){

    if(permisosPlan.get("1") != null)	   plan = "1";
    else if(permisosPlan.get("2") != null) plan = "2";
    if(permisosPlan.get("3") != null)      plan = "3"; 
    
    EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    ArrayList lista = new ArrayList();
    DatInformacionParticipante dIP = new DatInformacionParticipante();
    String solCuotaApo1 = (request.getParameter("solCuotaApo1")==null || request.getParameter("solCuotaApo1").equals(""))?"0.0":request.getParameter("solCuotaApo1");
    String solCuotaApo2 = (request.getParameter("solCuotaApo2")==null || request.getParameter("solCuotaApo2").equals(""))?"0.0":request.getParameter("solCuotaApo2");
    String solCuotaApo3 = (request.getParameter("solCuotaApo3")==null || request.getParameter("solCuotaApo3").equals(""))?"0.0":request.getParameter("solCuotaApo3");
    String solCuotaApo4 = (request.getParameter("solCuotaApo4")==null || request.getParameter("solCuotaApo4").equals(""))?"0.0":request.getParameter("solCuotaApo4");
    
        
    
    if(plan.equals("3") & ((String)parametrosB.get("248")).equals("Si") ){
        double limiteEmpresa = 0, limiteEmpleado = 0, limiteVoluntaria = 0, limiteExtraordinaria = 0;
        double montoEmpresa = 0, montoEmpleado = 0, montoVoluntaria = 0, montoExtraordinaria = 0;
            
        limiteEmpresa           = Double.parseDouble((String)parametrosB.get("249"));
        limiteEmpleado          = Double.parseDouble((String)parametrosB.get("250"));
        limiteVoluntaria        = Double.parseDouble((String)parametrosB.get("251"));
        limiteExtraordinaria    = Double.parseDouble((String)parametrosB.get("252"));
        
        try{
            montoEmpresa            = Double.parseDouble(request.getParameter("solCuotaApo1"));
        }catch(Exception e){
            mensajeError += "El monto :" + solCuotaApo1 + " debe ser numérico con decimales <br>";
        }
        
        try{
            montoEmpleado           = Double.parseDouble(request.getParameter("solCuotaApo2"));
        }catch(Exception e){
            mensajeError += "El monto :" + solCuotaApo2 + " debe ser numérico con decimales <br>";
        }
         
        try{
            montoVoluntaria         = Double.parseDouble(request.getParameter("solCuotaApo3"));
        }catch(Exception e){
           mensajeError += "El monto :" + solCuotaApo3 + " debe ser numérico con decimales <br>"; 
        }
        
        try{
            montoExtraordinaria     = Double.parseDouble(request.getParameter("solCuotaApo4"));
        }catch(Exception e){
            mensajeError += "El monto :" + solCuotaApo4 + " debe ser numérico con decimales <br>";
        }

        
        if(((String)parametrosB.get("59")).equals("3")){
            
            
            String etiquetaPatrimonial = "Patrimonial";
            String etiquetaOrdinaria = "Ordinaria";
            String etiquetaUniversitaria = "Universitaria";
            String etiquetaExtraordinaria = "Extraordinaria";
            Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objParticipante.getIdGrupo());
    
            if((parametrosEtiquetas.get("1001"))!=null){
                etiquetaPatrimonial = (String)parametrosEtiquetas.get("1001");
            }
            if((parametrosEtiquetas.get("1002"))!=null){
                etiquetaOrdinaria = (String)parametrosEtiquetas.get("1002");
            }
            if((parametrosEtiquetas.get("1003"))!=null){
                etiquetaUniversitaria = (String)parametrosEtiquetas.get("1003");
            }
            if((parametrosEtiquetas.get("1026"))!=null){
                etiquetaExtraordinaria = (String)parametrosEtiquetas.get("1026");
            }
            
            
            
            if(montoEmpresa<limiteEmpresa){
                mensajeError += "El monto :" + request.getParameter("solCuotaApo1") + " debe ser mayor o igual a " + limiteEmpresa + " ["+ etiquetaPatrimonial + "] <br>";
            }
            if(montoEmpleado<limiteEmpleado){
                mensajeError += "El monto :" + request.getParameter("solCuotaApo2") + " debe ser mayor o igual a " + limiteEmpleado + " ["+ etiquetaOrdinaria + "] <br>";
            }
            if(montoVoluntaria<limiteVoluntaria){
                mensajeError += "El monto :" + request.getParameter("solCuotaApo3") + " debe ser mayor o igual a " + limiteVoluntaria + " ["+ etiquetaUniversitaria + "] <br>";
            }
            if(montoExtraordinaria<limiteExtraordinaria){
                mensajeError += "El monto :" + request.getParameter("solCuotaApo4") + " debe ser mayor o igual a " + limiteExtraordinaria + " ["+ etiquetaExtraordinaria + "] <br>";
            }
        }else{
            if(montoEmpleado<limiteEmpleado){
                mensajeError = "El monto :" + request.getParameter("solCuotaApo2") + " debe ser mayor o igual a " + limiteEmpleado + "<br>";
            }
        }
    }
        
    if(!mensajeError.equals("")){
        %>
        <jsp:forward page="../participantesHerramientas/cuotasApo.jsp"><jsp:param name="mensajeError" value="<%=mensajeError%>"/></jsp:forward>
    <%    
    }
    
    
    dIP.setClaveParticipante(objParticipante.getClave());
    dIP.setDescuentoApo1(solCuotaApo1);
    dIP.setDescuentoApo2(solCuotaApo2);
    dIP.setDescuentoApo3(solCuotaApo3);
    dIP.setDescuentoApo4(solCuotaApo4);
    lista.add(dIP);
    
    int[] tipos = {52, 53, 54, 55}; // Tipos de solicitud de descuentos de aportaciones (tabla en bd)
    boolean resultado = epr.ingresaActualizaInfoParticipantes(lista, objParticipante.getIdGrupo(), plan, tipos);
    
%>

<body>
    <table width="60%" bgcolor="#0089CF" align="center">
        <tr><td class="Subseccion">&nbsp;&nbsp;<b>MODIFICACIÓN DE CUOTAS</b></td></tr>
        <tr>
            <td bgcolor="#FFFFFF">
                <br/>
                <center>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="4">&nbsp;</TD></TR>
                    <%if(resultado){%>
                    <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="4"><SPAN CLASS="listaMensaje"><B>La solicitud fue enviada correctamente.</B></SPAN></TD></TR>
                    <%} else {%>
                        <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="4"><SPAN CLASS="listaMensaje"><B>Error al procesar, favor de intentar de nuevo.</B></SPAN></TD></TR>
                    <%}%>
                    <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="4">&nbsp;</TD></TR>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="center" colspan="4">
                        <a href="cuotasApo.jsp?plan=<%=plan%>"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a>
                        </TD>
                    </TR>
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