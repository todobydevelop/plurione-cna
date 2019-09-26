<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.mbd.*,sis.ejb.*" session="true" %>

<%
try{
new sis.ejb.AccesoEJB().inicializaEjbParametros().complementarInformacionPlanes();
}catch(Exception e){
%>
Los parametros ya estan en la BD
<%
}
%>
Parametros Agregados Correctamente


