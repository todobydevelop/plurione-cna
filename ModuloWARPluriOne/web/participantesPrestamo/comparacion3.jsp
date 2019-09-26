<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>
<%@page import="sis.obj.ObjCronograma"%>
<%@page import="java.util.Vector"%>
<%@page import="java.util.Hashtable"%>
<%
NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
DecimalFormat df = (DecimalFormat) nf;
df.applyPattern("$###,###,###,##0.00");
String porLiquidacionC = request.getParameter("porLiquidacion")==null?"0":request.getParameter("porLiquidacion");
porLiquidacionC = porLiquidacionC.equals("undefined")?"0":porLiquidacionC;
double porLiquidacion = Double.parseDouble(porLiquidacionC);
String porNominaC = request.getParameter("porNomina")==null?"0":request.getParameter("porNomina");
porNominaC = porNominaC.equals("undefined")?"0":porNominaC;
double porNomina = Double.parseDouble(porNominaC);
int numeroDePagos = request.getParameter("numeroDePagos")==null?0:Integer.parseInt(request.getParameter("numeroDePagos"));
int numeroPagosQuincenales = request.getParameter("numeroDePagosQuincenales")==null?0:Integer.parseInt(request.getParameter("numeroDePagosQuincenales"));
double tasaDiaria = request.getParameter("tasaDiaria")==null?0.0:Double.parseDouble(request.getParameter("tasaDiaria"));
int diasPorAnio = request.getParameter("diasPorAnio")==null?0:Integer.parseInt(request.getParameter("diasPorAnio"));
int numeroDias = request.getParameter("numeroDeDias")==null?0:Integer.parseInt(request.getParameter("numeroDeDias"));
double capacidadDePago = request.getParameter("capacidadDePago")==null?0.0:Double.parseDouble(request.getParameter("capacidadDePago"));
String mensaje = "";
try{
Hashtable cronograma = new sis.neg.NegCronograma().obtenerTotalInteresesDePrestamoSegmentado(porLiquidacion,numeroDePagos,porNomina,numeroPagosQuincenales,tasaDiaria,diasPorAnio,numeroDias,0);
Vector periodosCrono = (Vector)cronograma.get("periodosCrono");
ObjCronograma objCronograma = (ObjCronograma)periodosCrono.firstElement();
double pagoVariable = objCronograma.getPagoACapital()+objCronograma.getInteresesDelPeriodo();
if(pagoVariable > capacidadDePago) {
    mensaje = "No se puede solicitar el préstamo, el Pago Quincenal es mayor a su Capacidad de Descuento.";
}
%>
<%=mensaje%>
<%
}catch(Exception e){
    e.printStackTrace();%><p style="font-family:arial;font-size:10px;color:red;">Error</p><%
}%>