<%@page contentType="text/html" import="sis.mbd.*,java.util.*" session="false"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">
<%
int valor = Integer.parseInt(request.getParameter("valor"));
boolean actualizar = new sis.ejb.AccesoEJB().inicializaEjbIndices().actualizarIndice(0,999,valor);
if(actualizar){%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Indice desfase de horas sistema PluriOne</title>
    </head>
    <form name="ind" action="obtenerIndice.jsp" method="POST">
    <body>
        <h1>El valor se actualizo correctamente a  : <%=valor%></h1>
        <h1><input type="button" name="Regresar" value="Regresar" title="Regresar" onclick="submit()" </h1>
    </body>
    </form>
</html>
<%}else{%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Indice desfase de horas sistema PluriOne</title>
    </head>
    <body>
        <h1>Hubo un error al actualizar el indice, intentar nuevamente...</h1>
    </body>
</html>
<%}%>