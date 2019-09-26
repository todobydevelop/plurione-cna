<%@taglib uri="/WEB-INF/tlds/pd4ml.tld" prefix="pd4ml" %>
<%@page contentType="text/html" language="java" import="java.util.*"%>
<pd4ml:transform fileName="cartaDispersion.pdf" screenWidth="800" pageFormat="LETTER" pageOrientation="portrait" pageInsets="50,50,50,50,points" enableImageSplit="false">
<%

String tipo = request.getParameter("tipo");
String tipoLiq = request.getParameter("tipoLiq");
String visualizacionCarta = request.getParameter("visualizacionCarta");
String numPlan = request.getParameter("plan");

String A = "";
String pag = "";

int idGrupo = Integer.parseInt((String)request.getParameter("idGrupo"));
int idUsuario = Integer.parseInt((String)request.getParameter("idUsuario"));

//Veamos  como llegan los datos
String lista[] =request.getParameterValues("lista");

StringBuffer pasarParametros = new  StringBuffer();

for(int i=0; i<lista.length; i++){
    pasarParametros.append("&lista="+lista[i]);
}
////////////////////////////////////////////////////
String listaNombre[] =request.getParameterValues("nombre");
StringBuffer sbListaNombre = new  StringBuffer();

if(listaNombre !=null){
    for(int i=0; i<listaNombre.length; i++){
        sbListaNombre.append("&nombre="+listaNombre[i]);
    }
}
////////////////////////////////////////////////////
String acumuladoP = request.getParameter("Acumulado");
///////////////////////////
String montoPrestamo[] =request.getParameterValues("montoPrestamo");
StringBuffer sbMontoPrestamo = new  StringBuffer();
if(montoPrestamo !=null){
    for(int i=0; i<montoPrestamo.length; i++){
        sbMontoPrestamo.append("&montoPrestamo="+montoPrestamo[i]);
    }
}
if(visualizacionCarta.equals("0")){
%>
    <jsp:include page="pagCartaDispersionGeneralSource.jsp" flush="true">
       <jsp:param name="tipo" value="<%=tipo%>"/>
       <jsp:param name="tipoLiq" value="<%=tipoLiq%>"/>
       <jsp:param name="idGrupo" value="<%=idGrupo%>"/>
       <jsp:param name="plan" value="<%=numPlan%>" />
    </jsp:include>
<%
}else{%>
    <jsp:include page="pagCartaDispersionGeneralSource2.jsp" flush="true">
       <jsp:param name="tipo" value="<%=tipo%>"/>
       <jsp:param name="tipoLiq" value="<%=tipoLiq%>"/>
       <jsp:param name="idGrupo" value="<%=idGrupo%>"/>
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

String redirigirA = "guardaPDFaBitacora.jsp?comision="+comision+"&tipo="+tipo+"&tipoLiq="+tipoLiq+"&operacion="+operacion+"&plan="+request.getParameter("plan")+"&nombreArchivo="+nombreArchivo+"&guardar=si&folio="+folio+"&contrasenia="+contrasenia+"&descripcion="+descripcion+"&monto="+monto+"&idGrupo="+idGrupo+"&idUsuario="+idUsuario+pasarParametros.toString()+sbListaNombre.toString()+"&Acumulado="+acumuladoP+sbMontoPrestamo.toString();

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