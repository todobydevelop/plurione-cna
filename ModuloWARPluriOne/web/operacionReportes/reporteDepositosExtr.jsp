<%@ page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
int idGrupo = Integer.parseInt((String)request.getParameter("idGrupo"));
String fechaIni = request.getParameter("fechaIni");
String fechaFin = request.getParameter("fechaFin");

NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
DecimalFormat df = (DecimalFormat) nf;
df.applyPattern("$###,###,###,##0.00");
double sumaCantidadesDepositadas = 0;
DigitoVerificador digitoVerificador = new DigitoVerificador();
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

String contrato = "0";
contrato += digitoVerificador.completaReferencia((String)parametros.get("7"));
Hashtable resultados = new sis.ejb.AccesoEJB().inicializaEjbFahoAportacionExtr().obtenerFahoAportacionExtrsReporte(contrato,idGrupo,parametros,(String) session.getAttribute("plan"),fechaIni,fechaFin);
Vector listaDepositos = (Vector) resultados.get("listaDepositos");

    StringBuffer url = request.getRequestURL();
    url.delete(url.lastIndexOf("/"),url.length());
    url.delete(url.lastIndexOf("/"),url.length());
    String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);
    
    Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
    ResourceBundle texto 	  = ResourceBundle.getBundle("sis.pro.rutas");
    String dirInterno 			= texto.getString("dirInterno");    

if("XLS".equals(request.getParameter("tipo"))){
    response.setContentType("application/vnd.ms-excel");
    response.setHeader("Content-Disposition","attachment; filename=\"depositosExtraordinarios_"+new java.util.Date().getTime()+".xls\"");
}else{
    response.setContentType("text/html");
%>
<link rel="stylesheet" href="../general.css">
<script src="../popcalendar.js"></script>
<%
}
%>
<BR>
<CENTER>
<form name="reporteDepositosExtr" method="POST" action="reporteDepositosExtr.jsp">
<input type="hidden" name="idGrupo" value="<%=idGrupo%>" />    
<input type="hidden" name="tipo" value="<%=request.getParameter("tipo")%>" />
<%
if("HTML".equals(request.getParameter("tipo"))){
%>
<TABLE width="80%" BGCOLOR="#FFFFFF">
    <TR>
        <TD colspan="4" height="130">
            <IMG src="<%=imagenesurl+"/logos/logoPluri.gif"%>" alt="">
        </TD>
        <TD align="right" ><IMG src=<%=dirInterno + nombresImagenes.get(""+idGrupo)%> alt=""></TD>
    </TR>
</TABLE>
<%}%>
<TABLE width="95%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEPOSITOS REFERENCIADOS</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                <%
                if("HTML".equals(request.getParameter("tipo"))){
                %>
                <p class="lista"  style="text-align:center"> Fecha inicio
                    <INPUT size="10" value="<%=fechaIni%>" name="fechaIni" readonly="readonly" id="fechaIni">
                    <SCRIPT> <!--
                        if (!document.layers) {
                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaIni,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
			}//-->
                    </SCRIPT>
                    Fecha Fin
                    <INPUT size="10" value="<%=fechaFin%>" name="fechaFin" readonly="readonly" id="fechaFin">
                    <SCRIPT> <!--
                        if (!document.layers) {
                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaFin,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
			}//-->
                    </SCRIPT>
                    <input type="image"  src="../imagenes/botonActualizar.gif" name="actualizar" onClick="submit()">
                </p>
                <%}%>
                <TR>
                    <TD width="10%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Fecha de Operaci&oacute;n</TD>
                    <TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Fecha de Liquidaci&oacute;n</TD>
                    <TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Nombre</TD>
                    <TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Contrato</TD>
                    <TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Clave Participante</TD>
                    <TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Importe Aportaci&oacute;n</TD>
                    <TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Folio Orden</TD>
                    <TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Id Referencia</TD>
                    <TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Nombre Caj&oacute;n</TD>
                    <TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Nota</TD>
                    <TD width="8%" align="center" BGCOLOR="#0089CF" CLASS="Subseccion">Comentario Inversi&oacute;n</TD>
		</TR>
		<%
                String color = "";
                for(int i=0; i<listaDepositos.size(); i++){
                    ObjFahoAportacionExtr objFahoAportacionExtr = new ObjFahoAportacionExtr();
                    objFahoAportacionExtr = (ObjFahoAportacionExtr)listaDepositos.elementAt(i);
                    
                    if(i%2==0){
                        color="bgcolor=\"#C9E0ED\"";
                    }else{
                        color="bgcolor=\"#dddddd\"";
                    }
		%>
		<TR>
                    <TD <%=color%> CLASS="lista" align="center"><%=objFahoAportacionExtr.getFOperacion()%></TD>
                    <TD <%=color%> CLASS="lista" align="center"><%=objFahoAportacionExtr.getFLiquidacion()%></TD>
                    <TD <%=color%> CLASS="lista" align="center"><%=objFahoAportacionExtr.getNombre()%></TD>
                    <TD <%=color%> CLASS="lista" align="center"><%=objFahoAportacionExtr.getTxReferencia1()%></TD>
                    <TD <%=color%> CLASS="lista" align="center"><%=objFahoAportacionExtr.getTxReferencia2()%></TD>
                    <TD <%=color%> CLASS="lista" align="center"><%=df.format(objFahoAportacionExtr.getImpAportacion())%></TD>
                    <TD <%=color%> CLASS="lista" align="center"><%=objFahoAportacionExtr.getFolioOrden()%></TD>
                    <TD <%=color%> CLASS="lista" align="center"><%=objFahoAportacionExtr.getIdReferencia()%></TD>
                    <TD <%=color%> CLASS="lista" align="center"><%=objFahoAportacionExtr.getNomCajon()%></TD>
                    <%
                    String nota = "";
                    String comentario = "";
                    
                    if(null!=objFahoAportacionExtr.getTxNota()){
                        nota = objFahoAportacionExtr.getTxNota();
                    %>
                    <%}%>
                    <TD <%=color%> CLASS="lista" align="center"><%=nota%></TD>
                    <%if(null!=objFahoAportacionExtr.getTxComentarioInversion()){
                        comentario = objFahoAportacionExtr.getTxComentarioInversion();
                    %>
                    <%}%>
                    <TD <%=color%> CLASS="lista" align="center"><%=comentario%></TD>
                </TR>
		<%}%>
            </TABLE>
            </CENTER>
            <div align="center"><BR>
        </TD>
    </TR>
</TABLE>
</form>            
</CENTER>