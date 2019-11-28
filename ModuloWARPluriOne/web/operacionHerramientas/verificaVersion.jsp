<%@page contentType="text/html" import="sis.mbd.*,java.util.*" session="false"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
   "http://www.w3.org/TR/html4/loose.dtd">
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Versi&oacute;n PluriOne</title>
    </head>
    <body>
<%

String version = "";
String estatusTabla = "";
String estatusClase = "";
//String verificaReportes = "";
//String verificaIntereses = "";
String verificaParametros = "";

try{
    sis.ejb.EjbBitacoraRemote ejbBitacora = new sis.ejb.AccesoEJB().inicializaEjbBitacora();
    version = ejbBitacora.obtenerVersion();
    
    //verificaReportes = ejbBitacora.obtenerVersionBD();
    //verificaIntereses = ejbBitacora.obtenerVersionIntereses();
    
}catch(Exception e){
    version = "No se encuentra el componente de EJB";
}



//String estatusComponentes = ejbBitacora.verificacionComponentes();



//Agregar parametros comerciales e información de participante
    try {
        sis.ejb.EjbParametrosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParametros();
    //epr.nuevosParametrosB();
        //epr.nuevosParametros2B();
        epr.nuevosParametros3B();
        epr.nuevosParametrosValidaDispersion();

        sis.ejb.EjbParticipantesRemote epa = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
        epa.nuevosTiposInformacionParticipante();
        verificaParametros = "Correcto";
    } catch (Exception e) {
        verificaParametros = "Error: No se actualizaron, verificar logs de l&oacute;gica.";
    }

%>
        <h1>Versi&oacute;n Actual EAR : <%=version%></h1>
        <h1>Versi&oacute;n P&aacute;ginas : 20191128</h1>
        <h1>Actualizaci&oacute;n Par&aacute;metros : <%=verificaParametros%></h1>
    </body>
</html>