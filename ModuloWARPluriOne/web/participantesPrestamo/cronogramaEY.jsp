<%@page contentType="text/html;charset=UTF-8" import="sis.obj.*,sis.dat.*,sis.neg.*,java.util.*,java.text.*,java.sql.SQLException,javax.naming.NamingException,java.rmi.RemoteException" session="true" %>
<%
     ObjGrupo objGrupo = null;
    int idParticipante              = Integer.parseInt((String)request.getParameter("idParticipante"));
    String porNomina                = request.getParameter("porNomina");
    String porLiquidacion           = request.getParameter("porLiquidacion");
    int numeroDePagos               = Integer.parseInt((String)request.getParameter("numeroDePagos"));
    int numeroDePagosQuincenales    = Integer.parseInt((String)request.getParameter("numeroDePagosQuincenales"));
    String fechaAplicacion          = request.getParameter("fechaAplicacion");
    String fechaSolicitud           = request.getParameter("fechaSolicitud");
    
    if(session.getAttribute("ObjGrupo") != null){
        objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
    }else{
        objGrupo = new sis.ejb.AccesoEJB().inicializaEjbGrupos().buscaGrupo(Integer.parseInt((String)request.getParameter("grupo")));
    }
    
    if(null == fechaSolicitud){
        fechaSolicitud = sis.neg.HerramientasFecha.convierteLongACadenaCorta(new Date().getTime());
    }
     Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    
    //Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
    //Obteniendo las fechas de Mancera de los parámetros
    String fechaInicialMancera = (String)parametrosB.get("268");
    String fechasQuincenalesMancera = (String)parametrosB.get("269");
    ObjFechasMancera objFechasMancera = new ObjFechasMancera();
    objFechasMancera.setFechas(fechaInicialMancera, fechasQuincenalesMancera);
    
    String tablaAmortizacion = new NegInformacionMail().generaCronogramaEY(porNomina, porLiquidacion,idParticipante,numeroDePagos,numeroDePagosQuincenales,fechaAplicacion,fechaSolicitud,objFechasMancera);
    out.print(tablaAmortizacion);
%>
