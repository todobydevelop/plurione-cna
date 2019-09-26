<%@page import="sis.neg.HerramientasFecha"%>
<%@page import="java.util.Vector"%>
<%@page import="sis.obj.ObjGrupo"%>
<%@page import="java.util.Hashtable"%>
<%@page import="sis.obj.ObjUsuario"%>

<%
response.setHeader("Cache-control", "no-cache");
ObjUsuario objUsuario = null;
String planSess = "";
if(null != (ObjUsuario)session.getAttribute("ObjUsuario")){

    String PatronClasificacion = "";
    String tituloSegmento = "";
    if(null != session.getAttribute("PatronClasificacion")){
        PatronClasificacion = (String)session.getAttribute("PatronClasificacion");
    }
    //System.out.println("Esc: " + PatronClasificacion);

    String parametrosMenu = "";
    String swfACargar = "";
    Hashtable permisos = null;
    Hashtable permisosPlan = null;
    String colorFondoMenuAbajo = "";
    ObjGrupo objGrupo = null;
    String plan="0";
    String esCorporativo = "false";
   
    Hashtable empEnCorporativo = null;
    Vector vecFondos = new Vector();
    Vector vecCajas = new Vector();
    Vector vecPensiones = new Vector();
    Vector vecEducacional = new Vector();
    

    //System.out.println("vecFondos: " + vecFondos.size());
    //System.out.println("vecCajas: " + vecCajas.size());
    //System.out.println("vecPensiones: " + vecPensiones.size());


    try{

        objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");
        
        
        
            if( (request.getParameter("procesoDisp") != null) | (session.getAttribute("procesoDispS") != null) ){
                
                session.setAttribute("passwordCorporativoSess", objUsuario.getPassword());
            
                
            
                if( (request.getParameter("procesoDisp") != null)){
                    session.setAttribute("procesoDispS", "procesoDispS");
                }
            
        permisosPlan = new Hashtable();
        
        try{
            objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")));
        }catch(Exception e){
            objGrupo = (ObjGrupo)session.getAttribute("ObjGrupoSess");
        }
        
        if(null != request.getParameter("plan")){
            planSess = request.getParameter("plan");
        }else{
            planSess = (String)session.getAttribute("PlanSess");
        }
        permisosPlan.put(planSess,planSess);
        
        
        session.setAttribute("permisosPlan", permisosPlan);
	session.setAttribute("ObjGrupo", objGrupo);
        session.setAttribute("ObjGrupoSess", objGrupo);
        session.setAttribute("PlanSess", planSess);
        session.removeAttribute("empEnCorporativo");
        
    }else{
            
    
        if(session.getAttribute("empEnCorporativo") != null){
            
            empEnCorporativo = new sis.ejb.AccesoEJB().inicializaEjbRelacionCorporativos().obtenerEmpresasPorPlan(Integer.parseInt(objUsuario.getNombre()));
            session.setAttribute("empEnCorporativo", empEnCorporativo);
            
            esCorporativo = "true";    
            empEnCorporativo = (Hashtable)session.getAttribute("empEnCorporativo");
            vecFondos = (Vector)empEnCorporativo.get("vecFondos");
            vecCajas = (Vector)empEnCorporativo.get("vecCajas");
            vecPensiones = (Vector)empEnCorporativo.get("vecPensiones");
            vecEducacional = (Vector)empEnCorporativo.get("vecEducacional");
        }
        
        	objGrupo= new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerGrupoParaUsuarioCliente(objUsuario);
        
    }    
        
        
	String datos = "";
	String tipoUsuario = "";

        swfACargar = null == request.getAttribute("swf") ? "../operacion/centroVacio.swf" : (String) request.getAttribute("swf");

	if(objUsuario.getTipo()== 3) tipoUsuario = "" + objUsuario.getNombre().toUpperCase();
	if(objUsuario.getTipo()== 4) tipoUsuario = "" + objUsuario.getNombre().toUpperCase();

	permisos = (Hashtable)(session.getAttribute("permisos"));
	permisosPlan = (Hashtable)(session.getAttribute("permisosPlan"));



        Hashtable parametrosA = null;
	if(null != objGrupo){
            datos = objGrupo.getNombre();
            parametrosA = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

            if(null != session.getAttribute("PatronClasificacion") & (objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION)){
                tituloSegmento = " : " + new sis.ejb.AccesoEJB().inicializaEjbGrupos().obtenerEtiquetaPatronSegmentacion(objGrupo.getIdGrupo(), objUsuario.getIdUsuario());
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
            
            if(((String)parametrosA.get("213")).equals("Si")){
                swfACargar += "&botFormatos=1";
            }
            
            if(((String)parametrosA.get("212")).equals("Si") | ((String)parametrosA.get("248")).equals("Si")){
                swfACargar += "&botDescuentos=1";
            }
            
            if((String)permisos.get("108") != null){
                swfACargar += "&botPrestamos=1";
            }
            
            if((String)permisos.get("109") != null){
                swfACargar += "&botAportacion=1";
                  System.out.println("--ENTRA AL PERMISO DE APORTACION");
            }
            if((String)permisos.get("121") != null){
               swfACargar += "&botDispersion=1";
               System.out.println("--ENTRA AL PERMISO DE DISPERSIÓN");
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
        String usuarioSeg = "No";
               
        if(objUsuario.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION){
            swfACargar +="&usuarioSeg=1";
        }else{
            swfACargar +="&usuarioSeg=0";
        }

        parametrosMenu = "?";

	if(permisosPlan.get("1") != null){ parametrosMenu += "&bot1=1"; plan="1";}
	if(permisosPlan.get("2") != null){ parametrosMenu += "&bot2=2";plan="2"; }
	if(permisosPlan.get("3") != null){ parametrosMenu += "&bot3=3";plan="3"; }
        if(permisosPlan.get("4") != null){ parametrosMenu += "&bot4=4";plan="4"; }
        
parametrosA = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

	String parametroTituloFlash=(String)parametrosA.get("99");
        
        

       parametrosMenu += "&nombreUsuario="+ objUsuario.getNombre() +"&requestTituloFondo="+parametroTituloFlash;
	parametrosMenu += "&nombreEmpresa="+ objGrupo.getNombre()+" "+tituloSegmento+"&numPlan="+plan;
	//Permisos de los clientes
	parametrosMenu += "&permisoUsuarios="+permisos.get("105");
	parametrosMenu += "&permisoPersonales="+permisos.get("106");
        parametrosMenu += "&permisoPrestamos="+permisos.get("108");
        
        
        
        
        /*Los siguientes parámetros se utilizan para que los use la calculadora*/
        parametrosMenu += "&tasa="+(String)parametrosA.get("8");
        parametrosMenu += "&solicitante="+objUsuario.getNombre();
        parametrosMenu += "&fechaFin="+HerramientasFecha.convierteLongACadenaCorta(Long.parseLong((String) parametrosA.get("2")));
    }else{  parametrosMenu = "?";
            parametrosMenu += "&nombreUsuario="+ objUsuario.getNombre();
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
            }if(vecEducacional.size()>0){
                parametrosMenu += "&bot4=4"; plan="4";
                parametrosMenu += "&numPlan4="+plan+"&requestTituloFondo4=Plan Educacional";
            }
    }
        parametrosMenu += "&numCorp="+esCorporativo;
        
    session.setAttribute("parametrosMenu",parametrosMenu);
    colorFondoMenuAbajo = "0140A5";

  }catch(Exception e){
      e.printStackTrace();
      }
%>
<html>
<link rel="stylesheet" href="../general.css">
<head><title>Ahorro institucional Monex</title>
  <link rel="icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
  <link rel="shortcut icon" href="../favicon.ico" type="image/vnd.microsoft.icon" /> 
</head>
<body topmargin="0" bgcolor="#FFFFFF">
<TABLE CELLSPACING="0" CELLPADDING="0" BORDER="0" BGCOLOR="#FFFFFF" WIDTH="100%" HEIGHT="100%">
  <TR>
    <TD HEIGHT="120" valign="top" style="
    width: 100%;
    background-image: url(../barraMenuSuperior.jpg);
    background-size: 2px 189px;
    background-repeat: repeat-x;
">
	<object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="1024" height="192" id="menuArribaCliente" align="middle">
		<param name="allowScriptAccess" value="sameDomain" />
		<param name="movie" value="../clientes/menuArribaCliente.swf<%=parametrosMenu%>&ver=5"/>
		<param name="quality" value="high" />
		<param name="salign" value="l" />
		<param name="bgcolor" value="#FFFFFF" />
		<embed src="../clientes/menuArribaCliente.swf<%=parametrosMenu%>" quality="high" salign="l" bgcolor="#FFFFFF" width="1024" height="192" name="menuArribaCliente" align="middle" allowScriptAccess="sameDomain" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer" />
	</object>
    </TD>
  </TR>
	<TR valign="top">
	  <TD HEIGHT="100%" WIDTH="100%" valign="top" COLSPAN="3">
				<TABLE HEIGHT="100%" WIDTH="100%" CELLSPACING="0" CELLPADDING="0">
					<TR>
						<TD width="190" valign="top">
							<object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="190" height="400" id="<%= swfACargar.substring(0, swfACargar.indexOf(".swf")) %>" align="middle">
								<param name="allowScriptAccess" value="sameDomain"/>
								<param name="movie" value="<%= swfACargar %>"/>
								<param name="quality" value="high"/>
								<param name="bgcolor" value="#ffffff"/>
								<embed
									src="<%= swfACargar %>&ver=1"
									quality="high"
									bgcolor="#ffffff"
									width="190"
									height="400"
									name="<%= swfACargar.substring(0, swfACargar.indexOf(".swf")) %>"
									align="middle"
									allowScriptAccess="sameDomain"
									type="application/x-shockwave-flash"
									pluginspage="http://www.macromedia.com/go/getflashplayer"/>
							</object>
						</TD>
						<TD HEIGHT="100%" valign="top">
						<center>
