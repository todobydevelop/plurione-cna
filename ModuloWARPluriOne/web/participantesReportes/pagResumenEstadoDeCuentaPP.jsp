<%@taglib uri="/WEB-INF/tlds/pd4ml.tld" prefix="pd4ml" %>

<%
if("pdf".equals(request.getParameter("descarga")))
{
    String idParticipante = request.getParameter("idParticipante");
    String idUsuario      = request.getParameter("idUsuario");
    String fecha          = request.getParameter("fechaSeleccionada");

    String url = "pagResumenEstadoDeCuentaPPSource.jsp?idParticipante=" + idParticipante + "&idUsuario="+ idUsuario +"&fechaSeleccionada=" + fecha;
    %>
<pd4ml:transform fileName="reporte.pdf" screenWidth="2000" pageFormat="A2" pageOrientation="landscape" pageInsets="100,100,100,100,points" enableImageSplit="false">
    <jsp:include page="<%= url %>" flush="true"/>
</pd4ml:transform>
<% }else {%>
        <jsp:forward page="pagResumenEstadoDeCuentaPPSource.jsp" />
<% } %>
