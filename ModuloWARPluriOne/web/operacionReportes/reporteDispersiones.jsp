<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<head>
<link rel="stylesheet" href="../general.css">
<%
	ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
	ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
    if(null!=objGrupo&&null!=objUsuario){
        sis.ejb.EjbBitacoraArchivosRemote ebar = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos();
        sis.ejb.EjbBitacoraDescripcionRemote ebdes = new sis.ejb.AccesoEJB().inicializaEjbBitacoraDescripcion();

        long fechaSeleccionada = new Date().getTime();
        long fechaSeleccionada2 =fechaSeleccionada;

        String fechaEnCalendario = request.getParameter("fechaSeleccionada");
        String fechaEnCalendario2 = request.getParameter("fechaSeleccionada2");

        if (fechaEnCalendario != null && fechaEnCalendario2 != null) {
            fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
            fechaSeleccionada2 = HerramientasFecha.convierteCadenaALong(fechaEnCalendario2);
        }

        Vector archivosDispersion = ebar.traerArchivos(objGrupo.getIdGrupo(), 87,fechaSeleccionada,fechaSeleccionada2);
        Vector archivosTraspasos = ebdes.traerInformacion(objGrupo.getIdGrupo(), 88,fechaSeleccionada,fechaSeleccionada2);
        %>
<script src="../popcalendar.js"></script>
</head>
<body>
<title>Reporte de Dispersiones/Traspasos</title>
<form name="reporteDispersiones" action="reporteDispersiones.jsp" method="POST">
<TABLE width="650" BGCOLOR="#0089CF" ALIGN="center">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;<B>REPORTE DE DISPERSIONES/TRASPASOS</B></TD>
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
                        <tr><td bgcolor="#1369A2" class="Subseccion" align="center" colspan="5">Dispersiones</td></tr>
                        <tr>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Fecha</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Folio/Descripción</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center" width="130">Monto</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Archivo</td>
                        </tr>
                        <%for(int i=0; i<archivosDispersion.size(); i++){
                        ObjInformacionBitacora objInformacionBitacora = (ObjInformacionBitacora)archivosDispersion.elementAt(i);
                        ObjBitacoraArchivos oba = (ObjBitacoraArchivos)objInformacionBitacora.getBitacoraArchivos();
                        ObjBitacoraDescripcion obd = (ObjBitacoraDescripcion)objInformacionBitacora.getBitacoraDescripcion();
                        %>
                        <tr>
                          <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(obd.getHoraInicioReal()))%></td>
                          <td bgcolor="#C9E0ED" class="lista" align="left"><%=obd.getDescripcion()%></td>
                          <td bgcolor="#C9E0ED" class="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(obd.getMonto())%></td>
                          <td bgcolor="#C9E0ED" class="lista" align="center"><a href="../clientesReportes/publicarExcel.jsp?identificador=<%=oba.getIdBitacora()%>">Ver</a></td>
                        </tr>
                        <%}%>
                        <tr><td colspan="4">&nbsp;</td></tr>
                        <tr><td bgcolor="#1369A2" class="Subseccion" align="center" colspan="5">Traspasos</td></tr>
                        <tr>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Fecha</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Folio/Descripción</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center" width="130">Monto</td>
                          <td bgcolor="#1369A2" class="Subseccion" align="center">Detalle</td>
                        </tr>
                        <%for(int i=0; i<archivosTraspasos.size(); i++){
                        ObjInformacionBitacora objInformacionBitacora = (ObjInformacionBitacora)archivosTraspasos.elementAt(i);
                        ObjBitacoraDescripcion obd = (ObjBitacoraDescripcion)objInformacionBitacora.getBitacoraDescripcion();
                        StringTokenizer descripcion = new StringTokenizer(obd.getDescripcion(),"<");

                        %>
                        <tr>
                          <td bgcolor="#C9E0ED" class="lista" align="center"><%=HerramientasFecha.fechaDiaMesAnio(new Date(obd.getHoraInicioReal()))%></td>
                          <td bgcolor="#C9E0ED" class="lista" align="left"><%=descripcion.nextToken()%></td>
                          <td bgcolor="#C9E0ED" class="lista" align="right"><%=sis.neg.HerramientasFormato.formatoNumero(obd.getMonto())%></td>
                          <td bgcolor="#C9E0ED" class="lista" align="center"><A CLASS="lista" HREF="#" onclick="javascript:window.open('../operacionReportes/reporteDispersionesTraspaso.jsp?idBitacora=<%=obd.getIdBitacora()%>&idGrupo=<%=objGrupo.getIdGrupo()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=yes, width=700, height=250 , left=10,top=10'); return false;">Ver</A></td>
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