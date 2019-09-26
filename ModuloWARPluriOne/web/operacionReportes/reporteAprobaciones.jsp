<%-- 
    Archivo   : reporteAprobaciones
    Creado el : 9/09/2013, 06:30:05 PM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<head>
<link rel="stylesheet" href="../general.css">
<%
	ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
	ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
    if(null!=objGrupo&&null!=objUsuario){
        sis.ejb.EjbBitacoraDescripcionRemote ebdes = new sis.ejb.AccesoEJB().inicializaEjbBitacoraDescripcion();

        long fechaSeleccionada = new Date().getTime();
        long fechaSeleccionada2 =fechaSeleccionada;

        String fechaEnCalendario = request.getParameter("fechaSeleccionada");
        String fechaEnCalendario2 = request.getParameter("fechaSeleccionada2");

        if (fechaEnCalendario != null && fechaEnCalendario2 != null) {
            fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
            fechaSeleccionada2 = HerramientasFecha.convierteCadenaALong(fechaEnCalendario2);
        }

        Vector aprobaciones = ebdes.traerInformacion(objGrupo.getIdGrupo(), 102, fechaSeleccionada, fechaSeleccionada2);
        %>
<script src="../popcalendar.js"></script>
</head>
<body>
<title>Reporte de Aprobación de Dispersiones</title>
<form name="reporteAprobaciones" action="reporteAprobaciones.jsp" method="POST">
<TABLE width="650" BGCOLOR="#0089CF" ALIGN="center">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTE DE APROBACIÓN DE DISPERSIONES</B></TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <center>
                <table cellspacing="2" cellpadding="1" border="0" width="90%">
                        <tr>
                          <td  class="lista" align="center" colspan="2">Inicio:
                            <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada" readonly="readonly" />
                              <script> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteAprobaciones.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</script>
                          </td>
                          <td class="lista" align="center">Fin:
                            <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>" name="fechaSeleccionada2" readonly="readonly" />
                              <script> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteAprobaciones.fechaSeleccionada2,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</script>
                          </td>
                          <td width="10%" class="texto" align="left"><input type="image" src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit" /></td>
                        </tr>
                        <tr><td bgcolor="#1369A2" class="Subseccion" align="center" colspan="5">Aprobaciones</td></tr>
                        <tr>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Fecha</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Incidentes Aprobados</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center" width="130">Autorizó</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Folio de Dispersión</td>
                        </tr>
                        <%for(int i=0; i<aprobaciones.size(); i++){
                        ObjInformacionBitacora objInformacionBitacora = (ObjInformacionBitacora)aprobaciones.elementAt(i);
                        ObjBitacoraDescripcion obd = (ObjBitacoraDescripcion)objInformacionBitacora.getBitacoraDescripcion();
                        //System.out.println("ID: " + obd.getIdBitacora() );
                        String[] valores = obd.getDescripcion().split(";");
                        %>
                        <tr>
                          <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(obd.getHoraInicioReal()))%></td>
                          <td bgcolor="#C9E0ED" class="lista" align="left"><%=valores[1]%></td> <!--Problemas-->
                          <td bgcolor="#C9E0ED" class="lista" align="center"><%=valores[0]%></td> <!--Nombre de quien autorizó-->
                          <td bgcolor="#C9E0ED" class="lista" align="center"><%=valores[2]%></td> <!--Folio-->
                        </tr>
                        <%}%>
                        <tr>
                          <td colspan="4">&nbsp;</td>
                        </tr>
                </table>
            </center>
        </TD>
    </TR>
</TABLE>
<%}%>
</form>
</body>
</html>