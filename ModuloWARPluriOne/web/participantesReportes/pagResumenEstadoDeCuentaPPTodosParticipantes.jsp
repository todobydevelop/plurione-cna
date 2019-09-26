<%-- 
    Document   : pagResumenEstadoDeCuentaPPTodosParticipantes
    Created on : 2/06/2009, 10:21:35 AM
    Author     : Erick
--%>

<%@taglib uri="/WEB-INF/tlds/pd4ml.tld" prefix="pd4ml" %>

<%
if("pdf".equals(request.getParameter("descarga"))){%>
<pd4ml:transform fileName="reporte.pdf" screenWidth="2000" pageFormat="A2" pageOrientation="landscape" pageInsets="100,100,100,100,points" enableImageSplit="false">
    <jsp:include page="pagResumenEstadoDeCuentaPPTodosParticipantesSource.jsp" flush="true"/>
</pd4ml:transform>
<% }else {%>
        <jsp:forward page="pagResumenEstadoDeCuentaPPTodosParticipantesSource.jsp" />
<% } %>