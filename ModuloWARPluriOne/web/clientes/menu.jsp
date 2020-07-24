<%@page import="java.util.Vector"%>
<%@page import="sis.obj.ObjGrupo"%>
<%@page import="java.util.Hashtable"%>
<%@page import="sis.obj.ObjUsuario"%>
<%@page autoFlush="true" buffer="1024kb"%>
<!--%@include file="../clientes/logout.jsp"%-->
<%
ObjUsuario objUsuario = null;
if(null != (ObjUsuario)session.getAttribute("ObjUsuario")){

    String PatronClasificacion = "";
    if(null != session.getAttribute("PatronClasificacion")){
        PatronClasificacion = (String)session.getAttribute("PatronClasificacion");
        //System.out.println("PatronClasificacion: " + PatronClasificacion);
    }
    //System.out.println("Esc: " + PatronClasificacion);

    String swfACargar = "";
    Hashtable permisos = null;
    Hashtable permisosPlan = null;
    String colorFondoMenuAbajo = "";
    ObjGrupo objGrupo = null;
    String plan= (String) session.getAttribute("plan");;


    Hashtable empEnCorporativo = null;
    Vector vecFondos = new Vector();
    Vector vecCajas = new Vector();
    Vector vecPensiones = new Vector();
    if(session.getAttribute("empEnCorporativo") != null){
        empEnCorporativo = (Hashtable)session.getAttribute("empEnCorporativo");
        vecFondos = (Vector)empEnCorporativo.get("vecFondos");
        vecCajas = (Vector)empEnCorporativo.get("vecCajas");
        vecPensiones = (Vector)empEnCorporativo.get("vecPensiones");
    }
    //System.out.println("vecFondos: " + vecFondos.size());
    //System.out.println("vecCajas: " + vecCajas.size());
    //System.out.println("vecPensiones: " + vecPensiones.size());


    int tamCuadroNegro = 0;
    try{

        objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
	String datos = "";
	String tipoUsuario = "";

        swfACargar = null == request.getAttribute("swf") ? "../operacion/centroVacio.swf" : (String) request.getAttribute("swf");
 
	if(objUsuario.getTipo()== 3) tipoUsuario = "" + objUsuario.getNombre().toUpperCase();
	if(objUsuario.getTipo()== 4) tipoUsuario = "" + objUsuario.getNombre().toUpperCase();

	permisos = (Hashtable)(session.getAttribute("permisos"));
	permisosPlan = (Hashtable)(session.getAttribute("permisosPlan"));

	objGrupo= new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerGrupoParaUsuarioCliente(objUsuario);
        int tamMaxNombreYGrupo = 0;
        int tamNombre = (objUsuario!=null&&objUsuario.getNombre()!=null)?objUsuario.getNombre().length():0;
        int tamGrupo = (objGrupo!=null&&objGrupo.getNombre()!=null)?objGrupo.getNombre().length():0;
        tamMaxNombreYGrupo=tamGrupo>=tamNombre?tamGrupo:tamNombre;
        if(tamMaxNombreYGrupo<20){
            tamCuadroNegro = 200;
        }else if(tamMaxNombreYGrupo>=20&&tamMaxNombreYGrupo<50){
            tamCuadroNegro = (tamMaxNombreYGrupo*10)+50;
        }else{
            tamCuadroNegro=550;
        }
        
        Hashtable parametrosA = null;
        Hashtable permisosAux = new sis.ejb.AccesoEJB().inicializaEjbPermisos().buscaPermisos(objUsuario.getIdUsuario());
	if(null != objGrupo){
            datos = objGrupo.getNombre();
            parametrosA = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

        
        if(session.getAttribute("PatronClasificacion") != null){
            swfACargar +="&botReportes=1";
        }
            
        if(permisosAux.get("108")!=null){
            swfACargar +="&botReportes=1";
        }
            
        //Si la empresa admite prestamos
        if(permisosAux.get("107")!= null){
            swfACargar +="&botPrestamos=1";
        }     
        //si la empresa admite liquidaciones
        if(permisosAux.get("108")!= null){
            swfACargar += "&botLiquidaciones=1";
        }

            if(swfACargar.equals("menuCajadeAhorroCliente.swf") | swfACargar.equals("../clientes/menuCajadeAhorroCliente.swf")){
                swfACargar +="?pubc="+((String)parametrosA.get("78"));
		if(((String)parametrosA.get("59")).equals("4")){
                    swfACargar += "&botIncidencias=1";
		}
                if(((String)parametrosA.get("168")).equals("Si")){
                    swfACargar += "&botRepPres=4";
                }
            }else if (sis.neg.HerramientasStrings.contains(swfACargar,"menuCajadeAhorroCliente")){
                swfACargar +="&pubc="+((String)parametrosA.get("78"));
		if(((String)parametrosA.get("59")).equals("4")){
                    swfACargar += "&botIncidencias=1";
		}
                if(((String)parametrosA.get("168")).equals("Si")){
                    swfACargar += "&botRepPres=4";
                }
            }
            if(swfACargar.equals("menuFondodeAhorroCliente.swf") | swfACargar.equals("../clientes/menuFondodeAhorroCliente.swf")){
                swfACargar +="?pubc="+((String)parametrosA.get("78"));
		if(((String)parametrosA.get("59")).equals("4")){
                    swfACargar += "&botIncidencias=1&idGrupo="+objGrupo.getIdGrupo()+"&plan=1";
		}
            }else if (sis.neg.HerramientasStrings.contains(swfACargar,"menuFondodeAhorroCliente")){
                swfACargar +="&pubc="+((String)parametrosA.get("78"));
		if(((String)parametrosA.get("59")).equals("4")){
                    swfACargar += "&botIncidencias=1&idGrupo="+objGrupo.getIdGrupo()+"&plan=1";
		}
            }
	if(swfACargar.equals("menuPlandePensionesCliente.swf") | swfACargar.equals("../clientes/menuPlandePensionesCliente.swf")){
            swfACargar +="?pubc="+((String)parametrosA.get("78"));
            if(((String)parametrosA.get("59")).equals("4")){
                swfACargar += "&idGrupo="+objGrupo.getIdGrupo()+"&plan=2";
            }
	}else if (sis.neg.HerramientasStrings.contains(swfACargar,"menuPlandePensionesCliente")){
            swfACargar +="&pubc="+((String)parametrosA.get("78"));
            if(((String)parametrosA.get("59")).equals("4")){
                swfACargar += "&idGrupo="+objGrupo.getIdGrupo()+"&plan=2";
            }
	}
            //SystØem.out.println("ok3");
        String usuarioSeg = "No";
               
        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
            swfACargar +="&usuarioSeg=1";
        }else{
            swfACargar +="&usuarioSeg=0";
        }
    colorFondoMenuAbajo = "0140A5";
        }
  }catch(Exception e){
      e.printStackTrace();
      }
%>
<html>

<head>
  <link rel="icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
  <link rel="shortcut icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
  <title>MONEX Grupo Financiero - Servicios y Productos Financieros</title>
<script src="https://code.jquery.com/jquery-1.9.1.js"></script>
<link rel="stylesheet" href="../general.css">
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
<link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
        <style type="text/css">
            body{
                margin-top:0;
            }
            .fondo{
                position:absolute;
                top:0;
                left:0;
                width:100%;
                height:100%;
                background: #136aa0;
                background: -webkit-linear-gradient(#136aa0, #136aa0); /* For Safari 5.1 to 6.0 */
                background: -o-linear-gradient(#136aa0, #136aa0); /* For Opera 11.1 to 12.0 */
                background: -moz-linear-gradient(#136aa0, #136aa0); /* For Firefox 3.6 to 15 */
                background: linear-gradient(#136aa0, #136aa0); /* Standard syntax */
            }
            .boton_general{ 
                width:86px;
                display: table-cell;
                vertical-align: middle;
                -moz-border-radius: 1px;border-radius: 1px;
                font-size:14px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif; 
                text-decoration:none; 
                text-align: center;
                text-shadow: -1px -1px 0 rgba(0,0,0,0.3); 
                color: #FFFFFF;
                background-color: #0090D7;
                border:1px solid #fff;
            }
            .boton_general:hover{   
                width:86px;
                display: table-cell;
                vertical-align: middle;
                font-size:14px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                text-decoration:none; 
                text-align: center;
                text-shadow: -1px -1px 0 rgba(0,0,0,0.3); 
                color: #FFFFFF;
                background-color: #0090D7; background-image: -webkit-gradient(linear, left top, left bottom, from(#0140A5), to(#0090D7));
                background-image: -webkit-linear-gradient(top, #0140A5, #0090D7);
                background-image: -moz-linear-gradient(top, #0140A5, #0090D7);
                background-image: -ms-linear-gradient(top, #0140A5, #0090D7);
                background-image: -o-linear-gradient(top, #0140A5, #0090D7);
                background-image: linear-gradient(to bottom, #0140A5, #0090D7);filter:progid:DXImageTransform.Microsoft.gradient(GradientType=0,startColorstr=#0140A5, endColorstr=#0090D7);
                color: #FFFFFF;
            }
            #contenedor{
                position:relative;
                height:100%;
                min-height: 800px;
            }  
            #cabecera{
                position:relative;
                height:182px;
                background-color: #ccc;
                background-image: url("../imagenes/fondo_menu.jpg");
                background-repeat: no-repeat;
                background-size: 100%;
            }
            #menu{  
                position:absolute;
                height:5%;  
                top:160px;
                right:10%;
                width: 75%;
                height: 90px;
                z-index:100;
            }
            #izquierda{
                position: absolute;
                top:180px;
                height:70%;
                float:left;  
                width:0%;  
            }  
            #contenido{
                top: 0;
		left: 190px;
                position: relative;
                height:auto;  
                width:80%;
            } 
            #contenido_centrable{
                width:200px;height:50px;margin:5px auto;text-align: center;
            } 
            #pie{  
                clear: both;
                position: relative;
                height:32px;  
                width:100%;
                margin-top: 40px;
                background-color:#0140A5;  
                vertical-align : bottom;
            }  
            .boton_salir{
                border:1px solid #fff;
                position:absolute;
                right:0;
            }
            .boton_salir_2{
                position:absolute;
                right:100px;
                z-index:100;
            }
            .boton_menu{
                position:relative;
                width:88px;
                float: right;
                display: table;
                height:50px;
            }
            .boton_menu a:visited{
                color:#fff;
            }
            .logo{
                position:absolute;
                padding-top: 20px;
                left:5%;
				top:0;
				width:250px;
				height:80px;
				background-color: #0090D7;
				text-align: center;
            }
            .ligas{
                position:absolute;
                top:30%;
                left:15%;
            }
            .textoLinks {
                font-size : 16px;
                font-family: 'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                font-weight: bold;
                text-decoration:underline;
                color: 90A38A;
                padding: 5px;
            }

            .textoLinks:Visited {
                color: 0047CA;
            }

            .textoLinks:Active {
                color: 0047CA;
            }

            .textoLinks:Hover {
                color: 202C44;
            }

            #menu_lateral{
                position:relative;
                top: 13px;
                width: 150px;
                height: 400px;
                background-color:#FFF;  
            }  

            #encabezado_menu_lateral{
                position:relative;
                left: 10px;
                width: 184px;
                height: 27px;
                background-color:#0090D7;  
                text-align: right;
            }   

            #encabezado_menu_lateral p{
                position:relative;
                top:8px;
                right: 5px;
                color: #FFF;
                font-size : 12px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                font-weight: bold;
            }  

            #barra_vertical_menu_lateral{
                position:absolute;
                left: 10px;
                top: 34px;
                width: 21px;
                height: 420px;
                background-color:#EAEAEA;  
            }  

            #contenido_menu_lateral{
                position:absolute;
                left: 31px;
                top: 34px;
                width: 163px;
                height: 420px;
                background-color:#EAEAEA;  
            }  

            #ligas_menu_lateral{
                position:absolute;
                left: 10px;
                top: 34px;
                width: 184px;
                height: 420px;
            }

            #ligas_menu_lateral p{
                position:relative;
                left: 6px;
                color: #000;
                font-size : 12px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                font-weight: bold;
            }

            #ligas_menu_lateral p a{
                color: #000;
                font-size : 11px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
            }  

            #ligas_menu_lateral p a:hover{
                color: #0090D7;
            }

            #titulo_menu_superior{
                position:absolute;
                top: 161px;
                left: 10px;
                width: 184px;
                height: 42px;
                background-color:#0090D7;  
                text-align: right;
            }   

            #titulo_menu_superior p{
                position:absolute;
                right: 10px;
                top: 6px;
                color: #FFF;
                font-size : 16px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                padding:0;
                margin-block-start: 3px !important;
            }

            #datos_encabezado{
                position:absolute;
                top: 10px;
                right: 10%;
                width:<%=tamCuadroNegro%>px;
                height: 40px;
                color: #fff;
                opacity: 0.8;
                font-size : 12px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                padding: 10px;
                background: #000;
            }

            #datos_encabezado_nombre_usuario{
                position:absolute;
                top: 12px;
                right: 10px;
                width: 378px;
                height: 18px;
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_nombre_empresa{
                position:absolute;
                top: 30px;
                right: 10px;
                width: 600px;
                height: 18px; 
                text-align: right;
                font-size : 14px;
                font-weight: bold;
            }

            #datos_encabezado_fecha_inicio_titulo{
                position:absolute;
                top: 58px;
                right: 335px;
                width: 140px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_fecha_inicio_input{
                position:absolute;
                top: 58px;
                right: 265px;
                width: 66px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_fecha_fin_titulo{
                position:absolute;
                top: 76px;
                right: 335px;
                width: 140px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_fecha_fin_input{
                position:absolute;
                top: 76px;
                right: 265px;
                width: 66px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_dias_fin_fondo_titulo{
                position:absolute;
                top: 94px;
                right: 335px;
                width: 140px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_dias_fin_fondo_input{
                position:absolute;
                top: 94px;
                right: 265px;
                width: 66px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_numero_participantes_titulo{
                position:absolute;
                top: 58px;
                right: 95px;
                width: 170px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_numero_participantes_input{
                position:absolute;
                top: 58px;
                right: 10px;
                width: 78px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_fecha_ultimo_movimiento_titulo{
                position:absolute;
                top: 76px;
                right: 95px;
                width: 170px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_fecha_ultimo_movimiento_input{
                position:absolute;
                top: 76px;
                right: 10px;
                width: 78px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_solicitudes_titulo{
                position:absolute;
                top: 94px;
                right: 95px;
                width: 170px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_solicitudes_input{
                position:absolute;
                top: 94px;
                right: 10px;
                width: 78px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_saldo_total_titulo{
                position:absolute;
                top: 112px;
                right: 95px;
                width: 120px;
                height: 30px;
                font-size : 16px;
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_saldo_total_input{
                position:absolute;
                top: 114px;
                right: 0px;
                width: 88px;
                height: 18px; 
                text-align: left;
            }

            #menu_user_logout{
                position:absolute;
                top: 50px;
                right: 1%;
                width: 120px;
                height: 150px; 
                text-align: left;
                color: #0140A5;
                font-size : 13px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
            }

            #menu_user_logout_item{
                position: relative; 
                color: #0140A5;
                font-size : 13px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                display: block; 
                padding: 10px 15px; 
                margin-bottom: -1px; 
                float: left;
            }

            #menu_user_logout a{
                position: relative; 
                color: #0090D7;
				text-shadow: 1px 1px #fff;
                font-size : 13px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                display: block; 
                padding: 5px 5px; 
                margin-left: 1px; 
                float: left;
            }

            #menu_user_logout a:hover{
                color: #fff;
				text-shadow: 0px 0px #fff;
                font-size : 13px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                display: block; 
                padding: 5px 5px; 
                margin-left: 1px; 
                background-color: #0090D7;
            }
        </style>
</head>
<body>
        <div id ="contenedor">
            <jsp:include page="../clientes/menuSuperior.jsp"/>
            <div id ="izquierda">
                <%
                if (swfACargar.contains("centroVacio.swf")) {%>
                <jsp:include page="../clientes/menuLateral.jsp"/>
                <%} else if (swfACargar.contains("menuFondodeAhorroCliente.swf")) {
                    Hashtable parametrosA = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
                    String requestTituloFondoMenu=(String)parametrosA.get("99");
                    String usuarioSeg = "No";
               
                    if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
                        usuarioSeg = "1";
                    }else{
                        usuarioSeg = "0";
                    }

                    Hashtable permisosAux = new sis.ejb.AccesoEJB().inicializaEjbPermisos().buscaPermisos(objUsuario.getIdUsuario());


                    String botReportes = "0";
                if(session.getAttribute("PatronClasificacion") != null || permisosAux.get("108")!=null){
                    botReportes="1";
                }

                String botPrestamos = "0";
                //Si la empresa admite prestamos
                if(permisosAux.get("108")!= null){
                   botPrestamos="1";
                }
              
                String botDispersion = "";
                if((String)permisos.get("121") != null){
                    botDispersion = "1";
                }

                String botLiquidaciones = "0";
                //si la empresa admite liquidaciones
                if(permisosAux.get("108")!= null){
                    botLiquidaciones="1";
                }

                String verFormatos = "";
                if (((String) parametrosA.get("213")).equals("Si")) {
                    verFormatos = "1";
                }

                String verDescuentos = "";
                if (((String) parametrosA.get("212")).equals("Si") | ((String) parametrosA.get("248")).equals("Si")) {
                    verDescuentos = "1";
                }
                %>
                <jsp:include page="../clientes/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuFondodeAhorroCliente" />
                    <jsp:param name="requestTituloFondoMenu" value="<%=requestTituloFondoMenu%>" />
                    <jsp:param name="usuarioSeg" value="<%=usuarioSeg%>" />
                    <jsp:param name="botReportes" value="<%=botReportes%>" />
                    <jsp:param name="botPrestamos" value="<%=botPrestamos%>" />
                    <jsp:param name="botLiquidaciones" value="<%=botLiquidaciones%>" />
                    <jsp:param name="verFormatos" value="<%=verFormatos%>" />
                    <jsp:param name="verDescuentos" value="<%=verDescuentos%>" />
                    <jsp:param name="botDispersion" value="<%=botDispersion%>" />
                </jsp:include>
                <%} else if (swfACargar.contains("menuCajadeAhorroCliente.swf")) {
                    Hashtable parametrosA = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
                    String requestTituloFondoMenu=(String)parametrosA.get("99");
                    String usuarioSeg = "No";
               
                    if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
                        usuarioSeg = "1";
                    }else{
                        usuarioSeg = "0";
                    }

                    Hashtable permisosAux = new sis.ejb.AccesoEJB().inicializaEjbPermisos().buscaPermisos(objUsuario.getIdUsuario());


                    String botReportes = "0";
                if(session.getAttribute("PatronClasificacion") != null || permisosAux.get("108")!=null){
                    botReportes="1";
                }

                String botPrestamos = "0";
                //Si la empresa admite prestamos
                if(permisosAux.get("108")!= null){
                   botPrestamos="1";
                }

                String botAportacion = "";
                if((String)permisos.get("109") != null){
                    botAportacion = "1";
                }

                String botDispersion = "";
                if((String)permisos.get("121") != null){
                    botDispersion = "1";
                }

                String botLiquidaciones = "0";
                //si la empresa admite liquidaciones
                if(permisosAux.get("108")!= null){
                    botLiquidaciones="1";
                }

                String verFormatos = "";
                if (((String) parametrosA.get("213")).equals("Si")) {
                    verFormatos = "1";
                }

                String verDescuentos = "";
                if (((String) parametrosA.get("212")).equals("Si") | ((String) parametrosA.get("248")).equals("Si")) {
                    verDescuentos = "1";
                }
                %>
                <jsp:include page="../clientes/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuCajadeAhorroCliente" />
                    <jsp:param name="requestTituloFondo" value="<%=requestTituloFondoMenu%>" />
                    <jsp:param name="usuarioSeg" value="<%=usuarioSeg%>" />
                    <jsp:param name="botReportes" value="<%=botReportes%>" />
                    <jsp:param name="botPrestamos" value="<%=botPrestamos%>" />
                    <jsp:param name="botLiquidaciones" value="<%=botLiquidaciones%>" />
                    <jsp:param name="verFormatos" value="<%=verFormatos%>" />
                    <jsp:param name="verDescuentos" value="<%=verDescuentos%>" />
                    <jsp:param name="botAportacion" value="<%=botAportacion%>" />
                    <jsp:param name="botDispersion" value="<%=botDispersion%>" />
                </jsp:include>
                <%} else if (swfACargar.contains("menuPlandePensionesCliente.swf")) {
                    Hashtable parametrosA = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
                    String requestTituloFondoMenu=(String)parametrosA.get("99");
                    String pubcP = ((String) parametrosA.get("78"));
                %>
                <jsp:include page="../clientes/menuLateral.jsp" >
                    <jsp:param name="tipoMenu" value="menuPlandePensionesCliente" />
                    <jsp:param name="requestTituloFondo" value="<%=requestTituloFondoMenu%>" />
                    <jsp:param name="pubc" value="<%=pubcP%>" />
                </jsp:include>
                <%} else {%>
                <object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="190" height="400" id="<%= swfACargar.substring(0, swfACargar.indexOf(".swf"))%>" align="middle">
                    <param name="allowScriptAccess" value="sameDomain"/>
                    <param name="movie" value="<%= swfACargar%>?ver=2"/>
                    <param name="quality" value="high"/>
                    <param name="bgcolor" value="#ffffff"/>
                    <embed
                        src="<%= swfACargar%>?ver=2"
                        quality="high"
                        bgcolor="#ffffff"
                        width="190"
                        height="400"
                        name="<%= swfACargar.substring(0, swfACargar.indexOf(".swf"))%>"
                        align="middle"
                        allowScriptAccess="sameDomain"
                        type="application/x-shockwave-flash"
                        pluginspage="http://www.macromedia.com/go/getflashplayer"/>
                </object>
                <%}%>
            </div>  
            <div id ="contenido">
                <TABLE CELLSPACING="0" CELLPADDING="0" BORDER="0" WIDTH="100%" HEIGHT="100%">
                    <TR>
                        <TD HEIGHT="120" valign="top">
