<%@page contentType="text/html" pageEncoding="UTF-8" import="sis.mbd.*" session="true"%>
<%
boolean proceso = new sis.ejb.AccesoEJB().inicializaEjbConsultas().cargaInformacionBancos();
%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Informacion Bancos</title>
    </head>
    <body>

<%if(proceso){%>
        <h1>La información ha sido agregada en la BD de forma satisfactoria.</h1>
<%}else{%>
        <h1>Error en la inserción de datos en la BD.</h1>
<%}%>
    </body>
</html>
