<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*,sis.dat.*" session="true" %>
<%
    int idGrupo = Integer.parseInt((String)request.getParameter("idGrupo"));
    int plan = Integer.parseInt((String)request.getParameter("plan"));
    
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");
    Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traeInformacionParticipante(idGrupo,plan);
    
    StringBuffer url = request.getRequestURL();
    url.delete(url.lastIndexOf("/"),url.length());
    url.delete(url.lastIndexOf("/"),url.length());
    String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);
    
    Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
    ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
    String dirInterno 			= texto.getString("dirInterno");    
%>
<link rel="stylesheet" href="../general.css">
<script src="../popcalendar.js" ></script>
<BR><BR>
<CENTER>
<form name="listaParticipantesActualizacion" method="post" action="../operacionPlanEducacional/solicitaActualizacion.jsp">
<TABLE width="80%" BGCOLOR="#FFFFFF">
    <TR>
        <TD colspan="4" height="130">
            <IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>" alt="">
        </TD>
        <TD align="right" ><IMG src=<%=dirInterno + nombresImagenes.get(""+idGrupo)%> alt=""></TD>
    </TR>
</TABLE>
<TABLE width="80%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Información Adicional</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD colspan="5">&nbsp;</TD>
		</TR>
		<TR>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Contrato</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Unidades</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto Contratado</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Año de Maduración</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Beneficiario</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Tipo de plan</TD>
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Fecha de nacimiento</TD>
                </TR>
                <%
                sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
		String color = "";
                for(int i=0; i<participantes.size(); i++){
                    DatInformacionParticipante datInformacionParticipante = (DatInformacionParticipante)participantes.elementAt(i);
                    ObjParticipante objParticipante = new ObjParticipante();
                    objParticipante = epr.buscaParticipante(datInformacionParticipante.getIdParticipante());
                    
                    if(i%2==0){
                        color="bgcolor=\"#C9E0ED\"";
                    }else{
                        color="bgcolor=\"#dddddd\"";
                    }
                %>
            <TR>
                <TD <%=color%> CLASS="lista"><%=objParticipante.getNombre()%></TD>
                <TD <%=color%> align="center" CLASS="lista"><%if(null==datInformacionParticipante.getContrato()){%>             <%}else{%><%=datInformacionParticipante.getContrato()%><%}%>         </TD>
		<TD <%=color%> align="center" CLASS="lista"><%if(null==datInformacionParticipante.getUnidades()){%>             <%}else{%><%=datInformacionParticipante.getUnidades()%><%}%>         </TD>
		<TD <%=color%> align="center" CLASS="lista"><%if(null==datInformacionParticipante.getMontoContratado()){%>      <%}else{%><%=datInformacionParticipante.getMontoContratado()%><%}%>  </TD>
        	<TD <%=color%> align="center" CLASS="lista"><%if(null==datInformacionParticipante.getAnioDeMaduracion()){%>     <%}else{%><%=datInformacionParticipante.getAnioDeMaduracion()%><%}%> </TD>
		<TD <%=color%> align="center" CLASS="lista"><%if(null==datInformacionParticipante.getBeneficiario()){%>         <%}else{%><%=datInformacionParticipante.getBeneficiario()%><%}%>     </TD>
		<TD <%=color%> align="center" CLASS="lista"><%if(null==datInformacionParticipante.getTipoDePlan()){%>           <%}else{%><%=datInformacionParticipante.getTipoDePlan()%><%}%>       </TD>
		<TD <%=color%> align="center" CLASS="lista"><%if(null==datInformacionParticipante.getFechaDeNacimiento()){%>    <%}else{%><%=datInformacionParticipante.getFechaDeNacimiento()%><%}%></TD>
                <%}%>
            </TABLE>
            <CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</form>
</CENTER>