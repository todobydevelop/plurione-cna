<%@page contentType="text/html" session="true" %>
<%
//session.invalidate();
session.removeAttribute("plan");
session.removeAttribute("DatMenuOperaciones");
%>

<%
    // Cerrar la sesión
    session.invalidate();
    %>
    <jsp:forward page="../index.html"></jsp:forward>


