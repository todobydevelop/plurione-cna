<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page import="sis.ejb.EjbParametrosRemote"%>
<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
    String fechaDeposito    = request.getParameter("fechaDeposito");
    String minutos          = request.getParameter("minutos");
    String segundos         = request.getParameter("segundos");
    String horario          = request.getParameter("horario");
    String cuenta           = request.getParameter("cuenta");
    String monto            = request.getParameter("monto");
    String forma            = request.getParameter("forma");
    String procedencia      = request.getParameter("procedencia");
    String otraProcedencia  = request.getParameter("otraProcedenciaD");
    String lada             = request.getParameter("lada");
    String numero           = request.getParameter("numero");
    String extension        = request.getParameter("extension");
    String email            = request.getParameter("email");
    String nota             = request.getParameter("nota");
    
    String horaDeposito     = minutos + ":" + segundos;
    
    ObjDeposito objDeposito = new ObjDeposito();
    objDeposito.setFecha( sis.neg.HerramientasFecha.convierteCadenaCortaALong(fechaDeposito));
    objDeposito.setHoraDeposito(horaDeposito);
    objDeposito.setHorario(horario);
    objDeposito.setTipoAportacion(Integer.parseInt(cuenta));
    objDeposito.setMonto(Double.parseDouble(monto));
    objDeposito.setForma(Integer.parseInt(forma));
    objDeposito.setProcedencia(Integer.parseInt(procedencia));
    objDeposito.setOtraProcedencia(otraProcedencia);
    objDeposito.setTelefonoLada(lada);
    objDeposito.setTelefonoNumero(numero);
    objDeposito.setTelefonoExtension(extension);
    objDeposito.setEmail(email);
    objDeposito.setNota(nota);
    
    
    
    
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
        objDeposito.setIdCuenta(new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante(),plan));

        if(plan.equals("1"))request.setAttribute("swf", "menuFondodeAhorroParticipante.swf?requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&idUsuario=1");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());}

    
    
    boolean inserta = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().insertaDeposito(objDeposito);
    
    if(true){
%>
<%@ include file="../participantes/menu.jsp" %>
<br/><br/><br/>
<body>
    <form name="reporteDeposito">
    <table width="60%" bgcolor="#0089CF" align="center">
        <tr><td class="Subseccion">&nbsp;&nbsp;<b>REPORTE DEPOSITO</b></td></tr>
        <tr>
            <td bgcolor="#FFFFFF">
                <br/>
                <center>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR>
                        <TD>El depósito se notificó correctamente.</TD>
                    </TR>
                    <TR><TD>&nbsp;</TD></TR>
                </TABLE>
                </center>
            </td>
        </tr>
    </table>
    </form>
</body>
<%@ include file="../participantes/base.jsp" %>
<%}%>