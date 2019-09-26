<%@page contentType="text/html" session="true" %>
<%
//session.invalidate();
session.removeAttribute("plan");
session.removeAttribute("DatMenuOperaciones");
%>

<!--DESHABILITAR MONEX-->

<!--HABILITAR MONEX-->

<jsp:forward page="/BorraSesion"></jsp:forward>

