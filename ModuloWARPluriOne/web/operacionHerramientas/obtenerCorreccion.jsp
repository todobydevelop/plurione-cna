<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.mbd.*,sis.ejb.*" session="true" %>
<%
int idGrupo         = Integer.parseInt(request.getParameter("idGrupo"));
String plan         = request.getParameter("plan") ;
long fechaLimite    = Long.parseLong((String)request.getParameter("fechaLimite"));
long fechaInicial   = Long.parseLong((String)request.getParameter("fechaInicial"));
int intento         = Integer.parseInt(request.getParameter("intento"));

new sis.ejb.AccesoEJB().inicializaEjbIntereses().recalcularInteresesDePrestamo(idGrupo, plan, "Anual", intento, fechaLimite, fechaInicial);

%>
Termino

