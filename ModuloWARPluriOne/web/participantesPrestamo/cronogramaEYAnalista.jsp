<%@page contentType="text/html;charset=UTF-8" import="sis.obj.*,sis.dat.*,sis.neg.*,java.util.*,java.text.*,java.sql.SQLException,javax.naming.NamingException,java.rmi.RemoteException" session="true" %>
<%
    int idParticipante              = Integer.parseInt((String)request.getParameter("idParticipante"));
    int estatus                     = Integer.parseInt((String)request.getParameter("estatus"));
    int idGrupo                     = Integer.parseInt((String)request.getParameter("idGrupo"));
    int id                          = Integer.parseInt((String)request.getParameter("id"));
    
    try{
    
    ObjInformacionPrestamo objInformacionPrestamo = new sis.ejb.AccesoEJB().inicializaEjbPrestamos().obtenerInfPrestamoPorNominaLiquidacion(idGrupo,idParticipante, estatus, id);
    ObjPrestamoComplemento objPrestamoComplemento = (ObjPrestamoComplemento)objInformacionPrestamo.getObjPrestamoComplemento();
    
    String porNomina                = "" + objPrestamoComplemento.getPorNomina();
    String porLiquidacion           = "" + objPrestamoComplemento.getPorLiquidacion();
    int numeroDePagos               = Integer.parseInt(objInformacionPrestamo.getNumeroDePagos());
    int numeroDePagosQuincenales    = objPrestamoComplemento.getNumPagosNomina();
    String fechaAplicacion          = "" +objInformacionPrestamo.getFecha();
    String fechaSolicitud           = sis.neg.HerramientasFecha.convierteLongACadenaCorta(objPrestamoComplemento.getFecha());

    
    Hashtable parametrosB = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(((ObjParticipante)session.getAttribute("ObjParticipante")).getIdGrupo());
    //Obteniendo las fechas de Mancera de los parámetros
    String fechaInicialMancera = (String)parametrosB.get("268");
    String fechasQuincenalesMancera = (String)parametrosB.get("269");
    ObjFechasMancera objFechasMancera = new ObjFechasMancera();
    objFechasMancera.setFechas(fechaInicialMancera, fechasQuincenalesMancera);
    
    String tablaAmortizacion = new NegInformacionMail().generaCronogramaEY(porNomina, porLiquidacion,idParticipante,numeroDePagos,numeroDePagosQuincenales,fechaAplicacion,fechaSolicitud,objFechasMancera);
    out.print(tablaAmortizacion);
    
    }catch(Exception e){
%>
<BR><BR>
<CENTER>
<TABLE width="80%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Tabla de Amortización</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD colspan="5">&nbsp;</TD>
		</TR>
		<TR>
                    <TD CLASS="texto" align="center">Verificar datos de la solicitud</TD>
                </TR>
            </TABLE>
            <CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>

</CENTER>

<%}%>
