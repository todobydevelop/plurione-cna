<%-- 
    Archivo   : comparacion
    Creado el : 30/06/2014, 04:50:15 PM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page import="java.util.Vector"%>
<%@page import="java.util.Hashtable"%>
<%
String monto = request.getParameter("monto");
String numeroPagos = request.getParameter("numeroPagos");
String tasaDiaria = request.getParameter("tasaDiara");
String diasPorAnio = request.getParameter("diasPorAnio");
String numeroDias = request.getParameter("numeroDias");
String periodicidad = request.getParameter("periodicidad");
if(periodicidad.equals("Quincenal")) { //Como se están haciendo pagos por mes, entonces...
    numeroPagos = String.valueOf(Integer.parseInt(numeroPagos)*2);
}
try{
Hashtable cronograma = new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamo(Double.parseDouble(monto),Integer.parseInt(numeroPagos),Double.parseDouble(tasaDiaria)/100.0,Integer.parseInt(diasPorAnio),Integer.parseInt(numeroDias),0);
Vector periodosCrono = (Vector)cronograma.get("periodosCrono");
Double intereses = (Double)cronograma.get("totalIntereses");
double totalConIntereses = intereses.doubleValue() + Double.parseDouble(monto);
double descPorMes = (totalConIntereses)/periodosCrono.size();
if(periodicidad.equals("Quincenal")) { //Como se están haciendo pagos por mes, entonces...
    descPorMes *= 2;
}
%>
<%=descPorMes%>
<%
}catch(Exception e){
    e.printStackTrace();%><p style="font-family:arial;font-size:10px;color:red;">error</p><%
}%>