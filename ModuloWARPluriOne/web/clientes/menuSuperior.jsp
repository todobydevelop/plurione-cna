<%@page import="java.util.Vector"%>
<%@page import="sis.neg.HerramientasFecha"%>
<%@page import="java.util.Hashtable"%>
<%@page import="sis.obj.ObjUsuario"%>
<%@page import="sis.obj.ObjGrupo"%>
<%@page contentType="text/html" session="true" %>
<%
    ObjUsuario objUsuarioEnSesion = (ObjUsuario) session.getAttribute("ObjUsuario");
    ObjGrupo objGrupo= new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerGrupoParaUsuarioCliente(objUsuarioEnSesion);
    String tituloSegmento = "";
            if(null != session.getAttribute("PatronClasificacion") & (objUsuarioEnSesion.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION)){
                tituloSegmento = " : " + new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtenerEtiquetaPatronSegmentacion(objGrupo.getIdGrupo(), objUsuarioEnSesion.getIdUsuario());
            }
            
    if(objGrupo==null && session.getAttribute("empEnCorporativo") != null){
        Hashtable empEnCorporativo = (Hashtable)session.getAttribute("empEnCorporativo");
        Vector vecFondos = (Vector)empEnCorporativo.get("vecFondos");
        Vector vecCajas = (Vector)empEnCorporativo.get("vecCajas");
        Vector vecPensiones = (Vector)empEnCorporativo.get("vecPensiones");
        if(vecFondos.size()>0){
            objGrupo=(ObjGrupo)vecFondos.get(0);
        }else if(vecCajas.size()>0){
            objGrupo=(ObjGrupo)vecCajas.get(0);
        }else if(vecPensiones.size()>0){
           objGrupo=(ObjGrupo)vecPensiones.get(0);
        }
    }
    Hashtable parametrosA = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        
    String parametroTituloFlash=(String)parametrosA.get("99");
    String plan="0";
    Hashtable permisosPlan = (Hashtable)(session.getAttribute("permisosPlan"));
    Hashtable permisos = (Hashtable)(session.getAttribute("permisos"));
    Hashtable permisosAux = new sis.ejb.AccesoEJB().inicializaEjbPermisos().buscaPermisos(objUsuarioEnSesion.getIdUsuario());

    boolean esCorporativo = false;
    Hashtable empEnCorporativo = null;
    Vector vecFondos = new Vector();
    Vector vecCajas = new Vector();
    Vector vecPensiones = new Vector();
    if(session.getAttribute("empEnCorporativo") != null){
        esCorporativo = true;
        empEnCorporativo = (Hashtable)session.getAttribute("empEnCorporativo");
        vecFondos = (Vector)empEnCorporativo.get("vecFondos");
        vecCajas = (Vector)empEnCorporativo.get("vecCajas");
        vecPensiones = (Vector)empEnCorporativo.get("vecPensiones");
        objGrupo=null;
    }
    String nombreUsuario = "";
    String nombreEmpresa = "";
    String permisoUsuarios = "";
    String permisoPersonales = "";
    String numPlan=null;
    String numPlan2=null;
    String numPlan3=null;

if(null != objGrupo){
	if(permisosPlan.get("1") != null){ plan="1";}
	if(permisosPlan.get("2") != null){ plan="2"; }
	if(permisosPlan.get("3") != null){ plan="3"; }

	nombreUsuario = objUsuarioEnSesion.getNombre();
	nombreEmpresa = objGrupo.getNombre()+" "+tituloSegmento;
        numPlan=plan;

        //Permisos de los clientes
	permisoUsuarios=(String)permisos.get("119");
	permisoPersonales=(String)permisos.get("106");
        
        /*Los siguientes parámetros se utilizan para que los use la calculadora*/
    }else{
        nombreUsuario = objUsuarioEnSesion.getNombre();
        nombreEmpresa = "Usuario de Corporativo";
            if(vecFondos.size()>0){
                plan="1";
                numPlan=plan;
            }if(vecCajas.size()>0){
                plan="3";
                numPlan3=plan;
            }if(vecPensiones.size()>0){
                plan="2";
                numPlan2=plan;
            }
    }

%>
<%if (plan.equals("1") || plan.equals("2") || plan.equals("3")) {%>
<div id ="cabecera">
    <div class="logo"><a href="../clientes/entrada.jsp?ran=<%=Math.random()%>"><img width="180" height="auto" src="../logo_blanco.png" alt="Corporativo de Negocios y Administracion"></a></div>
</div>  
<div id ="titulo_menu_superior">
    <p><%=""%></p>
</div> 		
<div id ="datos_encabezado">
    <div id ="datos_encabezado_nombre_usuario">
        <%=nombreUsuario%>
    </div>  
    <div id ="datos_encabezado_nombre_empresa">
        <%=nombreEmpresa%>
    </div>  
</div>  
<div id ="menu">
    <div class="boton_menu">
        <a class="boton_general" href="../clientes/salir.jsp">Salir</a>
    </div>
    <%if(permisoPersonales!=null && permisoPersonales.equals("true")) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../clientesDatosPersonales/modificarDatosPersonalesCliente.jsp?ran=<%=Math.random()%>">Personales</a>
    </div>
    <%}%>
    <%if(permisoUsuarios!=null && permisoUsuarios.equals("true")) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../clientesUsuarios/administracionUsuarios4.jsp?ran=<%=Math.random()%>">Usuarios</a>
    </div>
    <%}%>
    <%if(esCorporativo) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../clientes/menuCorporativosGral.jsp?ran=<%=Math.random()%>">Corporativo</a>
    </div>
    <%}%>
    <%if(numPlan.equals("2") || (numPlan2!=null && numPlan2.equals("2"))) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../clientes/menuPP.jsp?ran=<%=Math.random()%>">Pensiones</a>
    </div>
    <%}%>
    <%if(numPlan.equals("3") || (numPlan3!=null && numPlan3.equals("3"))) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../clientes/menuCA.jsp?ran=<%=Math.random()%>">Cajas de Ahorro</a>
    </div>
    <%}%>
    <%if(numPlan.equals("1")) {%>
    <div class="boton_menu">
        <a class="boton_general" href="../clientes/menuFA.jsp?ran=<%=Math.random()%>">Fondos de Ahorro</a>
    </div>
    <%}%>
</div>
<%} else {
        
    String parametrosMenu = parametrosMenu = "?";
if(null != objGrupo){
	if(permisosPlan.get("1") != null){ parametrosMenu += "&bot1=1"; plan="1";}
	if(permisosPlan.get("2") != null){ parametrosMenu += "&bot2=2";plan="2"; }
	if(permisosPlan.get("3") != null){ parametrosMenu += "&bot3=3";plan="3"; }

	parametrosMenu += "&nombreUsuario="+ objUsuarioEnSesion.getNombre()+"&requestTituloFondo="+parametroTituloFlash;
	parametrosMenu += "&nombreEmpresa="+ objGrupo.getNombre()+" "+tituloSegmento+"&numPlan="+plan;
	
        //Permisos de los clientes
	parametrosMenu += "&permisoUsuarios="+permisos.get("119");
	parametrosMenu += "&permisoPersonales="+permisos.get("106");
     
        if(session.getAttribute("PatronClasificacion") != null){
            parametrosMenu += "&botReportes=1";
        }
         
        if(permisosAux.get("101")!=null){
            parametrosMenu += "&botReportes=1";
        }
            
        //Si la empresa admite prestamos
        if(permisosAux.get("107")!= null){
            parametrosMenu += "&botPrestamos=1";
        }     
        //si la empresa admite liquidaciones
        if(permisosAux.get("108")!= null){
             parametrosMenu += "&botLiquidaciones=1";
        }

        //si la empresa admite prepagos
        if(((String)parametrosA.get("168")).equals("No") && ((permisosAux.get("112")) != null)) {
             parametrosMenu += "&botPrepagos=1";
        } else if(((String)parametrosA.get("168")).equals("Si") && ((permisosAux.get("112")) != null)){
             parametrosMenu += "&botPrepagos=2";
        }

        //si el cliente puede cambiar cuotas
        if(((String) parametrosA.get("267")).equals("Si") || ((String) parametrosA.get("269")).equals("Si")) {
             parametrosMenu += "&botCuotas=1";
        }

        //si la empresa admite venta de productos
        if(((String) parametrosA.get("255")).equals("Si")){
            if(permisosAux.get("109") != null){
                parametrosMenu += "&botVentaProductos=1";
           }
        }
        /*Los siguientes parámetros se utilizan para que los use la calculadora*/
        parametrosMenu += "&tasa="+(String)parametrosA.get("8");
        parametrosMenu += "&solicitante="+objUsuarioEnSesion.getNombre();
        parametrosMenu += "&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametrosA.get("2")));
    }else{  parametrosMenu = "?";
            parametrosMenu += "&nombreUsuario="+ objUsuarioEnSesion.getNombre();
            parametrosMenu += "&nombreEmpresa=Usuario de Corporativo";
            if(vecFondos.size()>0){
                parametrosMenu += "&bot1=1"; plan="1";
                parametrosMenu += "&numPlan="+plan+"&requestTituloFondo=Fondos de Ahorro";
            }if(vecCajas.size()>0){
                parametrosMenu += "&bot3=3"; plan="3";
                parametrosMenu += "&numPlan3="+plan+"&requestTituloFondo3=Cajas de Ahorro";
            }if(vecPensiones.size()>0){
                parametrosMenu += "&bot2=2"; plan="2";
                parametrosMenu += "&numPlan2="+plan+"&requestTituloFondo2=Pensiones";
            }
    }
    session.setAttribute("parametrosMenu",parametrosMenu);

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
	<object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="1024" height="192" id="menuArribaCliente" align="middle">
		<param name="allowScriptAccess" value="sameDomain" />
		<param name="movie" value="../clientes/menuArribaCliente.swf<%=parametrosMenu%>"/>
		<param name="quality" value="high" />
		<param name="salign" value="l" />
		<param name="bgcolor" value="#FFFFFF" />
		<embed src="../clientes/menuArribaCliente.swf<%=parametrosMenu%>" quality="high" salign="l" bgcolor="#FFFFFF" width="1024" height="192" name="menuArribaCliente" align="middle" allowScriptAccess="sameDomain" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer" />
	</object>
</div>
<%}%>