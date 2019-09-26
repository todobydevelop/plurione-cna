<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.mbd.*,sis.ejb.*" session="true" %>

<%
try{
new sis.ejb.AccesoEJB().inicializaEjbParametros().nuevosParametrosB();
new sis.ejb.AccesoEJB().inicializaEjbParametros().nuevosParametros2B();
}catch(Exception e){
%>
Los parametros ya estan en la BD
<%
}
%>
Parametros Agregados Correctamente


