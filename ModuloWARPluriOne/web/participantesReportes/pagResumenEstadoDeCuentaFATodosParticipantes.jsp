<%@taglib uri="/WEB-INF/tlds/pd4ml.tld" prefix="pd4ml" %>

<%
if("pdf".equals(request.getParameter("descarga"))){%>
<pd4ml:transform fileName="reporte.pdf" screenWidth="2000" pageFormat="A4" pageOrientation="landscape" pageInsets="100,100,100,100,points" enableImageSplit="false">
    <jsp:include page="pagResumenEstadoDeCuentaFATodosParticipantesSource.jsp" flush="true"/>
</pd4ml:transform>
<%}else if("zip".equals(request.getParameter("descarga"))){%>
        <jsp:forward page="pagResumenEstadoDeCuentaFATodosParticipantesZIP.jsp" />
<% }else {%>
        <jsp:forward page="pagResumenEstadoDeCuentaFATodosParticipantesSource.jsp" />
<% } %>