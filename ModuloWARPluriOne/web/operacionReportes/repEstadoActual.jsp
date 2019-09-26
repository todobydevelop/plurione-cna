<%@taglib uri="/WEB-INF/tlds/pd4ml.tld" prefix="pd4ml" %>
<%
if("pdf".equals(request.getParameter("descarga"))){%>
<pd4ml:transform fileName="reporteSemaforo.pdf" screenWidth="2000" pageFormat="A2" pageOrientation="landscape" pageInsets="100,100,100,100,points" enableImageSplit="false">
    <jsp:include page="repEstadoActualSource.jsp" flush="true"/>
</pd4ml:transform>
<% }else {%>
        <jsp:forward page="repEstadoActualSource.jsp" />
<% } %>
