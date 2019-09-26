<%--
    Document   : convierteFechas
    Created on : 4/12/2008, 07:15:24 PM
    Author     : Alejandro Ramos
--%>

<%@page contentType="text/html" import="sis.neg.*,java.util.*" session="false"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">
<%
String fechaDDMMYY = "";
String fechaDDMMYY_HR = "";
long fechaLong = 0;

if(null!=request.getParameter("fechaDDMMYY")){
    if (!((request.getParameter("fechaDDMMYY")).equals(""))){
        fechaLong = sis.neg.HerramientasFecha.convierteCadenaALong(request.getParameter("fechaDDMMYY"));
    }
}
if(null!=request.getParameter("fechaLong")){
    if (!((request.getParameter("fechaLong")).equals(""))){
        fechaDDMMYY = sis.neg.HerramientasFecha.convierteLongACadenaCorta(Long.parseLong(request.getParameter("fechaLong")));
        fechaDDMMYY_HR = sis.neg.HerramientasFecha.convierteFechaEspanolConHora(new java.util.Date(Long.parseLong(request.getParameter("fechaLong"))));
    }
}
%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Convierte Fechas</title>
    </head>
    <form name="convierteFechas" action="convierteFechas.jsp" method="get">
    <body>
        <h6>Convierte Fechas</h6>
        <table>
            <tr align="center">
                <td><input type="text" name="fechaDDMMYY" id="fechaDDMMYY"> Fecha DD/MM/YYYY</td>
                <td><input type="text" name="fecha1" id="fecha1" readonly value="<%=fechaLong%>"> Fecha Long</td> &nbsp;<%=sis.neg.HerramientasFecha.obtenInicioDia(fechaLong)%> &nbsp;<%=sis.neg.HerramientasFecha.obtenFinDia(fechaLong)%>
            </tr>
            <tr align="center">
                <td><input type="text" name="fechaLong" id="fechaLong"> Fecha Long</td>
                <td><input type="text" name="fecha2" id="fecha2" readonly value="<%=fechaDDMMYY%>"> Fecha Date</td>
                <td><input type="text" name="fecha3" id="fecha3" readonly value="<%=fechaDDMMYY_HR%>"> Fecha Date HR</td>
            </tr>
            <tr align="center">
                <td colspan="2"><input type="submit" name="enviar" onclick="submit" ></td>
            </tr>
        </table>
    </body>
    </form>
</html>