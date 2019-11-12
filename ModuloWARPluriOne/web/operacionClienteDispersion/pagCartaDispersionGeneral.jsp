<%@taglib uri="/WEB-INF/tlds/pd4ml.tld" prefix="pd4ml" %>
<%@page contentType="text/html" language="java" import="java.util.*" session="true"%>
<pd4ml:transform fileName="cartaDispersion.pdf" screenWidth="800" pageFormat="LETTER" pageOrientation="portrait" pageInsets="50,50,50,50,points" enableImageSplit="false">
<%
String tipo = request.getParameter("tipo");
String tipoLiq = request.getParameter("tipoLiq");
String idGrupo = request.getParameter("idGrupo");
String visualizacionCarta = request.getParameter("visualizacionCarta");
String numPlan = request.getParameter("plan");
String A = "";
String pag = "";
if(visualizacionCarta.equals("0")){
%>
    <jsp:include page="pagCartaDispersionGeneralSource.jsp" flush="true">
       <jsp:param name="tipo" value="<%=tipo%>" />
       <jsp:param name="tipoLiq" value="<%=tipoLiq%>" />
       <jsp:param name="plan" value="<%=numPlan%>" />
    </jsp:include>
<%}else{%>
    <jsp:include page="pagCartaDispersionGeneralSourceVisual.jsp" flush="true">
       <jsp:param name="tipo" value="<%=tipo%>" />
       <jsp:param name="tipoLiq" value="<%=tipoLiq%>" />
       <jsp:param name="plan" value="<%=numPlan%>" />
    </jsp:include>
<%}
String folioT = request.getParameter("folio");
pag = "Hoja $[page]/$[total] - Folio:" + folioT;
%>
<%if(request.getParameter("guardar")!=null){

ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
String rutaArchivo = texto.getString("rutaArchivosLiquidaciones");
long fecha = System.currentTimeMillis();
String nombreArchivo = "cartaDispersion"+fecha+".pdf";

String comision=(String)request.getParameter("comision");
String operacion = request.getParameter("operacion");
String folio = request.getParameter("folio");
String contrasenia = request.getParameter("contrasenia");
String descripcion = request.getParameter("descripcion");
String monto = request.getParameter("monto");

String redirigirA = "guardaPDFaBitacora.jsp?comision="+comision+"&tipo="+tipo+"&tipoLiq="+tipoLiq+"&operacion="+operacion+"&idGrupo="+idGrupo+"&plan="+request.getParameter("plan")+"&nombreArchivo="+nombreArchivo+"&guardar=si&folio="+folio+"&contrasenia="+contrasenia+"&descripcion="+descripcion+"&monto="+monto;

%>
    <pd4ml:savefile
    dir="<%=rutaArchivo%>"
    name="<%=nombreArchivo%>"
    redirect="<%=redirigirA%>"
    debug="false"/>
<%}%>
<pd4ml:footer
    pageNumberTemplate="<%=pag%>"
    titleAlignment="left"
    pageNumberAlignment="right"
    color="#000000"
    initialPageNumber="1"
    fontSize="10"
    areaHeight="12"/>
</pd4ml:transform>