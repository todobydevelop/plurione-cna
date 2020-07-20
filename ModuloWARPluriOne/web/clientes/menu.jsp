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
    String plan="0";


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
  <title>Grupo Salinas - Record Keeping</title>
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
                width:110px;
                border:1px solid #202C44; 
                -webkit-border-radius: 1px; 
                -moz-border-radius: 1px;border-radius: 1px;
                font-size:14px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif; 
                padding-top: 12px; 
                padding-bottom: 12px; 
                text-decoration:none; 
                text-align: center;
                display:inline-block;
                text-shadow: -1px -1px 0 rgba(0,0,0,0.3); 
                color: #FFFFFF;
                background-color: #202C44; background-image: -webkit-gradient(linear, left top, left bottom, from(#202C44), to(#202C44));
                background-image: -webkit-linear-gradient(top, #202C44, #202C44);
                background-image: -moz-linear-gradient(top, #202C44, #202C44);
                background-image: -ms-linear-gradient(top, #202C44, #202C44);
                background-image: -o-linear-gradient(top, #202C44, #202C44);
                background-image: linear-gradient(to bottom, #202C44, #202C44);filter:progid:DXImageTransform.Microsoft.gradient(GradientType=0,startColorstr=#202C44, endColorstr=#202C44);
            }
            .boton_general:hover{   
                width:110px;
                border:1px solid #202C44; 
                -webkit-border-radius: 1px; 
                -moz-border-radius: 1px;border-radius: 1px;
                font-size:14px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                padding-top: 12px; 
                padding-bottom: 12px; 
                text-decoration:none; 
                text-align: center;
                display:inline-block;
                text-shadow: -1px -1px 0 rgba(0,0,0,0.3); 
                color: #FFFFFF;
                background-color: #202C44; background-image: -webkit-gradient(linear, left top, left bottom, from(#202C44), to(#506895));
                background-image: -webkit-linear-gradient(top, #202C44, #506895);
                background-image: -moz-linear-gradient(top, #202C44, #506895);
                background-image: -ms-linear-gradient(top, #202C44, #506895);
                background-image: -o-linear-gradient(top, #202C44, #506895);
                background-image: linear-gradient(to bottom, #202C44, #506895);filter:progid:DXImageTransform.Microsoft.gradient(GradientType=0,startColorstr=#202C44, endColorstr=#506895);
                color: #FFFFFF;
            }
            #contenedor{
                position:relative;
                height:100%;
                min-height: 800px;
            }  
            #cabecera{
                position:relative;
                height:192px;  
            }
            #menu{  
                position:absolute;
                height:5%;  
                top:160px;
                left:200px;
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
                border:1px solid #fff;
                position:relative;
                width:112px;
                float: left;
            }
            .boton_menu a:visited{
                color:#fff;
            }
            .logo{
                position:absolute;
                padding-top: 20px;
                left:1%;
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
                width: 150px;
                height: 400px;
                background-color:#FFF;  
            }  

            #encabezado_menu_lateral{
                position:relative;
                left: 10px;
                width: 184px;
                height: 27px;
                background-color:#0140A5;  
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
                height: 360px;
                background-color:#eaeaea;  
            }  

            #contenido_menu_lateral{
                position:absolute;
                left: 31px;
                top: 34px;
                width: 163px;
                height: 360px;
                background-color:#eaeaea;  
            }  

            #ligas_menu_lateral{
                position:absolute;
                left: 10px;
                top: 34px;
                width: 184px;
                height: 360px;
            }

            #ligas_menu_lateral p{
                position:relative;
                left: 6px;
                color: #FFF;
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
                color: #202C44;
            }

            #titulo_menu_superior{
                position:absolute;
                top: 170px;
                left: 10px;
                width: 184px;
                height: 22px;
                background-color:#0140A5;  
                text-align: right;
            }   

            #titulo_menu_superior p{
                position:absolute;
                right: 10px;
                color: #FFF;
                font-size : 16px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                padding:0;
                margin-block-start: 3px !important;
            }

            #datos_encabezado{
                position:absolute;
                top: 30px;
                right: 10%;
                left:280px;
                height: 120px;
                color: #fff;
                font-size : 12px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                padding: 10px;
                border-radius: 10px;
                background: #00227B;
                background: -webkit-linear-gradient(#00227B, #0145AA); /* For Safari 5.1 to 6.0 */
                background: -o-linear-gradient(#00227B, #0145AA); /* For Opera 11.1 to 12.0 */
                background: -moz-linear-gradient(#00227B, #0145AA); /* For Firefox 3.6 to 15 */
                background: linear-gradient(#00227B, #0145AA); /* Standard syntax */
            }

            #datos_encabezado_nombre_usuario{
                position:absolute;
                top: 2px;
                right: 10px;
                width: 378px;
                height: 18px;
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_nombre_empresa{
                position:absolute;
                top: 20px;
                right: 10px;
                width: 600px;
                height: 18px; 
                text-align: right;
                font-size : 14px;
                font-weight: bold;
            }

            #datos_encabezado_fecha_inicio_titulo{
                position:absolute;
                top: 48px;
                right: 335px;
                width: 140px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_fecha_inicio_input{
                position:absolute;
                top: 48px;
                right: 265px;
                width: 66px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_fecha_fin_titulo{
                position:absolute;
                top: 66px;
                right: 335px;
                width: 140px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_fecha_fin_input{
                position:absolute;
                top: 66px;
                right: 265px;
                width: 66px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_dias_fin_fondo_titulo{
                position:absolute;
                top: 84px;
                right: 335px;
                width: 140px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_dias_fin_fondo_input{
                position:absolute;
                top: 84px;
                right: 265px;
                width: 66px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_numero_participantes_titulo{
                position:absolute;
                top: 48px;
                right: 95px;
                width: 170px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_numero_participantes_input{
                position:absolute;
                top: 48px;
                right: 10px;
                width: 78px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_fecha_ultimo_movimiento_titulo{
                position:absolute;
                top: 66px;
                right: 95px;
                width: 170px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_fecha_ultimo_movimiento_input{
                position:absolute;
                top: 66px;
                right: 10px;
                width: 78px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_solicitudes_titulo{
                position:absolute;
                top: 84px;
                right: 95px;
                width: 170px;
                height: 18px; 
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_solicitudes_input{
                position:absolute;
                top: 84px;
                right: 10px;
                width: 78px;
                height: 18px; 
                text-align: left;
            }

            #datos_encabezado_saldo_total_titulo{
                position:absolute;
                top: 102px;
                right: 95px;
                width: 120px;
                height: 30px;
                font-size : 16px;
                font-weight: bold; 
                text-align: right;
            }

            #datos_encabezado_saldo_total_input{
                position:absolute;
                top: 104px;
                right: 0px;
                width: 88px;
                height: 18px; 
                text-align: left;
            }

            #menu_user_logout{
                position:absolute;
                top: 0px;
                right: 5%;
                width: 400px;
                height: 50px; 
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
                color: #0140A5;
                font-size : 13px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                display: block; 
                padding: 5px 5px; 
                margin-bottom: -1px; 
                float: left;
            }

            #menu_user_logout a:hover{
                color: #FFF;
                font-size : 13px;
                font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
                display: block; 
                padding: 5px 5px; 
                margin-bottom: -1px; 
                border:1px solid #202C44; 
                -webkit-border-radius: 1px; 
                -moz-border-radius: 1px;border-radius: 1px;
                text-shadow: -1px -1px 0 rgba(0,0,0,0.3); 
                background-color: #202C44; background-image: -webkit-gradient(linear, left top, left bottom, from(#202C44), to(#506895));
                background-image: -webkit-linear-gradient(top, #202C44, #506895);
                background-image: -moz-linear-gradient(top, #202C44, #506895);
                background-image: -ms-linear-gradient(top, #202C44, #506895);
                background-image: -o-linear-gradient(top, #202C44, #506895);
                background-image: linear-gradient(to bottom, #202C44, #506895);filter:progid:DXImageTransform.Microsoft.gradient(GradientType=0,startColorstr=#202C44, endColorstr=#506895);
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
