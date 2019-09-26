<%-- 
    Archivo   : actualizaControlInformacionCSV
    Creado el : 17/09/2012, 12:08:02 PM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*,sis.obj.*,sis.dat.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	boolean archivoRepetido = false;
	Vector nombresArchivos = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().traerNombresArchivos(objUsuario.getIdUsuario(),objGrupo.getIdGrupo());

	String mensajeArchivo = "Falta especificar el nombre del archivo.";
	String rutaArchivosAportaciones = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosAportaciones");
	MultipartRequest multi = new MultipartRequest(request,rutaArchivosAportaciones,10 * 1024 * 1024, "ISO-8859-1");

	//String fechaActualizacion	= multi.getParameter("fechaActualizacion");
        String opcion                   = request.getParameter("tipo"); //Opción elegida
	File archivoActualizacion	= multi.getFile("archivo");
        boolean opcionValida = false;
        if(opcion.equals("1-1") || opcion.equals("1-2") || opcion.equals("1-3") || opcion.equals("2-1") || opcion.equals("2-2") || opcion.equals("2-3") || opcion.equals("3-1") || opcion.equals("3-2") || opcion.equals("3-3") || opcion.equals("4-1") || opcion.equals("4-2") || opcion.equals("4-3")) {
            opcionValida = true;
        }
        if(!opcionValida) {
            mensajeArchivo += "\nOpción Inválida";
        }
	if(!(archivoActualizacion==null) && opcionValida){

	boolean hayErrores = true;
        boolean hayErrores2 = true;
        boolean existe = false;
	String nombreArchivo = "";
	String nombreArchivoAux = "";
	String erroresNumeroCampos = "";
        String erroresModificaCampos = "";
	String mensaje = "";

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");

        Vector elementosArchivo = new Vector();

	if(archivoActualizacion != null && objGrupo !=null)
    {
		nombreArchivo = new String(archivoActualizacion.getAbsolutePath().getBytes("ISO-8859-1"));

		nombreArchivoAux = new String(archivoActualizacion.getName().getBytes("ISO-8859-1"));

        if(nombresArchivos.contains(nombreArchivoAux))
        {
            archivoRepetido = true;
        }

		NegVerificadorAportacion negVerificadorAportacion = new NegVerificadorAportacion();
		erroresNumeroCampos = negVerificadorAportacion.verificarDatosCamposCajasFlexibles(nombreArchivo,objGrupo.getIdGrupo(),plan,opcion);

		if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
			hayErrores = false;
			elementosArchivo = HerramientasArchivo.obtenElementosArchivoCajaFlexible(nombreArchivo, objGrupo.getIdGrupo(),opcion);
                        session.setAttribute("elementosArchivo",elementosArchivo);
                        /*
                        DatAportacionInfonavit datAportacionInfonavit = new DatAportacionInfonavit();
                        for(int i=0;i<elementosArchivo.size();i++){
                            datAportacionInfonavit = (DatAportacionInfonavit) elementosArchivo.get(i);
                            existe = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaClaveParticipante(datAportacionInfonavit.getNumeroDePrestamo(),objGrupo.getIdGrupo());
                            if (existe != true){
                                erroresModificaCampos = erroresModificaCampos + "El Participante con Id Prestamo/Clave '"+datAportacionInfonavit.getNumeroDePrestamo()+"' NO se encuentra almacenado en la Base de Datos.\n";
                            }
                            existe = false;
                        }
                        if(erroresModificaCampos.equals("") || erroresModificaCampos.equals("\n")){
                            hayErrores2 = false;
                            session.setAttribute("Modificados",elementosArchivo);
                            File nuevoArchivo = new File(nombreArchivo);
                            byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
                            ObjArchivo objArchivo = new ObjArchivo(nuevoArchivo.getName(),archivoEnBytes);
                            session.setAttribute("ObjArchivo",objArchivo);
                            nuevoArchivo.delete();
                        }*/
		}
	}
%>
<BR><BR>
<CENTER>
<FORM method="POST" action="actualizaControlInformacionConfirmadoCSV.jsp" name="apo">
<TABLE width="60%" BGCOLOR="#0089CF">
<%if(opcion.equals("1-1")) {%>
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR - Personas Designadas</B></TD></TR>
<%} else if(opcion.equals("2-1")) {%>
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR - Beneficiarios Seguros</B></TD></TR>
<%} else if(opcion.equals("3-1")) {%>
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR - Beneficiarios Por Tipo de Aportación</B></TD></TR>
<%} else if(opcion.equals("4-1")) {%>
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR - Seguros</B></TD></TR>
<%} else if(opcion.equals("1-2")) {%>
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR - Personas Designadas</B></TD></TR>
<%} else if(opcion.equals("2-2")) {%>
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR - Beneficiarios Seguros</B></TD></TR>
<%} else if(opcion.equals("3-2")) {%>
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR - Beneficiarios Por Tipo de Aportación</B></TD></TR>
<%} else if(opcion.equals("4-2")) {%>
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR - Seguros</B></TD></TR>
<%} else if(opcion.equals("1-3")) {%>
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ELIMINAR - Personas Designadas</B></TD></TR>
<%} else if(opcion.equals("2-3")) {%>
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ELIMINAR - Beneficiarios Seguros</B></TD></TR>
<%} else if(opcion.equals("3-3")) {%>
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ELIMINAR - Beneficiarios Por Tipo de Aportación</B></TD></TR>
<%} else if(opcion.equals("4-3")) {%>
                    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ELIMINAR - Seguros</B></TD></TR>
<%}%>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
				<TR>
<!--					<TD CLASS="campo">Fecha</TD>
					<TD><input type="hidden" name="fechaActualizacion" value="< %=fechaActualizacion%>">< %=fechaActualizacion%></TD>-->
				</TR>
				<TR>
					<TD CLASS="campo">Archivo de Actualización</TD>
					<TD><input type="hidden" name="nombreArchivo" value="<%=nombreArchivo%>"><%=new String(archivoActualizacion.getName().getBytes("ISO-8859-1"))%></TD>
					<TD><input type="hidden" name="opcion" value="<%=opcion%>"></TD>
				</TR>
				<%if(hayErrores){%>
				<TR>
					<TD CLASS="campo">errores</TD>
					<TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
				</TR>

                                <%} else {
                                if(elementosArchivo.size()>0){
                                %>
                                    <%
                                    if(opcion.equals("1-1") || opcion.equals("1-3")) { //Personas Designadas - AGREGAR - ELIMINAR%>
                                    <TR>
                                            <TD colspan="3" BGCOLOR="#FFFFFF">
                                                    <BR>
                                                            <CENTER>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                                                                            <TR>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Participante</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Parentesco</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Nombre</TD>
                                                                            </TR>
                                                                            <%
                                                                            for(int i = 0; i < elementosArchivo.size(); i++){
                                                                                    ObjBeneficiario beneficiario = (ObjBeneficiario)elementosArchivo.elementAt(i);
                                                                                    String nombreParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaNombreParticipantePorId(String.valueOf(beneficiario.getIdParticipante()),objGrupo.getIdGrupo(),plan);
                                                                                    if(i==0) {
                                                                            %>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>
                                                                                    <%} else if(beneficiario.getIdCuenta() != ((ObjBeneficiario)elementosArchivo.elementAt(i-1)).getIdCuenta()) {%>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>

                                                                                    <%}%>
                                                                            <TR>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=beneficiario.getDescripcion()%></TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=beneficiario.getNombre()%></TD>
                                                                            </TR>
                                                                            <%}%>
                                                                    </TABLE>
                                                            </CENTER>
                                                            <BR>
                                            </TD>
                                    </TR>
                                    <%} else if(opcion.equals("1-2")) { //Personas Designadas - MODIFICAR%>
                                    <TR>
                                            <TD colspan="4" BGCOLOR="#FFFFFF">
                                                    <BR>
                                                            <CENTER>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                                                                            <TR>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">ANTES</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Participante</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Parentesco</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Nombre</TD>
                                                                            </TR>
                                                                            <%
                                                                            Vector elementosAnteriores = (Vector)elementosArchivo.elementAt(0);
                                                                            for(int i = 0; i < elementosAnteriores.size(); i++){
                                                                                    ObjBeneficiario beneficiario = (ObjBeneficiario)elementosAnteriores.elementAt(i);
                                                                                    String nombreParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaNombreParticipantePorId(String.valueOf(beneficiario.getIdParticipante()),objGrupo.getIdGrupo(),plan);
                                                                                    if(i==0) {
                                                                            %>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>
                                                                                    <%} else if(beneficiario.getIdCuenta() != ((ObjBeneficiario)elementosAnteriores.elementAt(i-1)).getIdCuenta()) {%>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>

                                                                                    <%}%>
                                                                            <TR>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=beneficiario.getDescripcion()%></TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=beneficiario.getNombre()%></TD>
                                                                            </TR>
                                                                            <%}%>
                                                                    </TABLE>
                                                            </CENTER>
                                                            <BR>
                                            </TD>
                                            <TD colspan="4" BGCOLOR="#FFFFFF">
                                                    <BR>
                                                            <CENTER>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                                                                            <TR>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">DESPUÉS</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Participante</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Parentesco</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Nombre</TD>
                                                                            </TR>
                                                                            <%
                                                                            Vector elementosNuevos = (Vector)elementosArchivo.elementAt(1);
                                                                            for(int i = 0; i < elementosNuevos.size(); i++){
                                                                                    ObjBeneficiario beneficiario = (ObjBeneficiario)elementosNuevos.elementAt(i);
                                                                                    String nombreParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaNombreParticipantePorId(String.valueOf(beneficiario.getIdParticipante()),objGrupo.getIdGrupo(),plan);
                                                                                    if(i==0) {
                                                                            %>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>
                                                                                    <%} else if(beneficiario.getIdCuenta() != ((ObjBeneficiario)elementosNuevos.elementAt(i-1)).getIdCuenta()) {%>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>

                                                                                    <%}%>
                                                                            <TR>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=beneficiario.getDescripcion()%></TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=beneficiario.getNombre()%></TD>
                                                                            </TR>
                                                                            <%}%>
                                                                    </TABLE>
                                                            </CENTER>
                                                            <BR>
                                            </TD>
                                    </TR>
                                    <%} else if(opcion.equals("2-1") || opcion.equals("2-3")) { //Beneficiarios Seguros - AGREGAR - ELIMINAR%>
                                    <TR>
                                            <TD colspan="3" BGCOLOR="#FFFFFF">
                                                    <BR>
                                                            <CENTER>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                                                                            <TR>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Participante</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Parentesco</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Nombre</TD>
                                                                            </TR>
                                                                            <%
                                                                            for(int i = 0; i < elementosArchivo.size(); i++){
                                                                                    ObjBeneficiario beneficiario = (ObjBeneficiario)elementosArchivo.elementAt(i);
                                                                                    String nombreParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaNombreParticipantePorId(String.valueOf(beneficiario.getIdParticipante()),objGrupo.getIdGrupo(),plan);
                                                                                    if(i==0) {
                                                                            %>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>
                                                                                    <%} else if(beneficiario.getIdCuenta() != ((ObjBeneficiario)elementosArchivo.elementAt(i-1)).getIdCuenta()) {%>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>

                                                                                    <%}%>
                                                                            <TR>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=beneficiario.getDescripcion()%></TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=beneficiario.getNombre()%></TD>
                                                                            </TR>
                                                                            <%}%>
                                                                    </TABLE>
                                                            </CENTER>
                                                            <BR>
                                            </TD>
                                    </TR>
                                    <%} else if(opcion.equals("2-2")) { //Beneficiarios Seguros - MODIFICAR%>
                                    <TR>
                                            <TD colspan="4" BGCOLOR="#FFFFFF">
                                                    <BR>
                                                            <CENTER>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                                                                            <TR>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">ANTES</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Participante</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Parentesco</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Nombre</TD>
                                                                            </TR>
                                                                            <%
                                                                            Vector elementosAnteriores = (Vector)elementosArchivo.elementAt(0);
                                                                            for(int i = 0; i < elementosAnteriores.size(); i++){
                                                                                    ObjBeneficiario beneficiario = (ObjBeneficiario)elementosAnteriores.elementAt(i);
                                                                                    String nombreParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaNombreParticipantePorId(String.valueOf(beneficiario.getIdParticipante()),objGrupo.getIdGrupo(),plan);
                                                                                    if(i==0) {
                                                                            %>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>
                                                                                    <%} else if(beneficiario.getIdCuenta() != ((ObjBeneficiario)elementosAnteriores.elementAt(i-1)).getIdCuenta()) {%>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>

                                                                                    <%}%>
                                                                            <TR>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=beneficiario.getDescripcion()%></TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=beneficiario.getNombre()%></TD>
                                                                            </TR>
                                                                            <%}%>
                                                                    </TABLE>
                                                            </CENTER>
                                                            <BR>
                                            </TD>
                                            <TD colspan="4" BGCOLOR="#FFFFFF">
                                                    <BR>
                                                            <CENTER>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                                                                            <TR>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">DESPUÉS</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Participante</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Parentesco</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Nombre</TD>
                                                                            </TR>
                                                                            <%
                                                                            Vector elementosNuevos = (Vector)elementosArchivo.elementAt(1);
                                                                            for(int i = 0; i < elementosNuevos.size(); i++){
                                                                                    ObjBeneficiario beneficiario = (ObjBeneficiario)elementosNuevos.elementAt(i);
                                                                                    String nombreParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaNombreParticipantePorId(String.valueOf(beneficiario.getIdParticipante()),objGrupo.getIdGrupo(),plan);
                                                                                    if(i==0) {
                                                                            %>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>
                                                                                    <%} else if(beneficiario.getIdCuenta() != ((ObjBeneficiario)elementosNuevos.elementAt(i-1)).getIdCuenta()) {%>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>

                                                                                    <%}%>
                                                                            <TR>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=beneficiario.getDescripcion()%></TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=beneficiario.getNombre()%></TD>
                                                                            </TR>
                                                                            <%}%>
                                                                    </TABLE>
                                                            </CENTER>
                                                            <BR>
                                            </TD>
                                    </TR>
                                    <%} else if(opcion.equals("3-1") || opcion.equals("3-3")) { //Beneficiarios Por Tipo de Aportación - AGREGAR - ELIMINAR%>
                                    <TR>
                                            <TD colspan="3" BGCOLOR="#FFFFFF">
                                                    <BR>
                                                            <CENTER>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                                                                            <TR>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Participante</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Parentesco</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Nombre</TD>
                                                                            </TR>
                                                                            <%
                                                                            for(int i = 0; i < elementosArchivo.size(); i++){
                                                                                    ObjAportacionesBeneficiario oab = (ObjAportacionesBeneficiario) elementosArchivo.elementAt(i);
                                                                                    String nombreParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaNombreParticipantePorId(String.valueOf(oab.getIdParticipante()),objGrupo.getIdGrupo(),plan);
                                                                                    if(i==0) {
                                                                            %>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>
                                                                                    <%} else if(oab.getIdCuenta() != ((ObjAportacionesBeneficiario)elementosArchivo.elementAt(i-1)).getIdCuenta()) {%>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>

                                                                                    <%}%>
                                                                            <TR>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=oab.getDescripcion()%></TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=oab.getNombre()%></TD>
                                                                            </TR>
                                                                            <%}%>
                                                                    </TABLE>
                                                            </CENTER>
                                                            <BR>
                                            </TD>
                                    </TR>
                                    <%} else if(opcion.equals("3-2")) { //Beneficiarios Por Tipo de Aportación - MODIFICAR%>
                                    <TR>
                                            <TD colspan="4" BGCOLOR="#FFFFFF">
                                                    <BR>
                                                            <CENTER>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                                                                            <TR>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">ANTES</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Participante</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Parentesco</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Nombre</TD>
                                                                            </TR>
                                                                            <%
                                                                            Vector elementosAnteriores = (Vector)elementosArchivo.elementAt(0);
                                                                            for(int i = 0; i < elementosAnteriores.size(); i++){
                                                                                    ObjAportacionesBeneficiario oab = (ObjAportacionesBeneficiario) elementosAnteriores.elementAt(i);
                                                                                    String nombreParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaNombreParticipantePorId(String.valueOf(oab.getIdParticipante()),objGrupo.getIdGrupo(),plan);
                                                                                    if(i==0) {
                                                                            %>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>
                                                                                    <%} else if(oab.getIdCuenta() != ((ObjAportacionesBeneficiario)elementosAnteriores.elementAt(i-1)).getIdCuenta()) {%>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>

                                                                                    <%}%>
                                                                            <TR>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=oab.getDescripcion()%></TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=oab.getNombre()%></TD>
                                                                            </TR>
                                                                            <%}%>
                                                                    </TABLE>
                                                            </CENTER>
                                                            <BR>
                                            </TD>
                                            <TD colspan="4" BGCOLOR="#FFFFFF">
                                                    <BR>
                                                            <CENTER>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                                                                            <TR>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">DESPUÉS</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Participante</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Parentesco</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Nombre</TD>
                                                                            </TR>
                                                                            <%
                                                                            Vector elementosNuevos = (Vector)elementosArchivo.elementAt(1);
                                                                            for(int i = 0; i < elementosNuevos.size(); i++){
                                                                                    ObjAportacionesBeneficiario oab = (ObjAportacionesBeneficiario) elementosNuevos.elementAt(i);
                                                                                    String nombreParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaNombreParticipantePorId(String.valueOf(oab.getIdParticipante()),objGrupo.getIdGrupo(),plan);
                                                                                    if(i==0) {
                                                                            %>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>
                                                                                    <%} else if(oab.getIdCuenta() != ((ObjAportacionesBeneficiario)elementosNuevos.elementAt(i-1)).getIdCuenta()) {%>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>

                                                                                    <%}%>
                                                                            <TR>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=oab.getDescripcion()%></TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=oab.getNombre()%></TD>
                                                                            </TR>
                                                                            <%}%>
                                                                    </TABLE>
                                                            </CENTER>
                                                            <BR>
                                            </TD>
                                    </TR>
                                    <%} else if(opcion.equals("4-1") || opcion.equals("4-3")) { //Seguros - AGREGAR - ELIMINAR%>
                                    <TR>
                                            <TD colspan="2" BGCOLOR="#FFFFFF">
                                                    <BR>
                                                            <CENTER>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                                                                            <TR>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Participante</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Poliza</TD>
                                                                            </TR>
                                                                            <%
                                                                            for(int i = 0; i < elementosArchivo.size(); i++){
                                                                                    ObjSeguro objSeguro = (ObjSeguro)elementosArchivo.elementAt(i);
                                                                                    String nombreParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaNombreParticipantePorId(String.valueOf(objSeguro.getIdParticipante()),objGrupo.getIdGrupo(),plan);
                                                                                    if(i==0) {
                                                                            %>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>
                                                                                    <%} else if(objSeguro.getIdCuenta() != ((ObjSeguro)elementosArchivo.elementAt(i-1)).getIdCuenta()) {%>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>

                                                                                    <%}%>
                                                                            <TR>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=objSeguro.getNumeroPoliza()%></TD>
                                                                            </TR>
                                                                            <%}%>
                                                                    </TABLE>
                                                            </CENTER>
                                                            <BR>
                                            </TD>
                                    </TR>
                                    <%} else if(opcion.equals("4-2")) { //Seguros - MODIFICAR%>
                                    <TR>
                                            <TD colspan="4" BGCOLOR="#FFFFFF">
                                                    <BR>
                                                            <CENTER>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                                                                            <TR>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">ANTES</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Participante</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Número de Póliza</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Aseguradora</TD>
                                                                            </TR>
                                                                            <%
                                                                            Vector elementosAnteriores = (Vector)elementosArchivo.elementAt(0);
                                                                            for(int i = 0; i < elementosAnteriores.size(); i++){
                                                                                    ObjSeguro objSeguro = (ObjSeguro)elementosAnteriores.elementAt(i);
                                                                                    String nombreParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaNombreParticipantePorId(String.valueOf(objSeguro.getIdParticipante()),objGrupo.getIdGrupo(),plan);
                                                                                    if(i==0) {
                                                                            %>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>
                                                                                    <%} else if(objSeguro.getIdCuenta() != ((ObjSeguro)elementosAnteriores.elementAt(i-1)).getIdCuenta()) {%>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>

                                                                                    <%}%>
                                                                            <TR>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=objSeguro.getNumeroPoliza()%></TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=objSeguro.getAseguradora()%></TD>
                                                                            </TR>
                                                                            <%}%>
                                                                    </TABLE>
                                                            </CENTER>
                                                            <BR>
                                            </TD>
                                            <TD colspan="4" BGCOLOR="#FFFFFF">
                                                    <BR>
                                                            <CENTER>
                                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
                                                                            <TR>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">DESPUÉS</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Participante</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Número de Póliza</TD>
                                                                                    <TD BGCOLOR="#0089CF" class="Subseccion">Aseguradora</TD>
                                                                            </TR>
                                                                            <%
                                                                            Vector elementosNuevos = (Vector)elementosArchivo.elementAt(1);
                                                                            for(int i = 0; i < elementosNuevos.size(); i++){
                                                                                    ObjSeguro objSeguro = (ObjSeguro)elementosNuevos.elementAt(i);
                                                                                    String nombreParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaNombreParticipantePorId(String.valueOf(objSeguro.getIdParticipante()),objGrupo.getIdGrupo(),plan);
                                                                                    if(i==0) {
                                                                            %>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>
                                                                                    <%} else if(objSeguro.getIdCuenta() != ((ObjSeguro)elementosNuevos.elementAt(i-1)).getIdCuenta()) {%>
                                                                                        <TR>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista"><%=nombreParticipante%></TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                                <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                        </TR>

                                                                                    <%}%>
                                                                            <TR>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista">&nbsp;</TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=objSeguro.getNumeroPoliza()%></TD>
                                                                                    <TD BGCOLOR="#C9E0ED" class="lista"><%=objSeguro.getAseguradora()%></TD>
                                                                            </TR>
                                                                            <%}%>
                                                                    </TABLE>
                                                            </CENTER>
                                                            <BR>
                                            </TD>
                                    </TR>
                                    <%}
                                }%>

			<TR>
					<TD colspan="2">&nbsp;</TD>
			</TR>
			<TR>
                                <td colspan="2"><A HREF="javascript:document.apo.submit();"><img id="botonActualizar" name="botonActualizar" src="../imagenes/botonActualizar.gif" border="0" alt=""/></A></td>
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
<%}else{%>
<jsp:forward page="../operacionCajaFlexible/actualizaCajaFlexibleCSV.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
