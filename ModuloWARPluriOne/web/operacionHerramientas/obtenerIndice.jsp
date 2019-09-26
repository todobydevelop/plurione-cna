<%@page contentType="text/html" import="sis.mbd.*,java.util.*" session="false"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">
<%
int valor = 0;
//String mensaje = "";
//if(request.getParameter("mensaje")!=null) mensaje = request.getParameter("mensaje");
try{
    valor = (int) new sis.ejb.AccesoEJB().inicializaEjbIndices().obtenIndice(0,999) ;
}catch(Exception e){
    e.printStackTrace();
}
%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Indice desfase de horas sistema PluriOne</title>
    </head>
    <form name="indice" method="POST" action="modificarIndice.jsp">
    <body>
        <h1>El desfase actual de horas del sistema para indice Dietz</h1>
        <h1>Valor Actual : <input type="text" name="valor" value="<%=valor%>" maxlength="5"></h1>
        <input type="button" name="Modificar" title="Modificar" onclick="submit()" value="Modificar">
    </body>
    </form>
</html>
