<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
String plan = (String)session.getAttribute("plan");
ObjGrupo objGrupo           = (ObjGrupo)session.getAttribute("ObjGrupo");

%>
<%
NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
DecimalFormat df = (DecimalFormat) nf;
df.applyPattern("$###,###,###,##0.00");

EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
ArrayList informacion = epr.buscaDescuentosDeParticipantes(objGrupo.getIdGrupo());

String etiquetaPatrimonial = "Patrimonial";
String etiquetaOrdinaria = "Ordinaria";
String etiquetaUniversitaria = "Universitaria";
String etiquetaExtraordinaria = "Extraordinaria";
Hashtable parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
if((parametrosEtiquetas.get("1001"))!=null){
    etiquetaPatrimonial = (String)parametrosEtiquetas.get("1001");
}
if((parametrosEtiquetas.get("1002"))!=null){
    etiquetaOrdinaria = (String)parametrosEtiquetas.get("1002");
}
if((parametrosEtiquetas.get("1003"))!=null){
    etiquetaUniversitaria = (String)parametrosEtiquetas.get("1003");
}
if((parametrosEtiquetas.get("1026"))!=null){
    etiquetaExtraordinaria = (String)parametrosEtiquetas.get("1026");
}

    if("xls".equals(request.getParameter("descarga"))){
        response.setContentType("application/vnd.ms-excel");
	response.setHeader("Content-Disposition","attachment; filename=\"descuentosSolicitados.xls\"");
    }else{
	response.setContentType("text/html");
    }

%>
<%if(request.getParameter("descarga") == null){%>
<link rel="stylesheet" href="../general.css">
<%}%>
<BR/><BR/>
<TABLE width="80%" BGCOLOR="#0089CF" align="center">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DESCUENTOS SOLICITADOS</B></TD></TR>
    <%if(informacion.size()>0) {%>
    <FORM action="descuentosSolicitadosConfirmado.jsp" method="post">
    <TR>
        <TD colspan="2" BGCOLOR="#FFFFFF">
            <BR/>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
            <TR>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Clave</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Concepto</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Participante</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descuento Actual</TD>
                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Descuento Solicitado</TD>
            </TR>
            <%for (int i=0; i<informacion.size(); i++){
                DatInformacionParticipante dIP = (DatInformacionParticipante)informacion.get(i);
                String concepto = "";
                double descuentoActual = 0.0;
                if(dIP.getTipoDescuento().equals("52")) {
                    concepto = etiquetaPatrimonial;
                    String valor = epr.buscaInformacionDeParticipante(dIP.getClaveParticipante(), objGrupo.getIdGrupo(), plan, 48); //Descuento Aportación 1
                    descuentoActual = valor.equals("")?0.0:Double.parseDouble(valor);
                } else if(dIP.getTipoDescuento().equals("53")) {
                    concepto = etiquetaOrdinaria;
                    String valor = epr.buscaInformacionDeParticipante(dIP.getClaveParticipante(), objGrupo.getIdGrupo(), plan, 49); //Descuento Aportación 2
                    descuentoActual = valor.equals("")?0.0:Double.parseDouble(valor);
                } else if(dIP.getTipoDescuento().equals("54")) {
                    concepto = etiquetaUniversitaria;
                    String valor = epr.buscaInformacionDeParticipante(dIP.getClaveParticipante(), objGrupo.getIdGrupo(), plan, 50); //Descuento Aportación 3
                    descuentoActual = valor.equals("")?0.0:Double.parseDouble(valor);
                } else if(dIP.getTipoDescuento().equals("55")) {
                    concepto = etiquetaExtraordinaria;
                    String valor = epr.buscaInformacionDeParticipante(dIP.getClaveParticipante(), objGrupo.getIdGrupo(), plan, 51); //Descuento Aportación 4
                    descuentoActual = valor.equals("")?0.0:Double.parseDouble(valor);
                }
                %>
                <TR>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=dIP.getClaveParticipante()%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=concepto%></A></TD>
                    <TD BGCOLOR="#C9E0ED" ><A CLASS="lista" HREF="#"><%=dIP.getNombre()%></A></TD>
                    <TD BGCOLOR="#C9E0ED" align="center" ><A CLASS="lista" HREF="#"><%=df.format(descuentoActual)%></A></TD>
                    <TD BGCOLOR="#C9E0ED" align="center" ><A CLASS="lista" HREF="#"><%=df.format(Double.parseDouble(dIP.getSolicitudDescuentoApo()))%></A></TD>
                </TR>
            <%}%>
            <TR>
                <TD  colspan="5">&nbsp;</TD>
            </TR>
            </TABLE>
            </CENTER>
        </TD>
    </TR>
    </FORM>
    <%} else {%>
    <br/>
    <br/>
    <TR>
        <TD colspan="2" BGCOLOR="#FFFFFF">
            <BR/>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="50%">
            <TR><TD BGCOLOR="#FFFFFF" align="center"><A CLASS="listaMensaje" HREF="#">NO HAY NINGUNA SOLICITUD</A></TD></TR>
            </TABLE>
            </CENTER>
        </TD>
    </TR>
    <br/>
    <br/>
    <%}%>
</TABLE>