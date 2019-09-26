<%@taglib uri="/WEB-INF/tlds/pd4ml.tld" prefix="pd4ml" %>

<%
if("pdf".equals(request.getParameter("descarga"))){%>
    <pd4ml:transform fileName="pagarePrestamoOrd.pdf" screenWidth="2000" pageFormat="LETTER" pageOrientation="Portrait" pageInsets="50,50,50,50,points" enableImageSplit="false">
    <jsp:include page="pagarePrestamoOrdSource.jsp" flush="true"/>
</pd4ml:transform>
<% }else {%>
        <jsp:forward page="pagarePrestamoOrdSource.jsp" />
<% } %>