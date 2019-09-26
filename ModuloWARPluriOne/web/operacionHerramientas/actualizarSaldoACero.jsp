<%@page contentType="text/html" import="sis.neg.*,java.util.*" session="false"%>
<%
new sis.ejb.AccesoEJB().inicializaEjbMovimientos().actualizarSaldoACero();

%>
Información actualizada