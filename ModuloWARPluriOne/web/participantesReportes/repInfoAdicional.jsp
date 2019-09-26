<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*,sis.dat.*" session="true" %>
<%
    int idParticipante = Integer.parseInt((String)request.getParameter("idParticipante"));
    
    NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
    DecimalFormat df = (DecimalFormat) nf;
    df.applyPattern("$###,###,###,##0.00");
    sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    DatInformacionParticipante datInformacionParticipante = ejbParticipantes.traeInformacionParticipante(idParticipante);
    
    StringBuffer url = request.getRequestURL();
    url.delete(url.lastIndexOf("/"),url.length());
    url.delete(url.lastIndexOf("/"),url.length());
    String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);
    
    Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
    ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
    String dirInterno 			= texto.getString("dirInterno");
    
    ObjParticipante objParticipante = new ObjParticipante();
    

    objParticipante = ejbParticipantes.buscaParticipante(datInformacionParticipante.getIdParticipante());

    if(null!=objParticipante){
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
        <TD align="right" ><IMG src=<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%> alt=""></TD>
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
            <TR>
                <TD bgcolor="#C9E0ED" CLASS="lista"><%=objParticipante.getNombre()%></TD>
                <TD bgcolor="#C9E0ED" align="center" CLASS="lista"><%if(null==datInformacionParticipante.getContrato()){%>             <%}else{%><%=datInformacionParticipante.getContrato()%><%}%>         </TD>
		<TD bgcolor="#C9E0ED" align="center" CLASS="lista"><%if(null==datInformacionParticipante.getUnidades()){%>             <%}else{%><%=datInformacionParticipante.getUnidades()%><%}%>         </TD>
		<TD bgcolor="#C9E0ED" align="center" CLASS="lista"><%if(null==datInformacionParticipante.getMontoContratado()){%>      <%}else{%><%=datInformacionParticipante.getMontoContratado()%><%}%>  </TD>
        	<TD bgcolor="#C9E0ED" align="center" CLASS="lista"><%if(null==datInformacionParticipante.getAnioDeMaduracion()){%>     <%}else{%><%=datInformacionParticipante.getAnioDeMaduracion()%><%}%> </TD>
		<TD bgcolor="#C9E0ED" align="center" CLASS="lista"><%if(null==datInformacionParticipante.getBeneficiario()){%>         <%}else{%><%=datInformacionParticipante.getBeneficiario()%><%}%>     </TD>
		<TD bgcolor="#C9E0ED" align="center" CLASS="lista"><%if(null==datInformacionParticipante.getTipoDePlan()){%>           <%}else{%><%=datInformacionParticipante.getTipoDePlan()%><%}%>       </TD>
		<TD bgcolor="#C9E0ED" align="center" CLASS="lista"><%if(null==datInformacionParticipante.getFechaDeNacimiento()){%>    <%}else{%><%=datInformacionParticipante.getFechaDeNacimiento()%><%}%></TD>
            </TR>    
            </TABLE>
            <CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%}else{%>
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
                    <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center" colspan="5">No se ha registrado información.</TD>
                </TR>
           </TABLE>
            <CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%}%>