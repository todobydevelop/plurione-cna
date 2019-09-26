<%@taglib uri="/WEB-INF/tlds/pd4ml.tld" prefix="pd4ml" %>
<%@page contentType="text/html" language="java" import="java.util.*" session="true"%>
<pd4ml:transform fileName="reporteSolicitudPrestamo.pdf" screenWidth="800" pageFormat="LETTER" pageOrientation="portrait" pageInsets="50,50,50,50,points" enableImageSplit="false">
<%
String idGrupo = request.getParameter("idGrupo");
String idParticipante = request.getParameter("idParticipante");

String infoPeriodo = request.getParameter("infoPeriodo");
String infoPayments = request.getParameter("infoPayments");
String infoDescuento = request.getParameter("infoDescuento");
String infoAguinaldo = request.getParameter("infoAguinaldo");
String infoFondoAhorro = request.getParameter("infoFondoAhorro");
String vPinfoDescuento = request.getParameter("vPinfoDescuento");
String vPinfoAguinaldo = request.getParameter("vPinfoAguinaldo");
String vPinfoFondoAhorro = request.getParameter("vPinfoFondoAhorro");
String cantidad = request.getParameter("cantidad");
String numeroDePagos = request.getParameter("numeroDePagos");
%>

    <jsp:include page="pagCalculadoraUniversalSource.jsp" flush="false">
        <jsp:param name="idGrupo" value="<%=idGrupo%>" />
        <jsp:param name="idParticipante" value="<%=idParticipante%>" />
        <jsp:param name="infoPeriodo" value="<%=infoPeriodo%>" />
        <jsp:param name="infoPayments" value="<%=infoPayments%>" />
        <jsp:param name="infoDescuento" value="<%=infoDescuento%>" />
        <jsp:param name="infoAguinaldo" value="<%=infoAguinaldo%>" />
        <jsp:param name="infoFondoAhorro" value="<%=infoFondoAhorro%>" />
        <jsp:param name="numeroDePagos" value="<%=numeroDePagos%>" />
        <jsp:param name="vPinfoDescuento" value="<%=vPinfoDescuento%>" />
        <jsp:param name="vPinfoAguinaldo" value="<%=vPinfoAguinaldo%>" />
        <jsp:param name="vPinfoFondoAhorro" value="<%=vPinfoFondoAhorro%>" />
    </jsp:include>
</pd4ml:transform>