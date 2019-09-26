<%@page contentType="text/html;charset=UTF-8" import="sis.obj.*,sis.neg.*,java.util.*,sis.dat.*,java.text.*" session="true" %>
<%@page import="org.apache.log4j.Logger"%>
<%
    Logger log = Logger.getLogger("pagareEY");
    
    String porNomina = request.getParameter("porNomina");
    String porLiquidacion = request.getParameter("porLiquidacion");
    
    if(porNomina.equals("undefined")) porNomina = "0";
    if(porLiquidacion.equals("undefined")) porLiquidacion = "0";
    
    int idParticipante = Integer.parseInt((String)request.getParameter("idParticipante"));
    int numeroDePagos               = Integer.parseInt((String)request.getParameter("numeroDePagos"));
   
    String pagare = new NegInformacionMailConLog().generaPagareEY(porNomina, porLiquidacion,idParticipante,numeroDePagos);
    out.print(pagare);

    log.info("Se accedio a generar pagare idParticipante: " + idParticipante + " - numeroDePagos: " + numeroDePagos + " - porNomina :" + porNomina + " - porLiquidacion: " + porLiquidacion);
%>