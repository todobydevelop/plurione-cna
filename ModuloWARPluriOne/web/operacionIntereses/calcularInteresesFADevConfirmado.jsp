<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.neg.*,java.util.*,java.text.*"%>
<%
String idGrupo = request.getParameter("idGrupo");
String plan = request.getParameter("plan");
String fecha = request.getParameter("fecha");
String monto = request.getParameter("monto");

 new sis.ejb.AccesoEJB().inicializaEjbIntereses().calcularInteresesFADev(Integer.parseInt(idGrupo),sis.neg.HerramientasFecha.convierteCadenaCortaALongReal(fecha),Double.parseDouble(monto),plan);

%>
<%=idGrupo%><br>
<%=plan%><br>
<%=fecha%><br>
<%=monto%><br>
<a href="javascript:history.go(-1)">Volver</a>