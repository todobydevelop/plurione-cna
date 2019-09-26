<%@taglib uri="/WEB-INF/tlds/pd4ml.tld" prefix="pd4ml" %>

<%
if("pdf".equals(request.getParameter("descarga")))
{
    String idGrupo      = request.getParameter("idGrupo");
    String plan         = request.getParameter("plan");
    String fechaActual  = request.getParameter("fechaActual");
    

    String url = "reporteDescuentosTVSource.jsp?idGrupo=" + idGrupo + "&plan="+ plan +"&fechaActual=" + fechaActual + "&descarga=pdf";
    %>
<pd4ml:transform fileName="reporteDescuentosTVSource.pdf" screenWidth="700" pageFormat="A4" pageOrientation="portrait" pageInsets="15,15,15,15,points" enableImageSplit="false">
    <jsp:include page="<%= url %>" flush="true"/>
</pd4ml:transform>
<% }else {%>
        <jsp:forward page="reporteDescuentosTVSource.jsp" />
<% } %>