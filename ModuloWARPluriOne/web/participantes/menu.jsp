<%
ObjParticipante objParticipante = (ObjParticipante)session.getAttribute("ObjParticipante");

if(request.getParameter("idParticipante") != null){
    objParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(Integer.parseInt((String)request.getParameter("idParticipante")));
    session.setAttribute("ObjParticipante", objParticipante);
}

if(objParticipante != null){

	Hashtable permisosPlan =  (Hashtable)session.getAttribute("permisosPlan");
	Vector mensajes1 = new Vector();
	String swfACargar = request.getAttribute("swf") == null ? "../operacion/centroVacio.swf" : (String) request.getAttribute("swf");

        sis.ejb.EjbParametrosRemote eparamTemp = new sis.ejb.AccesoEJB().inicializaEjbParametros();
        
	Hashtable parametrosA = eparamTemp.obtenerParametrosDeGrupo(objParticipante.getIdGrupo());
	if(swfACargar.equals("menuCajadeAhorroParticipante.swf") | swfACargar.equals("centroVacio.swf") | swfACargar.equals("../operacion/centroVacio.swf") | swfACargar.equals("menuFondodeAhorroParticipante.swf")){
		swfACargar +="?pubc="+((String)parametrosA.get("78"));
	}else{
		swfACargar +="&pubc="+((String)parametrosA.get("78"));
	}

	String parametrosMenu = "?";
    
        String plan1 = "false";
        String plan2 = "false";
        String plan3 = "false";
        String plan4 = "false";

        String idParticipante1Temp = "";
        String idParticipante2Temp = "";
        String idParticipante3Temp = "";
        String idParticipante4Temp = "";

        String textTit1 = "";
        String textTit2 = "";
        String textTit3 = "";
        String textTit4 = "";

        sis.ejb.EjbParticipantesRemote eprTemp = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

    String idParticipanteB = "" + objParticipante.getIdParticipante();
    if(permisosPlan.get("1") != null){
        plan1 = "true";
        idParticipante1Temp = (String)permisosPlan.get("1");
        textTit1 = eparamTemp.obtenParametroComercial((eprTemp.buscaParticipante(Integer.parseInt(idParticipante1Temp))).getIdGrupo(),99);
    }
    if(permisosPlan.get("2") != null){
        plan2 = "true";
        idParticipante2Temp = (String)permisosPlan.get("2");
        textTit2 = eparamTemp.obtenParametroComercial((eprTemp.buscaParticipante(Integer.parseInt(idParticipante2Temp))).getIdGrupo(),99);
    }
    if(permisosPlan.get("3") != null){
        plan3 = "true";
        idParticipante3Temp = (String)permisosPlan.get("3");
        textTit3 = eparamTemp.obtenParametroComercial((eprTemp.buscaParticipante(Integer.parseInt(idParticipante3Temp))).getIdGrupo(),99);
    }
    if(permisosPlan.get("4") != null){
        plan4 = "true";
        idParticipante4Temp = (String)permisosPlan.get("4");
        textTit4 = eparamTemp.obtenParametroComercial((eprTemp.buscaParticipante(Integer.parseInt(idParticipante4Temp))).getIdGrupo(),99);
    }

	parametrosMenu += "&nombreUsuario="+ objParticipante.getNombre()+"&titulo_fondo="+(String)parametrosA.get("99")+"&numPlan1="+plan1+"&numPlan2="+plan2+"&numPlan3="+plan3+"&numPlan4="+plan4+"&idParticipante1="+idParticipante1Temp+"&idParticipante2="+idParticipante2Temp+"&idParticipante3="+idParticipante3Temp+"&titulo_fondo1="+textTit1+"&titulo_fondo2="+textTit2+"&titulo_fondo3="+textTit3;
	String colorFondoMenuAbajo = "0140A5";
%>

<html>
<link rel="stylesheet" href="../general.css">
<head><title> Sistema</title></head>
<meta HTTP-EQUIV="Pragma" content="no-cache">
<meta HTTP-EQUIV="Expires" content="-1">
<BODY topmargin="0" bgcolor="#FFFFFF">
	<TABLE CELLSPACING="0" CELLPADDING="0" BORDER="0" BGCOLOR="#FFFFFF" WIDTH="100%" HEIGHT="100%">
		<TR valign="top">
			<TD HEIGHT="120" valign="top">
				<div id="dos">
					<object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="1024" height="192" id="menuArribaParticipante" align="middle">
						<param name="allowScriptAccess" value="sameDomain" />
						<param name="movie" value="../participantes/menuArribaParticipante.swf<%=parametrosMenu%>&ver=2"/>
							<param name="quality" value="high" />
							<param name="salign" value="l" />
							<param name="bgcolor" value="#FFFFFF" />
							<embed src="../participantes/menuArribaParticipante.swf<%=parametrosMenu%>" quality="high" salign="l" bgcolor="#FFFFFF" width="1024" height="192" name="menuArribaParticipante" align="middle" allowScriptAccess="sameDomain" type="application/x-shockwave-flash" pluginspage="http://www.macromedia.com/go/getflashplayer" />
					</object>
				</div>
			</TD>
		</TR>
        <TR valign="top">
            <TD valign="top" HEIGHT="100%" WIDTH="100%">
                <TABLE HEIGHT="100%" WIDTH="100%" CELLSPACING="0" CELLPADDING="0" border="0" >
                    <TR valign="top">
                        <TD width="190" valign="top">
                            <object classid="clsid:d27cdb6e-ae6d-11cf-96b8-444553540000" codebase="http://fpdownload.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,0,0" width="190" height="400" id="<%= swfACargar.substring(0, swfACargar.indexOf(".swf")) %>" align="middle">
                                <param name="allowScriptAccess" value="sameDomain"/>
                                <param name="movie" value="<%= swfACargar %>&ver=15"/>
                                <param name="quality" value="high"/>
								<param name="bgcolor" value="#ffffff"/>
								<embed
									src="<%= swfACargar %>"
									quality="high"
									bgcolor="#ffffff"
									width="190"
									height="400"
									name="<%= swfACargar.substring(0, swfACargar.indexOf(".swf")) %>?ver=10"
									align="middle"
									allowScriptAccess="sameDomain"
									type="application/x-shockwave-flash"
									pluginspage="http://www.macromedia.com/go/getflashplayer"/>
                            </object>
                        </TD>
                        <TD HEIGHT="100%" valign="top">
						<center>
</center><BR>
    
