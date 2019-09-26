<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%@ include file="../operacion/validaSession.jsp" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%
ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
if (objUsuario != null) {

	ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
	String plan = (String) session.getAttribute("plan");
%>
<html>
	<link rel="stylesheet" href="../general.css">
	<head>
	<title>Sistema</title>
	</head>
	<body topmargin="0">

	<TABLE CELLSPACING="0" CELLPADDING="0" BORDER="0" WIDTH="100%" HEIGHT="100%">
		<TR>
			<TD HEIGHT="120" valign="top">
			</TD>
		</TR>
		<TR valign="top">
			<TD HEIGHT="100%" WIDTH="100%" valign="top" COLSPAN="3">
				<TABLE HEIGHT="100%" WIDTH="100%" CELLSPACING="0" CELLPADDING="0">
					<TR>
						<TD width="190" valign="top">
						</TD>
						<TD HEIGHT="100%" valign="top">
							<center>

<%
	long hi=new Date().getTime();
	String descripcion="";
	double prAc=0;
	NegValidacionPrestamo negValidacionPrestamo = new NegValidacionPrestamo();

	String [] mecanicaIntereses = sis.neg.NegConstantes.mecanicaIntereses;
	Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

	NegPrestamos negPrestamos = new NegPrestamos();
	NegPrestamos.VerificaPosibilidadPrestamo verifica = negPrestamos.new VerificaPosibilidadPrestamo();
	String [] mensajes = {" -El monto no es válido-"," -El monto es mayor al permitido-",""," -La comisión no es válida-"};
	String cadTipo=mecanicaIntereses[Integer.parseInt((String) parametros.get("34"))] + " - " + (String) parametros.get("49");
	int erroresMonto = 0;
	int erroresTasa = 0;
	int erroresComision = 0;

	boolean verificaMonto = true;
	boolean verificaTasa = true;
	boolean verificaComision = true;

	String mensajeTasa = "El parámetro Tasa debe ser numérico";
	String mensajeComision = "El parámetro Comisión debe ser numérico";



	long numeroParticipantes = Integer.parseInt(request.getParameter("numeroParticipantes"));
	long fechaPrestamo = Long.parseLong(request.getParameter("fechaPrestamo"));

    String encabezado = request.getParameter("encabezado");
	if(encabezado.equals("Interés")){ mensajes[2] =  " -El interés no es válido-";} else { mensajes[2] =  " -La tasa no es válida-"; }

		String mensaje = "";

		String monto = request.getParameter("montito");
		String montoMaximo = request.getParameter("montoMaximo");
		String tasa = request.getParameter("tasa");
		String comision = request.getParameter("comision");
        String idCuenta = request.getParameter("idCuenta");

        String numeroDePagos = request.getParameter("numeroDePagos");
        String formaDeDeposito = request.getParameter("formaDeDeposito");
        String idParticipante = request.getParameter("idParticipante");

		if(monto==null || monto.equals("")) monto = "0.0";
		if(tasa==null || tasa.equals("")) tasa = "0.0";
		if(comision==null || comision.equals("")) comision = "0.0";

		/*   System.out.println("**Despues de los IFs**");
		System.out.println("monto: " + monto);
		System.out.println("tasa: " + tasa);
		System.out.println("comision: " + comision);
		System.out.println("idParticipante "+Integer.parseInt(idParticipante));
		System.out.println("idCuenta "+Integer.parseInt(idCuenta));
		System.out.println("numeroDePagos"+numeroDePagos);*/

		verificaMonto = negValidacionPrestamo.verificaNumeroDouble(monto);
		verificaTasa = negValidacionPrestamo.verificaNumeroDouble(tasa);
		verificaComision = negValidacionPrestamo.verificaNumeroDouble(comision);

		if(!verificaMonto) {mensaje += mensajes[0]; erroresMonto++;}
		if(!verificaTasa) {mensaje += mensajes[2]; erroresTasa++;}
		if(!verificaComision) {mensaje += mensajes[3]; erroresComision++;}
/*
		if(Double.parseDouble(monto)>Double.parseDouble(montoMaximo)){
			mensaje += mensajes[1];
			erroresMonto++;
		}*/
		if(parametros.get("60").equals("Si"))erroresMonto = 0;

		sis.obj.ObjValidaPrestamo objValidaPrestamo = new sis.obj.ObjValidaPrestamo();


/*EGA*/ new sis.ejb.AccesoEJB().inicializaEjbPrestamos().modificarPrestamos(Integer.parseInt(idCuenta),Double.parseDouble(tasa),fechaPrestamo);

        if(erroresMonto==0 & erroresTasa==0 & erroresComision==0){
		long hf=new Date().getTime();

        String nombreArchivo = request.getParameter("nombreArchivo");
/*   System.out.println("nombreArchivo: " + request.getParameter("nombreArchivo"));*/
		if(nombreArchivo != null){
          File nuevoArchivo = new File(nombreArchivo);
          byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
          sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),10,1,objGrupo.getIdGrupo(),hf,prAc,descripcion,hi,fechaPrestamo,new String(nuevoArchivo.getName().getBytes("ISO-8859-1")),archivoEnBytes,plan); //Tipo mov. 7 Operacion. Solicitar Préstamo Por Archivo
		}
			%>

<BR><BR>
<CENTER>
<form name="listaPrestamos" method="post" action="../operacionPrestamos/">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PRESTAMOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
				<CENTER>
				<BR>
				<TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
				<TR><TD class="texto" align="center">El pr&eacute;stamo ha sido actualizado satisfactoriamente.</TD></TR>
				</TABLE>
				</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%}else{%>
<jsp:forward page="../operacionPrestamos/listaParticipantesPrestamo.jsp"/>
<%}%>
</center><BR></TD></TR></TABLE></TD></TR><TR>
	<TD HEIGHT="20">
	</TD>
</TR>
</TABLE></body></html><%} else {
	response.sendRedirect("../clientes/entradaUsuario.jsp");
	%>
<%}%>
