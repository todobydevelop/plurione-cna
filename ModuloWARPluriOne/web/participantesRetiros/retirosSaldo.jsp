<%@page import="sis.ejb.EjbRetirosRemote"%>
<%@page import="sis.ejb.EjbMovimientosRemote"%>
<%@page import="sis.ejb.EjbParticipantesRemote"%>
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
        
        if(plan.equals("1"))request.setAttribute("swf", "menuFondodeAhorroParticipante.swf?requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo()+"&idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&idUsuario=1");
	else if(plan.equals("3")||plan.equals("4"))request.setAttribute("swf", "menuCajadeAhorroParticipante.swf?idParticipante="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdParticipante()+"&bflex1="+bflex1+"&bflex2="+bflex2+"&bflex3="+bflex3+"&bflex4="+bflex4+"&idUsuario=1&botMulti="+botMulti+"&botPres="+botPres+"&botRetiro="+botRetiro+"&botRepPres="+reportePrestamos+"&plan="+plan+"&botDescuento="+botDescuento+"&botDescuentoCuota="+botDescuentoCuota+"&requestTituloFondo="+requestTituloFondo+"&idGrupo="+((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());}
%>
<%@ include file="../participantes/menu.jsp" %>
<script type="text/javascript">
function float_data(txt){
    if(event.keyCode > 47 && event.keyCode < 58 || event.keyCode == 46){
        var txtbx=document.getElementById(txt);
        var amount = document.getElementById(txt).value;
        var present=0;
        var count=0;
        do{
            present=amount.indexOf(".",present);
            if(present!=-1){
                count++;
                present++;
            }
        }while(present!=-1);
        if(present==-1 && amount.length==0 && event.keyCode == 46){
                event.keyCode=0;//alert("Wrong position of decimal point not  allowed !!");
                return false;
        }
        if(count>=1 && event.keyCode == 46){
                event.keyCode=0;//alert("Only one decimal point is allowed !!");
                return false;
        }
        if(count==1){
            var lastdigits=amount.substring(amount.indexOf(".")+1,amount.length);
            if(lastdigits.length>=2){//alert("Two decimal places only allowed");
                event.keyCode=0;
                return false;
            }
        }
        return true;
    }else{
        event.keyCode=0;//alert("Only Numbers with dot allowed !!");
        return false;
    }
}

function compara1(Tecla) {
    Tecla = (Tecla) ? Tecla: window.event;
    input = (Tecla.target) ? Tecla.target :
    Tecla.srcElement;
    if (Tecla.type == "keyup") {
        if (input.value) {
            if(parseFloat(input.value) > parseFloat(document.forma.apo1.value)) { //Si el monto que escribe el participante (solicitud) es mayor a lo que tiene
                document.getElementById('mensajeTope1').style.display="";
                document.getElementById('mensajeTope1').innerHTML = "<div id='mensajeTope1' class='listaMensajeAlerta'>NO PUEDE PEDIR MÁS DEL SALDO</div>";
                document.getElementById('boton').disabled=true;
            } else {
                document.getElementById('mensajeTope1').style.display="none";
                document.getElementById('boton').disabled=false;
            }
        }
    }
}
function compara2(Tecla) {
    Tecla = (Tecla) ? Tecla: window.event;
    input = (Tecla.target) ? Tecla.target :
    Tecla.srcElement;
    if (Tecla.type == "keyup") {
        if (input.value) {
            if(parseFloat(input.value) > parseFloat(document.forma.apo2.value)) { //Si el monto que escribe el participante (solicitud) es mayor a lo que tiene
                document.getElementById('mensajeTope2').style.display="";
                document.getElementById('mensajeTope2').innerHTML = "<div id='mensajeTope2' class='listaMensajeAlerta'>NO PUEDE PEDIR MÁS DEL SALDO</div>";
                document.getElementById('boton').disabled=true;
            } else {
                document.getElementById('mensajeTope2').style.display="none";
                document.getElementById('boton').disabled=false;
            }
        }
    }
}
function compara3(Tecla) {
    Tecla = (Tecla) ? Tecla: window.event;
    input = (Tecla.target) ? Tecla.target :
    Tecla.srcElement;
    if (Tecla.type == "keyup") {
        if (input.value) {
            if(parseFloat(input.value) > parseFloat(document.forma.apo3.value)) { //Si el monto que escribe el participante (solicitud) es mayor a lo que tiene
                document.getElementById('mensajeTope3').style.display="";
                document.getElementById('mensajeTope3').innerHTML = "<div id='mensajeTope3' class='listaMensajeAlerta'>NO PUEDE PEDIR MÁS DEL SALDO</div>";
                document.getElementById('boton').disabled=true;
            } else {
                document.getElementById('mensajeTope3').style.display="none";
                document.getElementById('boton').disabled=false;
            }
        }
    }
}
function compara4(Tecla) {
    Tecla = (Tecla) ? Tecla: window.event;
    input = (Tecla.target) ? Tecla.target :
    Tecla.srcElement;
    if (Tecla.type == "keyup") {
        if (input.value) {
            if(parseFloat(input.value) > parseFloat(document.forma.apo4.value)) { //Si el monto que escribe el participante (solicitud) es mayor a lo que tiene
                document.getElementById('mensajeTope4').style.display="";
                document.getElementById('mensajeTope4').innerHTML = "<div id='mensajeTope4' class='listaMensajeAlerta'>NO PUEDE PEDIR MÁS DEL SALDO</div>";
                document.getElementById('boton').disabled=true;
            } else {
                document.getElementById('mensajeTope4').style.display="none";
                document.getElementById('boton').disabled=false;
            }
        }
    }
}
function compara5(Tecla) {
    Tecla = (Tecla) ? Tecla: window.event;
    input = (Tecla.target) ? Tecla.target :
    Tecla.srcElement;
    if (Tecla.type == "keyup") {
        if (input.value) {
            if(parseFloat(input.value) > parseFloat(document.forma.intRecibidoPorPrestamo.value)) { //Si el monto que escribe el participante (solicitud) es mayor a lo que tiene
                document.getElementById('mensajeTope5').style.display="";
                document.getElementById('mensajeTope5').innerHTML = "<div id='mensajeTope5' class='listaMensajeAlerta'>NO PUEDE PEDIR MÁS DEL SALDO</div>";
                document.getElementById('boton').disabled=true;
            } else {
                document.getElementById('mensajeTope5').style.display="none";
                document.getElementById('boton').disabled=false;
            }
        }
    }
}
function compara6(Tecla) {
    Tecla = (Tecla) ? Tecla: window.event;
    input = (Tecla.target) ? Tecla.target :
    Tecla.srcElement;
    if (Tecla.type == "keyup") {
        if (input.value) {
            if(parseFloat(input.value) > parseFloat(document.forma.pagoExcedido.value)) { //Si el monto que escribe el participante (solicitud) es mayor a lo que tiene
                document.getElementById('mensajeTope6').style.display="";
                document.getElementById('mensajeTope6').innerHTML = "<div id='mensajeTope6' class='listaMensajeAlerta'>NO PUEDE PEDIR MÁS DEL SALDO</div>";
                document.getElementById('boton').disabled=true;
            } else {
                document.getElementById('mensajeTope6').style.display="none";
                document.getElementById('boton').disabled=false;
            }
        }
    }
}
function comparaTotal(Tecla) {
    Tecla = (Tecla) ? Tecla: window.event;
    input = (Tecla.target) ? Tecla.target :
    Tecla.srcElement;
    if (Tecla.type == "keyup") {
        if (input.value) {
            if(parseFloat(input.value) > parseFloat(document.forma.saldoDisponibleParaRetirar.value)) { //Si el monto que escribe el participante (solicitud) es mayor a lo que tiene
                document.getElementById('mensajeTopeTotal').style.display="";
                document.getElementById('mensajeTopeTotal').innerHTML = "<div id='mensajeTopeTotal' class='listaMensajeAlerta'>NO PUEDE PEDIR MÁS DEL SALDO TOTAL</div>";
                document.getElementById('boton').disabled=true;
            } else {
                document.getElementById('mensajeTopeTotal').style.display="none";
                document.getElementById('boton').disabled=false;
            }
        }
    }
}
</script>
<%if(objParticipante!=null){

    if(((String)parametrosB.get("217")).equals("Si")) { // Se permiten solicitudes de retiros de participantes
        if(permisosPlan.get("1") != null)	   plan = "1";
        else if(permisosPlan.get("2") != null) plan = "2";
        if(permisosPlan.get("3") != null)      plan = "3"; 

        NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
        DecimalFormat df = (DecimalFormat) nf;
        df.applyPattern("$###,###,###,##0.00");

        EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        EjbMovimientosRemote em = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();
        EjbRetirosRemote er = new sis.ejb.AccesoEJB().inicializaEjbRetiros();

        Date hoy = new Date();

        String aportacion1 = "de la Empresa";
        String aportacion2 = "del Empleado";
        String aportacion3 = "Voluntaria";
        String aportacion4 = "Extraordinaria";

        if(((String)parametrosB.get("59")).equals("3")){
            Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objParticipante.getIdGrupo());

            if((parametrosEtiquetas.get("1001"))!=null){
                aportacion1 = (String)parametrosEtiquetas.get("1001");
            } else {
                aportacion1 = "Patrimonial";
            }
            if((parametrosEtiquetas.get("1002"))!=null){
                aportacion2 = (String)parametrosEtiquetas.get("1002");
            } else {
                aportacion2 = "Ordinaria";
            }
            if((parametrosEtiquetas.get("1003"))!=null){
                aportacion3 = (String)parametrosEtiquetas.get("1003");
            } else {
                aportacion3 = "Universitaria";
            }
            if((parametrosEtiquetas.get("1026"))!=null){
                aportacion4 = (String)parametrosEtiquetas.get("1026");
            }
        }
        
        String movimientosSeleccionados = (String)parametrosB.get("11");

        ObjSaldosMovimientosFA osmfa = em.obtenSaldosParticipanteFA(objParticipante.getIdParticipante(), objParticipante.getIdGrupo());
        double apo1 = osmfa.apoEmpresa - osmfa.retiroEmpresa;
        double apo2 = osmfa.apoEmpleado - osmfa.retiroParticipante;
        double apo3 = osmfa.apoVoluntaria - osmfa.retiroParticipanteVol;
        double apo4 = osmfa.aportacionExtraordinaria - osmfa.retiroExtraordinarias;
        double intRecibidoPorPrestamo = osmfa.intRecibidosPorPrestamo - osmfa.retiroIntRecXPres; //Éste será igual con o sin intereses
        double pagoExcedido = osmfa.pagoExcedido - osmfa.retiroPagoExcedido;
        if(((String)parametrosB.get("218")).equals("Si")) { // El saldo disponible será con intereses
            apo1 += osmfa.intApoEmpresa - osmfa.retiroIntEmpresa;
            apo2 += osmfa.intApoEmpleado - osmfa.retiroIntEmpleado;
            apo3 += osmfa.intApoVoluntaria - osmfa.retiroIntEmpleadoVol;
            apo4 += osmfa.intAportacionExtraordinaria - osmfa.retiroIntExtraordinaria;
            pagoExcedido += osmfa.intPagoExcedido - osmfa.retiroIntPagoExcedido;
        }
        
        //Últimas solicitudes pedidas
        /*double solicitud1 = er.getSolicitudRetiro(objParticipante.getIdCuenta(), 1, 1); //Solicitud aportación 1
        double solicitud2 = er.getSolicitudRetiro(objParticipante.getIdCuenta(), 1, 2); //Solicitud aportación 2
        double solicitud3 = er.getSolicitudRetiro(objParticipante.getIdCuenta(), 1, 3); //Solicitud aportación 3
        double solicitud4 = er.getSolicitudRetiro(objParticipante.getIdCuenta(), 1, 4); //Solicitud aportación 4
        double solicitud5 = 0.0;
        if(((String)parametrosB.get("219")).equals("Si")) { // Mostrar
            solicitud5 = er.getSolicitudRetiro(objParticipante.getIdCuenta(), 1, 5); //Solicitud Interés recibido por préstamo
        }
        double solicitud6 = 0.0;
        if(((String)parametrosB.get("220")).equals("Si")) { // Mostrar
            solicitud6 = er.getSolicitudRetiro(objParticipante.getIdCuenta(), 1, 6); //Solicitud Pago excedido
        }*/

        //Rangos de fechas permitidas
        long fechaInicioS1 = Long.parseLong((String)parametrosB.get("221"));
        long fechaFinS1 = Long.parseLong((String)parametrosB.get("222"));
        long fechaInicioS2 = Long.parseLong((String)parametrosB.get("223"));
        long fechaFinS2 = Long.parseLong((String)parametrosB.get("224"));
        long fechaInicioS3 = Long.parseLong((String)parametrosB.get("225"));
        long fechaFinS3 = Long.parseLong((String)parametrosB.get("226"));
        long fechaInicioS4 = Long.parseLong((String)parametrosB.get("227"));
        long fechaFinS4 = Long.parseLong((String)parametrosB.get("228"));
        long fechaInicioS5 = Long.parseLong((String)parametrosB.get("229"));
        long fechaFinS5 = Long.parseLong((String)parametrosB.get("230"));
        long fechaInicioS6 = Long.parseLong((String)parametrosB.get("231"));
        long fechaFinS6 = Long.parseLong((String)parametrosB.get("232"));

        //Número de solicitudes ya aplicadas y/o pendientes
        int numSol1 = er.getNumSolicitudes(objParticipante.getIdCuenta(), 1); //Solicitud aportación 1
        int numSol2 = er.getNumSolicitudes(objParticipante.getIdCuenta(), 2); //Solicitud aportación 2
        int numSol3 = er.getNumSolicitudes(objParticipante.getIdCuenta(), 3); //Solicitud aportación 3
        int numSol4 = er.getNumSolicitudes(objParticipante.getIdCuenta(), 4); //Solicitud aportación 4
        int numSol5 = er.getNumSolicitudes(objParticipante.getIdCuenta(), 5); //Solicitud Interés recibido por préstamo
        int numSol6 = er.getNumSolicitudes(objParticipante.getIdCuenta(), 6); //Solicitud Pago excedido

        int reglaNumSol1 = Integer.parseInt((String)parametrosB.get("233"));
        int reglaNumSol2 = Integer.parseInt((String)parametrosB.get("234"));
        int reglaNumSol3 = Integer.parseInt((String)parametrosB.get("235"));
        int reglaNumSol4 = Integer.parseInt((String)parametrosB.get("236"));
        int reglaNumSol5 = Integer.parseInt((String)parametrosB.get("237"));
        int reglaNumSol6 = Integer.parseInt((String)parametrosB.get("238"));
        
        String parNumMaximoRetiros = (String)parametrosB.get("31");
        int numMaximoRetiros = 0;
        if(parNumMaximoRetiros.equals("Sin Limite")){
		numMaximoRetiros=1000;
	}else{
            try{
                numMaximoRetiros=Integer.parseInt(parNumMaximoRetiros);
            }catch(NumberFormatException nfe){
                nfe.printStackTrace();
            }
        }
        
        int totalRetiros = numSol1+numSol2+numSol3+numSol4+numSol5+numSol6;
        
        boolean usarComision = ((String)(parametrosB.get("199"))).equals("No");
%>

<body>
    <form action="retirosSaldoConfirmado.jsp" method="post" name="forma" autocomplete="off">
    <table width="60%" bgcolor="#0089CF" align="center">
        <tr><td class="Subseccion">&nbsp;&nbsp;<b>SOLICITUD DE RETIROS</b></td></tr>
        <tr>
            <td bgcolor="#FFFFFF">
                <br/>
                <center>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR>
                        <TD BGCOLOR="#C9E0ED" align="center">
                            <SPAN CLASS="lista"><B>APORTACIONES</B></SPAN>
                        </TD>
                        <TD BGCOLOR="#C9E0ED" align="center">
                            <SPAN CLASS="lista"><B>SALDO DISPONIBLE</B></SPAN>
                        </TD>
                        <TD BGCOLOR="#C9E0ED" align="center">
                            <SPAN CLASS="lista"><B>CAPTURA MONTO DE RETIRO<br />Sin símbolo de $ o comas</B></SPAN>
                        </TD>
                    </TR>
                    <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="3">&nbsp;</TD></TR>
                    <%if(movimientosSeleccionados.charAt(0) == '1'){%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left">
                            <SPAN CLASS="lista"><B>Aportación <%=aportacion1%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="right">
                            <SPAN CLASS="lista"><B><%=df.format(apo1)%></B></SPAN>
                            <input type="hidden" name="apo1" value="<%=apo1%>"/>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="center">
                            <%if(fechaInicioS1 <= hoy.getTime() && hoy.getTime() <= fechaFinS1 && numSol1 < reglaNumSol1) {%>
                            <input type="text" size="10" name="solRetiroApo1" id="solRetiroApo1" value="0.0" onkeyup="compara1(event)" onkeypress="return float_data(this.id);" /><br/>
                            <div id="mensajeTope1" style="display: none;"></div>
                            <%} else {%>
                                <SPAN CLASS="lista"><B><%=df.format(0.0)%></B></SPAN>
                                <%if(numSol1 >= reglaNumSol1) {%>
                                    <br/><SPAN CLASS="listaMensajeAlerta"><B>Has alcanzado el número máximo de solicitudes aportación <%=aportacion1%></B></SPAN>
                                <%}%>
                            <%}%>
                        </TD>
                    </TR>
                    <%}else{%>
                    <input type="hidden" name="solRetiroApo1" value="0"/>
                    <%}%>

                    <%if(movimientosSeleccionados.charAt(2) == '1'){%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left">
                            <SPAN CLASS="lista"><B>Aportación <%=aportacion2%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="right">
                            <SPAN CLASS="lista"><B><%=df.format(apo2)%></B></SPAN>
                            <input type="hidden" name="apo2" value="<%=apo2%>"/>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="center">
                            <%if(fechaInicioS2 <= hoy.getTime() && hoy.getTime() <= fechaFinS2 && numSol2 < reglaNumSol2) {%>
                            <input type="text" size="10" name="solRetiroApo2" id="solRetiroApo2" value="0.0" onkeyup="compara2(event)" onkeypress="return float_data(this.id);" /><br/>
                            <div id="mensajeTope2" style="display: none;"></div>
                            <%} else {%>
                                <SPAN CLASS="lista"><B><%=df.format(0.0)%></B></SPAN>
                                <%if(numSol2 >= reglaNumSol2) {%>
                                    <br/><SPAN CLASS="listaMensajeAlerta"><B>Has alcanzado el número máximo de solicitudes de aportación <%=aportacion2%></B></SPAN>
                                <%}%>
                            <%}%>
                        </TD>
                    </TR>
                    <%}else{%>
                    <input type="hidden" name="solRetiroApo2" value="0"/>
                    <%}%>
                    
                    <%if(movimientosSeleccionados.charAt(4) == '1'){%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left">
                            <SPAN CLASS="lista"><B>Aportación <%=aportacion3%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="right">
                            <SPAN CLASS="lista"><B><%=df.format(apo3)%></B></SPAN>
                            <input type="hidden" name="apo3" value="<%=apo3%>"/>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="center">
                            <%if(fechaInicioS3 <= hoy.getTime() && hoy.getTime() <= fechaFinS3 && numSol3 < reglaNumSol3) {%>
                            <input type="text" size="10" name="solRetiroApo3" id="solRetiroApo3" value="0.0" onkeyup="compara3(event)" onkeypress="return float_data(this.id);" /><br/>
                            <div id="mensajeTope3" style="display: none;"></div>
                            <%} else {%>
                                <SPAN CLASS="lista"><B><%=df.format(0.0)%></B></SPAN>
                                <%if(numSol3 >= reglaNumSol3) {%>
                                    <br/><SPAN CLASS="listaMensajeAlerta"><B>Has alcanzado el número máximo de solicitudes aportación <%=aportacion3%></B></SPAN>
                                <%}%>
                            <%}%>
                        </TD>
                    </TR>
                    <%}else{%>
                    <input type="hidden" name="solRetiroApo3" value="0"/>
                    <%}%>
                    
                    <%if(movimientosSeleccionados.charAt(23) == '1'){%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left">
                            <SPAN CLASS="lista"><B>Aportación <%=aportacion4%></B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="right">
                            <SPAN CLASS="lista"><B><%=df.format(apo4)%></B></SPAN>
                            <input type="hidden" name="apo4" value="<%=apo4%>"/>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="center">
                            <%if(fechaInicioS4 <= hoy.getTime() && hoy.getTime() <= fechaFinS4 && numSol4 < reglaNumSol4) {%>
                            <input type="text" size="10" name="solRetiroApo4" id="solRetiroApo4" value="0.0" onkeyup="compara4(event)" onkeypress="return float_data(this.id);" /><br/>
                            <div id="mensajeTope4" style="display: none;"></div>
                            <%} else {%>
                                <SPAN CLASS="lista"><B><%=df.format(0.0)%></B></SPAN>
                                <%if(numSol4 >= reglaNumSol4) {%>
                                    <br/><SPAN CLASS="listaMensajeAlerta"><B>Has alcanzado el número máximo de solicitudes aportación <%=aportacion4%></B></SPAN>
                                <%}%>
                            <%}%>
                        </TD>
                    </TR>
                    <%}else{%>
                    <input type="hidden" name="solRetiroApo4" value="0"/>
                    <%}%>
                    
                    
                    <%if(((String)parametrosB.get("219")).equals("Si")) { // Mostrar en retiros de participante - Interés recibido por préstamo%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left">
                            <SPAN CLASS="lista"><B>Interés recibido por préstamo</B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="right">
                            <SPAN CLASS="lista"><B><%=df.format(intRecibidoPorPrestamo)%></B></SPAN>
                            <input type="hidden" name="intRecibidoPorPrestamo" value="<%=intRecibidoPorPrestamo%>"/>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="center">
                            <%if(fechaInicioS5 <= hoy.getTime() && hoy.getTime() <= fechaFinS5  && numSol5 < reglaNumSol5) {%>
                            <input type="text" size="10" name="solRetiro5" id="solRetiro5" value="0.0" onkeyup="compara5(event)" onkeypress="return float_data(this.id);" /><br/>
                            <div id="mensajeTope5" style="display: none;"></div>
                            <%} else {%>
                                <SPAN CLASS="lista"><B><%=df.format(0.0)%></B></SPAN>
                                <%if(numSol5 >= reglaNumSol5) {%>
                                    <br/><SPAN CLASS="listaMensajeAlerta"><B>Has alcanzado el número máximo de solicitudes de interés recibido por préstamo</B></SPAN>
                                <%}%>
                            <%}%>
                        </TD>
                    </TR>
                    <%}%>
                    <%if(((String)parametrosB.get("220")).equals("Si")) { // Mostrar en retiros de participante - Pago excedido%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left">
                            <SPAN CLASS="lista"><B>Pago Excedido</B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="right">
                            <SPAN CLASS="lista"><B><%=df.format(pagoExcedido)%></B></SPAN>
                            <input type="hidden" name="pagoExcedido" value="<%=pagoExcedido%>"/>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="center">
                            <%if(fechaInicioS6 <= hoy.getTime() && hoy.getTime() <= fechaFinS6 && numSol6 < reglaNumSol6) {%>
                            <input type="text" size="10" name="solRetiro6" id="solRetiro6" value="0.0" onkeyup="compara6(event)" onkeypress="return float_data(this.id);" /><br/>
                            <div id="mensajeTope6" style="display: none;"></div>
                            <%} else {%>
                                <SPAN CLASS="lista"><B><%=df.format(0.0)%></B></SPAN>
                                <%if(numSol6 >= reglaNumSol6) {%>
                                    <br/><SPAN CLASS="listaMensajeAlerta"><B>Has alcanzado el número máximo de solicitudes a pago Excedido.</B></SPAN>
                                <%}%>
                            <%}%>
                        </TD>
                    </TR>
                    <%}%>
                    <%if(movimientosSeleccionados.charAt(58) == '1') { //Mostrar Saldo disponible para retirar%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="left">
                            <SPAN CLASS="lista"><B>Saldo disponible para retirar</B></SPAN>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="right">
                            <SPAN CLASS="lista"><B><%=df.format(osmfa.getSaldoDisponibleARetirar(usarComision))%></B></SPAN>
                            <input type="hidden" name="saldoDisponibleParaRetirar" value="<%=osmfa.getSaldoDisponibleARetirar(usarComision)%>"/>
                            <input type="hidden" name="numMaximoRetiros" value="<%=numMaximoRetiros%>"/>
                            <input type="hidden" name="totalRetiros" value="<%=totalRetiros%>"/>
                        </TD>
                        <TD BGCOLOR="#FFFFFF" align="center">
                            <%if(numMaximoRetiros>totalRetiros) {%>
                            <input type="text" size="10" name="solTotal" id="solTotal" value="0.0" onkeyup="comparaTotal(event)" onkeypress="return float_data(this.id);" /><br/>
                            <div id="mensajeTopeTotal" style="display: none;"></div>
                            <%} else {%>
                                <SPAN CLASS="lista"><B><%=df.format(0.0)%></B></SPAN>
                                <br/><SPAN CLASS="listaMensajeAlerta"><B>Has alcanzado el número máximo de solicitudes</B></SPAN>
                            <%}%>
                        </TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD BGCOLOR="#FFFFFF" align="center" colspan="4">
                            <input type="hidden" name="plan" value="<%=plan%>"/>
                            <input type="image" id="boton" name="boton" src="../imagenes/botonEnviar.gif" value="Solicitar Retiros" />
                        </TD>
                    </TR>
                </TABLE>
                </center>
            </td>
        </tr>
    </table>
    </form>
</body>
<%} else {%>
<body>
    <table width="60%" bgcolor="#0089CF" align="center">
        <tr><td class="Subseccion">&nbsp;&nbsp;<b>SOLICITUD DE RETIROS</b></td></tr>
        <tr>
            <td bgcolor="#FFFFFF">
                <br/><br/>
                <center>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR>
                        <TD BGCOLOR="#C9E0ED" align="center">
                            <SPAN CLASS="listaMensaje"><B>NO ESTÁ PERMITIDA LA SOLICITUD DE RETIROS</B></SPAN>
                        </TD>
                    </TR>
                </TABLE>
                </center>
                <br/><br/>
            </td>
        </tr>
    </table>
</body>
<%}%>
<%} else {%>
<jsp:forward page="../participantes/index.jsp" />
<%}%>
<%@ include file="../participantes/base.jsp" %>