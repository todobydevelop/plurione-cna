<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*,sis.obj.*,sis.dat.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	ArrayList participantesNuevos =  new ArrayList();
	ArrayList participantesQueNoAportan =  new ArrayList();
	ArrayList reingresos =  new ArrayList();
	ArrayList normales = new ArrayList();
	ArrayList conPrepago = new ArrayList();
	HashMap verificaReingresos = new HashMap();

	boolean archivoRepetido = false;
	ArrayList nombresArchivos = new sis.ejb.AccesoEJB().inicializaEjbBitacoraArchivos().traerNombresArchivosArrayList(objUsuario.getIdUsuario(),objGrupo.getIdGrupo());

	//Inician varibles para Prepagos
	NegPrepagos negPrepagos = new NegPrepagos();
	ArrayList participantesNormal 			= new ArrayList();
	ArrayList participantesExcedido		= new ArrayList();
	ArrayList participantesSinPrestamo 	= new ArrayList();
	//Terminan variables para Prepagos

	String mensajeArchivo = "Falta especificar el nombre del archivo.";
	String rutaArchivosAportaciones = ResourceBundle.getBundle("sis.pro.rutas").getString("rutaArchivosAportaciones");
	MultipartRequest multi = new MultipartRequest(request,rutaArchivosAportaciones,10 * 1024 * 1024, "ISO-8859-1");

	String fechaAportacion	= multi.getParameter("fechaAportacion");
        
        //Validación de que no sea una fecha mayor a la del ultimo calculo de intereses
        //System.out.println("fechaAportacion: " + fechaAportacion);
        String fechaAnteriorIntereses = sis.neg.HerramientasFecha.fechaDiaMesAnio(new Date(new sis.ejb.AccesoEJB().inicializaEjbIntereses().obtenUltimaFechaDeCalculoDeIntereses(objGrupo.getIdGrupo(),plan)));
        //System.out.println("fechaAnteriorIntereses: " + fechaAnteriorIntereses);
        
        //System.out.println("Es: " + sis.neg.HerramientasFecha.calculaDiferenciaDeFechas(sis.neg.HerramientasFecha.convierteCadenaADate(fechaAportacion),sis.neg.HerramientasFecha.convierteCadenaADate(fechaAnteriorIntereses)));
        
        long t1 = System.currentTimeMillis();
	String tipoArchivo		= multi.getParameter("tipoArchivo");
	File archivoAportacion 	= multi.getFile("archivo");
	if(!(archivoAportacion==null)){

	boolean hayErrores = true;
	String nombreArchivo = "";
	String nombreArchivoAux = "";
	String erroresNumeroCampos = "";
	String mensaje = "";

	NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	DecimalFormat df = (DecimalFormat) nf;
	df.applyPattern("$###,###,###,##0.00");
	double sumaAportaciones = 0;
	double sumaPrepagos = 0;

	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        long t2 = System.currentTimeMillis();
        System.out.println("subirArchivoAportacionFABig.jsp -> Carga del archivo: "+(t2-t1)+"ms");
        t1=t2;
	if(archivoAportacion != null && objGrupo !=null)
    {
		nombreArchivo = new String(archivoAportacion.getAbsolutePath().getBytes("ISO-8859-1"));

		nombreArchivoAux = new String(archivoAportacion.getName().getBytes("ISO-8859-1"));

        if(nombresArchivos.contains(nombreArchivoAux))
        {
            archivoRepetido = true;
        }t2 = System.currentTimeMillis();
        System.out.println("subirArchivoAportacionFABig.jsp -> Inicio de la verificación: "+(t2-t1)+"ms");
        t1=t2;

		NegVerificadorAportacion negVerificadorAportacion = new NegVerificadorAportacion();
		erroresNumeroCampos = negVerificadorAportacion.verificarNumeroCampos(nombreArchivo,objGrupo.getIdGrupo(),plan,tipoArchivo);
                
                t2 = System.currentTimeMillis();
        System.out.println("subirArchivoAportacionFABig.jsp -> Verificacion terminada: "+(t2-t1)+"ms");
        t1=t2;

		if(erroresNumeroCampos.equals("") || erroresNumeroCampos.equals("\n")){
			hayErrores = false;
			ArrayList elementosArchivo = HerramientasArchivo.obtenElementosArchivoFAArrayList(nombreArchivo,tipoArchivo);
                        
                        t2 = System.currentTimeMillis();
        System.out.println("subirArchivoAportacionFABig.jsp -> Obteniendo elementos del archivo: "+(t2-t1)+"ms");
        t1=t2;
			ArrayList elementoAportacion = (ArrayList) elementosArchivo.get(0);
			ArrayList elementoClasificacion = (ArrayList) elementosArchivo.get(1);

			for(int i=0; i<elementoAportacion.size(); i++){
				DatAportacionFA datAportacionFA = (DatAportacionFA) elementoAportacion.get(i);
				sumaAportaciones += datAportacionFA.getEmpresa() + datAportacionFA.getEmpleado() + datAportacionFA.getAdicional() + datAportacionFA.getInicial() + datAportacionFA.getExtraordinaria();
			}

			participantesQueNoAportan = new sis.ejb.AccesoEJB().inicializaEjbAportacion().verificarParticipantesFaltantesArrayList(objGrupo.getIdGrupo(),plan,elementoAportacion);
                        t2 = System.currentTimeMillis();
        System.out.println("subirArchivoAportacionFABig.jsp -> Verificando participantes que no aportan: "+(t2-t1)+"ms");
        t1=t2;

            verificaReingresos = new sis.ejb.AccesoEJB().inicializaEjbAportacion().verificarReingresosArrayList(objGrupo.getIdGrupo(),plan,elementosArchivo); //Modificado para incluir todos los datos4 del nuevo layout

            t2 = System.currentTimeMillis();
        System.out.println("subirArchivoAportacionFABig.jsp -> Verificando reingresos: "+(t2-t1)+"ms");
        t1=t2;
			reingresos = (ArrayList)verificaReingresos.get("reingresos");
			normales = (ArrayList)verificaReingresos.get("normales");
			participantesNuevos = (ArrayList)verificaReingresos.get("nuevos");

			//Operacion prepago
			try{
				conPrepago = (ArrayList)verificaReingresos.get("conPrepago");
				Hashtable prepagos = negPrepagos.prepagoPorArchivoAportacionArrayList(objGrupo.getIdGrupo(),conPrepago,plan);
				session.setAttribute("Prepagos",prepagos);
				participantesNormal = (ArrayList)prepagos.get("participantesNormal");
				participantesExcedido = (ArrayList)prepagos.get("participantesExcedido");
				participantesSinPrestamo = (ArrayList)prepagos.get("participantesSinPrestamo");
			}catch(Exception e){
				System.out.println("Prepago con error");
			}
                        
                        t2 = System.currentTimeMillis();
        System.out.println("subirArchivoAportacionFABig.jsp -> Haciendo prepagos: "+(t2-t1)+"ms");
        t1=t2;

			mensaje = "-" + participantesNuevos.size();
			session.setAttribute("Reingresos",reingresos);
			session.setAttribute("Normales",normales);
			session.setAttribute("Nuevos",participantesNuevos);

			File nuevoArchivo = new File(nombreArchivo);
			byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
			ObjArchivo objArchivo = new ObjArchivo(new String(nuevoArchivo.getName().getBytes("ISO-8859-1")), archivoEnBytes);
			session.setAttribute("ObjArchivo",objArchivo);
			nuevoArchivo.delete();
                        
                        t2 = System.currentTimeMillis();
        System.out.println("subirArchivoAportacionFABig.jsp -> Imprimiendo la pagina: "+(t2-t1)+"ms");
        t1=t2;
		}
	}
%>
<BR><BR>
<CENTER>
<FORM method="POST" action="aportacionConfirmadaFABig.jsp" name="apo">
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
				
				<TR>
					<TD CLASS="campo">Actualizar nombres (Tiempo de aportación se incrementa)</TD>
					<TD><input type="checkbox" name="actualizarNombres"></TD>
				</TR>
				<%if(hayErrores){%>
				<TR>
					<TD CLASS="campo">errores</TD>
					<TD><BR><textarea rows="20" cols="100"><%=erroresNumeroCampos%></textarea></TD>
				</TR>
				<%}else{
					if(participantesNuevos.size()>0){
				%>
				<TR>
					<TD colspan="3" BGCOLOR="#FFFFFF">
						<BR>
							<CENTER>
								<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
									<TR>
										<TD BGCOLOR="#0089CF" class="Subseccion">No</TD>
										<TD BGCOLOR="#0089CF" class="Subseccion">Participantes Nuevos</TD>
										<TD BGCOLOR="#0089CF" class="Subseccion">Identificador</TD>
									</TR>
									<%	ArrayList participantesNuevosArchivo = (ArrayList)participantesNuevos.get(0);
                                                                        for(int i = 0; i < participantesNuevosArchivo.size(); i++){
										DatAportacionFA datAportacionFA = (DatAportacionFA)participantesNuevosArchivo.get(i);
									%>
									<TR>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=i+1%></TD>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=datAportacionFA.getNombre()%></TD>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=datAportacionFA.getClave()%></TD>
									</TR>
									<%}%>
								</TABLE>
							</CENTER>
							<BR>
					</TD>
				</TR>
				<%}%>
				<%if(participantesQueNoAportan.size()>0){
					%>
				<TR>
					<TD colspan="3" BGCOLOR="#FFFFFF">
						<BR>
							<CENTER>
								<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
									<TR>
										<TD BGCOLOR="#0089CF" class="Subseccion">No</TD>
										<TD BGCOLOR="#0089CF" class="Subseccion">Participantes que NO aportan</TD>
										<TD BGCOLOR="#0089CF" class="Subseccion">Identificador</TD>
									</TR>
									<%	for(int i = 0; i < participantesQueNoAportan.size(); i++){
										ObjParticipante objParticipante = (ObjParticipante)participantesQueNoAportan.get(i);
									%>
									<TR>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=i+1%></TD>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=objParticipante.getNombre()%></TD>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=objParticipante.getClave()%></TD>
									</TR>
									<%}%>
								</TABLE>
							</CENTER>
							<BR>
					</TD>
				</TR>
				<%}%>
				<%
				if(conPrepago.size()>0){%>
				<TR>
					<TD colspan="3" BGCOLOR="#FFFFFF">
						<BR>
							<CENTER>
								<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%" BGCOLOR="#0089CF">
									<tr>
										<td colspan="4" class="Subseccion" align="center"><b>Participantes con prepago</b></td>
									</tr>
									<TR>
										<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">No</TD>
										<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
										<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
										<TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Saldo Pr&eacute;stamos</TD>
									</TR>
									<%	for(int i = 0; i < participantesNormal.size(); i++) {
										if(i==0){%>
									<TR>
										<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" colspan="4"><b>Participantes Con Pr&eacute;stamo</b></TD>
									</TR>
										<%}
										ObjPrepago objPrepago = (ObjPrepago)(participantesNormal.get(i));
										sumaPrepagos += objPrepago.getMontoCapital();
									%>
									<TR>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=i+1%></TD>
										<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objPrepago.getNombre()%></TD>
										<input type="hidden" name="idCuentaN<%=i%>" value="<%=objPrepago.getIdCuenta()%>">
										<input type="hidden" name="saldoPrestamoN<%=i%>" value="<%=objPrepago.getSaldoPrestamo()%>">
										<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%= objPrepago.getMontoCapital()%></TD>
										<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%=df.format(objPrepago.getSaldoPrestamo())%></TD>
									</TR>
									<%}%>
									<%	for(int i = 0; i < participantesExcedido.size(); i++) {
										if(i==0){%>
									<TR>
										<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" colspan="4"><b>Participantes Con Pago Excedido</b></TD>
									</TR>
										<%}
										ObjPrepago objPrepago = (ObjPrepago)(participantesExcedido.get(i));
										sumaPrepagos += objPrepago.getMontoCapital();
									%>
									<TR>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=i+1%></TD>
										<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objPrepago.getNombre()%></TD>
										<input type="hidden" name="idCuentaN<%=i%>" value="<%=objPrepago.getIdCuenta()%>">
										<input type="hidden" name="saldoPrestamoN<%=i%>" value="<%=objPrepago.getSaldoPrestamo()%>">
										<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%= objPrepago.getMontoCapital()%></TD>
										<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%=df.format(objPrepago.getSaldoPrestamo())%></TD>
									</TR>
									<%}%>
									<%	for(int i = 0; i < participantesSinPrestamo.size(); i++) {
										if(i==0){%>
									<TR>
										<TD BGCOLOR="#C9E0ED" CLASS="lista" align="center" colspan="4"><b>Participantes Sin Pr&eacute;stamo</b></TD>
									</TR>
										<%}
										ObjPrepago objPrepago = (ObjPrepago)(participantesSinPrestamo.get(i));
										sumaPrepagos += objPrepago.getMontoCapital();
									%>
									<TR>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=i+1%></TD>
										<TD BGCOLOR="#C9E0ED" CLASS="lista"><%=objPrepago.getNombre()%></TD>
										<input type="hidden" name="idCuentaN<%=i%>" value="<%=objPrepago.getIdCuenta()%>">
										<input type="hidden" name="saldoPrestamoN<%=i%>" value="<%=objPrepago.getSaldoPrestamo()%>">
										<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%= objPrepago.getMontoCapital()%></TD>
										<TD BGCOLOR="#C9E0ED" align="center" CLASS="lista"><%=df.format(objPrepago.getSaldoPrestamo())%></TD>
									</TR>
									<%}%>
								</TABLE>
							</CENTER>
						<BR>
					</TD>
				</TR>
				<%}%>
				<%if(reingresos.size()>0){
					%>
					<TR>
					<TD colspan="3" BGCOLOR="#FFFFFF">
						<BR>
							<CENTER>
								<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="100%">
									<TR>
										<TD BGCOLOR="#0089CF" class="Subseccion">No</TD>
										<TD BGCOLOR="#0089CF" class="Subseccion">Participantes con Reingreso</TD>
										<TD BGCOLOR="#0089CF" class="Subseccion">Identificador</TD>
									</TR>
									<%	for(int i = 0; i < reingresos.size(); i++){
										DatAportacionFA datAportacionFA = (DatAportacionFA)reingresos.get(i);
									%>
									<TR>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=i+1%></TD>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=datAportacionFA.getNombre()%></TD>
										<TD BGCOLOR="#C9E0ED" class="lista"><%=datAportacionFA.getClave()%></TD>
									</TR>
									<%}%>
								</TABLE>
							</CENTER>
						<BR>
					</TD>
				</TR>
			<%}%>
			<TR>
					<TD CLASS="campo">Suma de Aportaciones</TD>
					<TD><input type="hidden" name="SumaDeAportaciones" value="<%=sumaAportaciones%>"><%=df.format(sumaAportaciones)%></TD>
			</TR>
			<%
			if(conPrepago.size()>0){%>
			<TR>
					<TD CLASS="campo">Suma de Prepagos</TD>
					<TD>
						<input type="hidden" name="SumaDePrepagos" value="<%=sumaPrepagos%>"/><%=df.format(sumaPrepagos)%>
					</TD>
			</TR>
			<%} %>
			<TR>
					<TD colspan="2">&nbsp;</TD>
			</TR>
			<%if(reingresos.size()>0 & ((String)parametros.get("61")).equals("No") ){
				%>
			<TR>
				<TD align="center" class="texto" colspan="2">La empresa no admite Reingresos, favor de verificar (Menú Reglas, Reglas de las Liquidaciones).</TD>
			</TR>
			<TR>
				<TD align="center" colspan="2"><A HREF="aportacionFA.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
			</TR>
			<%}else if(archivoRepetido){%>
			<TR>
				<TD class="texto" bgcolor="#FF0000" ><font color="white"><strong>Archivo de aportacion existente</strong></font></TD>
				<TD colspan="2" align="center"><A HREF="aportacionFA.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
			</TR>
			<%}else{%>
			<TR>
				<!--<TD colspan="2" align="center"><input type="image" src="../imagenes/botonAportar.gif" value="Aportar"></TD>-->
                                <td colspan="2"><A HREF="javascript:document.apo.submit();"><img id="botonAportar" name="botonAportar" src="../imagenes/botonAportar.gif" border="0" alt=""/></A></td>
			</TR>
			<%}}%>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>
</CENTER>
<%}else{%>
<jsp:forward page="../operacionAportaciones/aportacionFA.jsp">
	<jsp:param name="mensajeArchivo" value="<%=mensajeArchivo%>"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
