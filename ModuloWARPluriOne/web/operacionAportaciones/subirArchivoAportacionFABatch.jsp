<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*,sis.obj.*,sis.dat.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
    if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3") || ((String) session.getAttribute("plan")).equals("4")) {
        request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
    }
    if (((String) session.getAttribute("plan")).equals("2")) {
        request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
    }
%>
<%@ include file="../operacion/menu.jsp" %>
<%

    boolean archivoRepetido = false;
    Vector nombresArchivos = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().traerNombresArchivos(objUsuario.getIdUsuario(), objGrupo.getIdGrupo());

    String mensajeArchivo = "Falta especificar el nombre del archivo.";
    String rutaArchivosAportaciones = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosAportaciones");
    MultipartRequest multi = new MultipartRequest(request, rutaArchivosAportaciones, 10 * 1024 * 1024, "ISO-8859-1");

    String fechaAportacion = multi.getParameter("fechaAportacion");

    String tipoArchivo = multi.getParameter("tipoArchivo");
    String tipoArchivoAportacion = multi.getParameter("tipoArchivoAportacion");
    File archivoAportacion = multi.getFile("archivo");
    if (!(archivoAportacion == null)) {

        boolean hayErrores = true;
        String nombreArchivo = "";
        String nombreArchivoAux = "";
        String erroresNumeroCampos = "";
        String mensaje = "";

        NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
        DecimalFormat df = (DecimalFormat) nf;
        df.applyPattern("$###,###,###,##0.00");
        double suma = 0;

        Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

        int numElementos = 0;
        if (archivoAportacion != null && objGrupo != null) {
            nombreArchivo = new String(archivoAportacion.getAbsolutePath().getBytes("ISO-8859-1"));

            nombreArchivoAux = new String(archivoAportacion.getName().getBytes("ISO-8859-1"));

            if (nombresArchivos.contains(nombreArchivoAux)) {
                archivoRepetido = true;
            }
            
            if(tipoArchivoAportacion.equals("1")){
                NegVerificadorAportacionBatch negVerificadorAportacionBatch = new NegVerificadorAportacionBatch();
                erroresNumeroCampos = negVerificadorAportacionBatch.verificaDatosAportacionBatch(nombreArchivo, objGrupo.getIdGrupo(), plan);

                if (erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")) {
                    hayErrores = false;
                    Vector elementosAportacion = HerramientasArchivoBatch.obtenElementosArchivoAportacionFABatch(nombreArchivo);
                    numElementos = elementosAportacion.size();
                    for (int i = 0; i < elementosAportacion.size(); i++) {
                        DatAportacionFABatch datAportacionFABatch = (DatAportacionFABatch) elementosAportacion.elementAt(i);
                        suma += datAportacionFABatch.getAportacionPatrimonial() + datAportacionFABatch.getAportacionMinima() + datAportacionFABatch.getAportacionUniversitaria() + datAportacionFABatch.getAportacionExtraordinaria();
                    }

                    new sis.ejb.AccesoEJB().inicializaEjbAportacion().insertaVerificacionAportacionPorBatch(elementosAportacion, nombreArchivo, objGrupo.getIdGrupo());

                    byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
                    sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 5, 1, objGrupo.getIdGrupo(), 0, suma, " Aportación por batch:" + suma, HerramientasFecha.convierteCadenaCortaALong(fechaAportacion), System.currentTimeMillis(), nombreArchivo, archivoEnBytes, plan);
                }
            } else if(tipoArchivoAportacion.equals("2")){
                NegVerificadorCargaInicialBatch negVerificadorCargaInicialBatch = new NegVerificadorCargaInicialBatch();
                erroresNumeroCampos = negVerificadorCargaInicialBatch.verificaDatosCargaInicialBatch(nombreArchivo, objGrupo.getIdGrupo(), plan);

                if (erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")) {
                    hayErrores = false;
                    Vector elementosCargaInicial = HerramientasArchivoBatch.obtenElementosArchivoCargaInicialFABatch(nombreArchivo);
                    numElementos = elementosCargaInicial.size();
                    for (int i = 0; i < elementosCargaInicial.size(); i++) {
                        DatCargaInicialFABatch datCargaInicialFABatch = (DatCargaInicialFABatch) elementosCargaInicial.elementAt(i);
                        suma += 0;//datCargaInicialFABatch.getAportacionPatrimonial() + datCargaInicialFABatch.getAportacionMinima() + datCargaInicialFABatch.getAportacionUniversitaria() + datCargaInicialFABatch.getAportacionExtraordinaria();
                    }

                    new sis.ejb.AccesoEJB().inicializaEjbAportacion().insertaVerificacionCargaInicialPorBatch(elementosCargaInicial, nombreArchivo, objGrupo.getIdGrupo());

                    byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
                    sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 5, 1, objGrupo.getIdGrupo(), 0, suma, " Aportación por batch:" + suma, HerramientasFecha.convierteCadenaCortaALong(fechaAportacion), System.currentTimeMillis(), nombreArchivo, archivoEnBytes, plan);
                }
            } else if(tipoArchivoAportacion.equals("3")){
                NegVerificadorPagosBatch negVerificadorPagosBatch = new NegVerificadorPagosBatch();
                erroresNumeroCampos = negVerificadorPagosBatch.verificaDatosPagosBatch(nombreArchivo, objGrupo.getIdGrupo(), plan);

                if (erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")) {
                    hayErrores = false;
                    Vector elementosPagos = HerramientasArchivoBatch.obtenElementosArchivoPagosFABatch(nombreArchivo);
                    numElementos = elementosPagos.size();
                    for (int i = 0; i < elementosPagos.size(); i++) {
                        DatPagosFABatch datPagosFABatch = (DatPagosFABatch) elementosPagos.elementAt(i);
                        suma += 0;//datPagosFABatch.getAportacionPatrimonial() + datPagosFABatch.getAportacionMinima() + datPagosFABatch.getAportacionUniversitaria() + datPagosFABatch.getAportacionExtraordinaria();
                    }

                    new sis.ejb.AccesoEJB().inicializaEjbAportacion().insertaVerificacionPagosPorBatch(elementosPagos, nombreArchivo, objGrupo.getIdGrupo());

                    byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
                    sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 5, 1, objGrupo.getIdGrupo(), 0, suma, " Aportación por batch:" + suma, HerramientasFecha.convierteCadenaCortaALong(fechaAportacion), System.currentTimeMillis(), nombreArchivo, archivoEnBytes, plan);
                }
            }
        }
%>
<BR><BR>
<CENTER>
    <FORM method="POST" action="aportacionConfirmadaFABatch.jsp" name="apo">
        <TABLE width="60%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>APORTAR</B></TD></TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                    <TR>
                        <TD CLASS="campo">Fecha</TD>
                        <TD><input type="hidden" name="fechaAportacion" value="<%=fechaAportacion%>"><%=fechaAportacion%></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo">Archivo de Aportación</TD>
                    <input type="hidden" name="tipoArchivo" value="<%=tipoArchivo%>">
                    <TD><input type="hidden" name="nombreArchivo" value="<%=nombreArchivo%>"><%=new String(archivoAportacion.getName().getBytes("ISO-8859-1"))%></TD>
                    </TR>

                    <%if (hayErrores) {%>
                    <TR>
                        <TD CLASS="campo">errores</TD>
                        <TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
                    </TR>
                    <%}else if (archivoRepetido) {%>
                    <TR>
                        <TD class="texto" bgcolor="#FF0000" ><font color="white"><strong>Archivo de aportacion existente</strong></font></TD>
                        <TD colspan="2" align="center"><A HREF="aportacionFAConBatch.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
                    </TR>
                    <%} else {%>

                    <TR>
                        <TD CLASS="campo" colspan="2">Se inició el proceso de aportación en segundo plano con la siguiente información:</TD>
                    </TR>

                    <TR>
                        <TD CLASS="campo">N&uacute;mero de Participantes que aportan</TD>
                        <TD><input type="hidden" name="SumaDeAportaciones" value="<%=numElementos%>"><%=numElementos%></TD>
                    </TR>

                    <TR>
                        <TD CLASS="campo">Suma de Aportaciones</TD>
                        <TD><input type="hidden" name="SumaDeAportaciones" value="<%=suma%>"><%=df.format(suma)%></TD>
                    </TR>
                    <TR>
                        <TD colspan="2">&nbsp;</TD>
                    </TR>

                    <TR>
                        <TD CLASS="campo" colspan="2">Este proceso puede tomar mucho tiempo. Puede seguir con otras actividades mientras se realiza el proceso de aportación.</TD>
                    </TR>
                    <TR>
                        <TD colspan="2">&nbsp;</TD>
                    </TR>
                    <TR>
                        <td colspan="2"><A HREF="../operacionAportaciones/aportacionFAConBatch.jsp"><img id="botonAceptar" name="botonAceptar" src="../imagenes/botonAceptar.gif" border="0" alt=""/></A></td>
                    </TR>
                    <%}%>
                </TABLE>
            </CENTER>
            <BR>
            </TD>
            </TR>
        </TABLE>
    </FORM>
</CENTER>
<%} else {%>
<jsp:forward page="../operacionAportaciones/aportacionFAConBatch.jsp">
    <jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
