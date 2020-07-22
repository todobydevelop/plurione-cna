<%@page import="sis.obj.ObjGrupo"%>
<%@page import="java.util.Hashtable"%>
<%@page import="sis.obj.ObjUsuario"%>
<%@page contentType="text/html" session="true" %>
<%
    ObjUsuario objUsuarioEnSesion = (ObjUsuario) session.getAttribute("ObjUsuario");

    sis.dat.DatMenuOperaciones datMenuOperaciones = (sis.dat.DatMenuOperaciones) session.getAttribute("DatMenuOperaciones");
    
    ObjGrupo grupoObj = (ObjGrupo) session.getAttribute("ObjGrupo");
    Hashtable permisos = (Hashtable) session.getAttribute("permisos");
    Hashtable permisosPlan = (Hashtable) session.getAttribute("permisosPlan");
    String plan = (String) session.getAttribute("plan");
    String nombreUsuario = objUsuarioEnSesion.getNombre();
    String nombreEmpresa = "";
    String fechaInicio = "";
    String fechaFin = "";
    String diasParaFinDeFondo = "";
    String prestamosInternet = "";
    String saldoTotal = "";
    String numeroParticipantes = "";
    String planMenu = "";
    String esMultiplan = "";
    String numeroExtraordinarios = "";
    String fechaUltimoMov = "";
    boolean mostrarEncabezado = datMenuOperaciones != null && datMenuOperaciones.getNombreEmpresa()!=null && datMenuOperaciones.getNombreEmpresa().length()>0;
    if (mostrarEncabezado) {

        nombreUsuario = datMenuOperaciones.getNombreUsuario();
        nombreEmpresa = datMenuOperaciones.getNombreEmpresa();
        fechaInicio = datMenuOperaciones.getFechaInicio();
        fechaFin = datMenuOperaciones.getFechaFin();
        diasParaFinDeFondo = datMenuOperaciones.getDiasParaFinFondo();
        prestamosInternet = datMenuOperaciones.getPrestamosInternet();
        saldoTotal = sis.neg.HerramientasFormato.aMoneda("" + datMenuOperaciones.getSaldoTotal());
        numeroParticipantes = datMenuOperaciones.getNumeroParticipantes();
        planMenu = datMenuOperaciones.getPlan();
        esMultiplan = "" + datMenuOperaciones.esMultiplan();
        numeroExtraordinarios = datMenuOperaciones.getDepositosExtraordinarios();
        fechaUltimoMov = datMenuOperaciones.getFechaActualizacion();
    }
    String tituloPlan = "";
    if (plan.equals("1")) {
        tituloPlan = "FONDOS DE AHORRO";
    } else if (plan.equals("2")) {
        tituloPlan = "PENSIONES";
    } else if (plan.equals("3")) {
        tituloPlan = "CAJA DE AHORRO";
    }
%>
<%if (plan.equals("1") || plan.equals("2") || plan.equals("3")) {%>
<div id ="cabecera">
    <div class="logo"><a href="../operacion/entrada.jsp?ran=<%=Math.random()%>"><img width="180" height="auto" src="../logo_blanco.png" alt="Monex Grupo Financiero"></a></div>
</div>  
<div id ="titulo_menu_superior">
    <p><%=tituloPlan%></p>
</div> 
<div id="menu_user_logout">
    <a class="menu_user_logout_item" href="../operacion/entrada.jsp?ran=<%=Math.random()%>"><i class="fa fa-home fa-fw"></i>&nbsp; Inicio</a>
    <%if (permisos.get("6") != null || objUsuarioEnSesion.getTipo() == 1) {%>
    <a class="menu_user_logout_item" href="../operacionDatosPersonales/modificarDatosPersonales.jsp?ran=<%=Math.random()%>"><i class="fa fa-user fa-fw"></i>&nbsp; Mis datos</a>
    <%}%>
    <a class="menu_user_logout_item" href="../operacion/seleccionPlan.jsp?ran=<%=Math.random()%>"><i class="fa fa-list-alt fa-fw"></i>&nbsp; Cambiar plan</a>
    <a class="menu_user_logout_item" href="../operacion/salir.jsp?ran=<%=Math.random()%>"><i class="fa fa-sign-out-alt fa-fw"></i>&nbsp; Salir</a>

</div>			
<div id ="datos_encabezado">
    <div id ="datos_encabezado_nombre_usuario">
        <%=nombreUsuario%>
    </div>  
    <div id ="datos_encabezado_nombre_empresa">
        <%=nombreEmpresa%>
    </div>  
    <%if(mostrarEncabezado){%>
    <div id ="datos_encabezado_fecha_inicio_titulo">
        Fecha de Inicio:
    </div>  
    <div id ="datos_encabezado_fecha_inicio_input">
        <%=fechaInicio%>
    </div>   
    <%if (!plan.equals("2")) {%>
    <div id ="datos_encabezado_fecha_fin_titulo">
        Fecha de Fin:
    </div>  
    <div id ="datos_encabezado_fecha_fin_input">
        <%=fechaFin%>
    </div>
    <div id ="datos_encabezado_dias_fin_fondo_titulo">
        D&iacute;as para Fin de fondo:
    </div>  
    <div id ="datos_encabezado_dias_fin_fondo_input">
        <%=diasParaFinDeFondo%>
    </div>  
    <%}%>
    <div id ="datos_encabezado_numero_participantes_titulo">
        N&uacute;mero de Participantes:
    </div>  
    <div id ="datos_encabezado_numero_participantes_input">
        <%=numeroParticipantes%>
    </div>
    <%if(fechaUltimoMov.equals("31/12/1969")){%>
    <div id ="datos_encabezado_fecha_ultimo_movimiento_titulo">
        La empresa no tiene movimientos.
    </div>  
    <div id ="datos_encabezado_fecha_ultimo_movimiento_input">
    </div> 
    <%}else{%>
    <div id ="datos_encabezado_fecha_ultimo_movimiento_titulo">
        Fecha de &uacute;ltimo movimiento:
    </div>  
    <div id ="datos_encabezado_fecha_ultimo_movimiento_input">
        <%=fechaUltimoMov%>
    </div> 
    <%}%>
    <%if (!plan.equals("2")) {%>
    <div id ="datos_encabezado_solicitudes_titulo">
        Solicitudes de participantes:
    </div>  
    <div id ="datos_encabezado_solicitudes_input">
        <%=prestamosInternet%>
    </div>   
    <%}%>
    <div id ="datos_encabezado_saldo_total_titulo">
        Saldo Total:
    </div>  
    <div id ="datos_encabezado_saldo_total_input">
        <%=saldoTotal%>
    </div>  
    <%}%>
</div>  
<div id ="menu">
    <%if (permisos.get("1") != null || objUsuarioEnSesion.getTipo() == 1 || objUsuarioEnSesion.getTipo() == 5 || objUsuarioEnSesion.getTipo() == sis.neg.NegConstantes.TiposDeUsuarios.CONTRALORIA) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../operacionGrupos/listaGrupos.jsp?ran=<%=Math.random()%>">Empresas</a>
    </div>
    <%}%>
    <%if (permisos.get("11") != null || objUsuarioEnSesion.getTipo() == 1) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../operacionCorporativos/listaCorporativos.jsp?ran=<%=Math.random()%>">Corporativos</a>
    </div>
    <%}%>
    <%if(grupoObj!=null){%>
    <%if (permisos.get("2") != null || objUsuarioEnSesion.getTipo() == 1) {%>
    <div class="boton_menu">
        <%if (((String) session.getAttribute("plan")).equals("1") ||((String) session.getAttribute("plan")).equals("3") ||((String) session.getAttribute("plan")).equals("4")){%>
        <a class="boton_general" href="../operacionAportaciones/aportacionFA.jsp?ran=<%=Math.random()%>">Operaci&oacute;n</a>
        <%}else if(((String) session.getAttribute("plan")).equals("2")) {%>
        <a class="boton_general" href="../operacionAportaciones/aportacionPP.jsp?ran=<%=Math.random()%>">Operaci&oacute;n</a>
        <%}else{%>
        <a class="boton_general" href="../operacion/menuOperacion.jsp?ran=<%=Math.random()%>">Operaci&oacute;n</a>
        <%}%>
    </div>
    <%}%>
    <%if (permisos.get("10") != null || objUsuarioEnSesion.getTipo() == 1) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../operacionReglas/definicionValores.jsp?ran=<%=Math.random()%>">Reglas</a>
    </div>
    <%}%>
    <%if (permisos.get("3") != null || objUsuarioEnSesion.getTipo() == 1) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../operacionIndices/reglasDelPlan.jsp?ran=<%=Math.random()%>">&Iacute;ndices</a>
    </div>
    <%}%>
    <%
        // El permiso 8 es de ayuda, este se est&aacute; retirando hasta nuevo aviso
        //objUsuarioEnSesion.getTipo() == 1, 2, 5 o CONTRALORIA tambi&eacute;n muestra ayuda

        if (permisos.get("9") != null || objUsuarioEnSesion.getTipo() == 1 || objUsuarioEnSesion.getTipo() == 5 || objUsuarioEnSesion.getTipo() == sis.neg.NegConstantes.TiposDeUsuarios.CONTRALORIA) {%>
    <% if (!numeroParticipantes.equals("0")){%>
        <div class="boton_menu">
        <%if (((String) session.getAttribute("plan")).equals("1") ||((String) session.getAttribute("plan")).equals("3") ||((String) session.getAttribute("plan")).equals("4")){%>
        <a class="boton_general" href="../operacionReportes/menuReportesParticipantesFA.jsp?ran=<%=Math.random()%>">Reportes</a>
        <%}else if(((String) session.getAttribute("plan")).equals("2")) {%>
        <a class="boton_general" href="../operacionReportes/menuReportesParticipantesPP.jsp?ran=<%=Math.random()%>">Reportes</a>
        <%}else{%>
        <a class="boton_general" href="../operacionReportes/menuReportes.jsp?ran=<%=Math.random()%>">Reportes</a>
        <%}%>
        </div>
    <%}%>
    <%}%>
    <%if (permisos.get("4") != null || objUsuarioEnSesion.getTipo() == 1) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../operacionFondos/fondos.jsp?ran=<%=Math.random()%>">Fondos</a>
    </div>
    <%}%>
    <%}%>
    <%if (permisos.get("5") != null || permisos.get("12") != null || objUsuarioEnSesion.getTipo() == 1) {%>
    <div class="boton_menu">
        <%if(grupoObj!=null){%>
        <a class="boton_general" href="../operacionUsuarios/administracionUsuarios3.jsp?ran=<%=Math.random()%>">Usuarios</a>
        <%}else{%>
        <a class="boton_general" href="../operacionUsuarios/administracionUsuarios2.jsp?ran=<%=Math.random()%>">Usuarios</a>
        <%}%>
    </div>
    <%}%>
    <%if (permisos.get("7") != null || objUsuarioEnSesion.getTipo() == 1) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../bitacora/bitacora.jsp?ran=<%=Math.random()%>">Bit&aacute;cora</a>
    </div>
    <%}%>

    <%
        if (objUsuarioEnSesion.getTipo() == 1) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../operacionOperativos/menuOperativos.jsp?ran=<%=Math.random()%>">Operativos</a>
    </div>
    <%}%>
</div>
<%} else {
    String parametrosMenu = "?";

    //PARAMETROS PARA MENU DE FLASH
    if (permisos.get("1") != null || objUsuarioEnSesion.getTipo() == 1) {
        parametrosMenu += "&bot1=1";
    }
    if (permisos.get("2") != null || objUsuarioEnSesion.getTipo() == 1) {
        parametrosMenu += "&bot2=2";
    }
    if (permisos.get("3") != null || objUsuarioEnSesion.getTipo() == 1) {
        parametrosMenu += "&bot3=3";
    }
    if (permisos.get("4") != null || objUsuarioEnSesion.getTipo() == 1) {
        parametrosMenu += "&bot4=4";
    }
    if (permisos.get("5") != null || objUsuarioEnSesion.getTipo() == 1) {
        parametrosMenu += "&bot5=5";
    }
    if (permisos.get("6") != null || objUsuarioEnSesion.getTipo() == 1) {
        parametrosMenu += "&bot6=6";
    }
    if (permisos.get("7") != null || objUsuarioEnSesion.getTipo() == 1) {
        parametrosMenu += "&bot7=7";
    }
    if (permisos.get("8") != null || objUsuarioEnSesion.getTipo() == 1) {
        parametrosMenu += "&bot8=8";
    }
    if (permisos.get("9") != null || objUsuarioEnSesion.getTipo() == 1) {
        parametrosMenu += "&bot9=9";
    }
    if (permisos.get("10") != null || objUsuarioEnSesion.getTipo() == 1) {
        parametrosMenu += "&bot10=10";
    }
    if (permisos.get("11") != null || objUsuarioEnSesion.getTipo() == 1) {
        parametrosMenu += "&bot11=11";
    }
    if (permisos.get("8") != null || objUsuarioEnSesion.getTipo() == 2) {
        parametrosMenu += "&bot8=8";
    }
    if (permisos.get("12") != null) {
        parametrosMenu += "&bot12=12";
    }
    if (objUsuarioEnSesion.getTipo() == 5) {
        parametrosMenu += "&bot1=1";
    }
    if (objUsuarioEnSesion.getTipo() == 5) {
        parametrosMenu += "&bot8=8";
    }
    if (objUsuarioEnSesion.getTipo() == 5) {
        parametrosMenu += "&bot9=9";
    }
    if (objUsuarioEnSesion.getTipo() == sis.neg.NegConstantes.TiposDeUsuarios.CONTRALORIA) {
        parametrosMenu += "&bot1=1&bot8=8&bot9=9";
    }
    if (datMenuOperaciones != null) {
        parametrosMenu += "&nombreUsuario=" + datMenuOperaciones.getNombreUsuario();
        parametrosMenu += "&nombreEmpresa=" + datMenuOperaciones.getNombreEmpresa();
        parametrosMenu += "&fechaInicio=" + datMenuOperaciones.getFechaInicio();
        parametrosMenu += "&fechaFin=" + datMenuOperaciones.getFechaFin();
        parametrosMenu += "&diasParaFinFondo=" + datMenuOperaciones.getDiasParaFinFondo();
        parametrosMenu += "&prestamosInternet=" + datMenuOperaciones.getPrestamosInternet();
        parametrosMenu += "&saldoTotal=" + sis.neg.HerramientasFormato.aMoneda("" + datMenuOperaciones.getSaldoTotal());
        parametrosMenu += "&numeroParticipantes=" + datMenuOperaciones.getNumeroParticipantes();
        parametrosMenu += "&plan=" + datMenuOperaciones.getPlan();
        parametrosMenu += "&esMultiplan=" + datMenuOperaciones.esMultiplan();
        parametrosMenu += "&numeroExtraordinarios=" + datMenuOperaciones.getDepositosExtraordinarios();
        parametrosMenu += "&fechaUltimoMov=" + datMenuOperaciones.getFechaActualizacion();
    } else {
        parametrosMenu += "&nombreUsuario=" + objUsuarioEnSesion.getNombre();
    }

    parametrosMenu += "&nombrePlan=" + plan;
    if (objUsuarioEnSesion.getTipo() == 1) {
        parametrosMenu += "&op=si";
    }

    String colorFondo = "FFFFFF";
    String colorCentro = "FFFFFF";
    String colorFondoMenuAbajo = "0140A5";
    //PARAMETROS PARA COLORES Y TIPOS EN JSPs
    if (plan.equals("1")) {
        colorFondo = "FFFFFF";
        colorFondoMenuAbajo = "0140A5";
        colorCentro = "FFFFFF";
    }
    if (plan.equals("2")) {
        colorFondo = "FFFFFF";
        colorFondoMenuAbajo = "0140A5";
        colorCentro = "FFFFFF";
    }
%>
<div id ="cabecera">
    <object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="1024" height="192" id="menuArriba" align="middle">
        <param name="allowScriptAccess" value="sameDomain"/>
        <param name="movie" value="../operacion/menuArriba.swf<%=parametrosMenu%>&ver=3"/>
        <param name="quality" value="high"/>
        <param name="salign" value="l"/>
        <param name="bgcolor" value="#<%=colorFondo%>"/>
        <embed
            src="../operacion/menuArriba.swf<%=parametrosMenu%>&ver=3"
            quality="high"
            salign="l"
            bgcolor="#<%=colorFondo%>"
            width="1024"
            height="192"
            name="menuArriba"
            align="middle"
            allowScriptAccess="sameDomain"
            type="application/x-shockwave-flash"
            pluginspage="http://www.macromedia.com/go/getflashplayer"/>
    </object>
</div>
<%}%>
