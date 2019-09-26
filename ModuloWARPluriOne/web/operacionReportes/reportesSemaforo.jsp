<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<head>
<link rel="stylesheet" href="../general.css">
<%
        sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();

        long fechaSeleccionada = new Date().getTime();
        long fechaSeleccionada2 =fechaSeleccionada;

        String fechaEnCalendario = request.getParameter("fechaSeleccionada");
        String fechaEnCalendario2 = request.getParameter("fechaSeleccionada2");

        if (fechaEnCalendario != null && fechaEnCalendario2 != null) {
            fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
            fechaSeleccionada2 = HerramientasFecha.convierteCadenaALong(fechaEnCalendario2);
        }
        Vector archivosFondos = ebar.traerArchivos(1, 103,fechaSeleccionada,fechaSeleccionada2);
        Vector archivosCajas  = ebar.traerArchivos(1, 104,fechaSeleccionada,fechaSeleccionada2);
        %>
<script src="../popcalendar.js"></script>
</head>
<body>
<title>Reporte de Empresas Activas</title>
<form name="reporteDispersiones" action="reportesSemaforo.jsp" method="POST">
<TABLE width="650" BGCOLOR="#0089CF" ALIGN="center">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;<B>HISTORICO REPORTE SEMAFORO</B></TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <center>
                <table cellspacing="2" cellpadding="1" border="0" width="90%" ALIGN="center">
                        <tr>
                          <td  class="lista" align="center" colspan="2">Inicio:
                            <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada))%>" name="fechaSeleccionada" readonly="readonly" />
                              <script> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDispersiones.fechaSeleccionada,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</script>
                          </td>
                          <td class="lista" align="center">Fin:
                            <input size="10" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada2))%>" name="fechaSeleccionada2" readonly="readonly" />
                              <script> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, reporteDispersiones.fechaSeleccionada2,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</script>
                          </td>
                          <td width="10%" class="texto" align="left"><input type="image" src="../imagenes/botonActualizar.gif" name="actualizar" onclick="submit" /></td>
                        </tr>
                        <tr><td bgcolor="#1369A2" class="Subseccion" align="center" colspan="4">Fondos de Ahorro</td></tr>
                        <tr>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Fecha</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center" colspan="2">Descripción</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Archivo</td>
                        </tr>
                        <%for(int i=0; i<archivosFondos.size(); i++){
                        ObjInformacionBitacora objInformacionBitacora = (ObjInformacionBitacora)archivosFondos.elementAt(i);
                        ObjBitacoraArchivos oba = (ObjBitacoraArchivos)objInformacionBitacora.getBitacoraArchivos();
                        ObjBitacoraDescripcion obd = (ObjBitacoraDescripcion)objInformacionBitacora.getBitacoraDescripcion();
                        %>
                        <tr>
                          <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(obd.getHoraInicioReal()))%></td>
                          <td bgcolor="#C9E0ED" class="lista" align="left" colspan="2"><%=obd.getDescripcion()%></td>
                          <td bgcolor="#C9E0ED" class="lista" align="center"><a href="../operacionReportes/publicarExcel.jsp?identificador=<%=oba.getIdBitacora()%>&nombre=<%=oba.getNombreArchivo()%>">Ver</a></td>
                        </tr>
                        <%}%>
                        <tr><td colspan="4">&nbsp;</td></tr>
                        <tr><td bgcolor="#1369A2" class="Subseccion" align="center" colspan="4">Cajas de Ahorro</td></tr>
                        <tr>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Fecha</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center" colspan="2">Descripción</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Archivo</td>
                        </tr>
                        <%for(int i=0; i<archivosCajas.size(); i++){
                        ObjInformacionBitacora objInformacionBitacora = (ObjInformacionBitacora)archivosCajas.elementAt(i);
                        ObjBitacoraArchivos oba = (ObjBitacoraArchivos)objInformacionBitacora.getBitacoraArchivos();
                        ObjBitacoraDescripcion obd = (ObjBitacoraDescripcion)objInformacionBitacora.getBitacoraDescripcion();
                        %>
                        <tr>
                          <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(obd.getHoraInicioReal()))%></td>
                          <td bgcolor="#C9E0ED" class="lista" align="left" colspan="2"><%=obd.getDescripcion()%></td>
                          <td bgcolor="#C9E0ED" class="lista" align="center"><a href="../operacionReportes/publicarExcel.jsp?identificador=<%=oba.getIdBitacora()%>&nombre=<%=oba.getNombreArchivo()%>">Ver</a></td>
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
</form>
</body>
</html>