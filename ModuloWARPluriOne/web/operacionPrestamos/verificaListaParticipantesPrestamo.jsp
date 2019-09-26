<%@page import="sis.ejb.EjbParticipantes"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    NegValidacionPrestamo negValidacionPrestamo = new NegValidacionPrestamo();

    sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();

    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    String [] mensajes = {" -El monto no es válido-"," -El monto es mayor al permitido-",""," -La comisión no es válida-"};

    int erroresMonto = 0;
    int erroresTasa = 0;
    int erroresComision = 0;

    boolean verificaMonto = true;
    boolean verificaTasa = true;
    boolean verificaComision = true;

    int numeroParticipantes = Integer.parseInt(request.getParameter("numeroParticipantes"));
    long fecha = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaPrestamo"));

    String encabezado = request.getParameter("encabezado");

    if(encabezado.equals("Interés")){ mensajes[2] =  " -El interés no es válido-";} else { mensajes[2] =  " -La tasa no es válida-"; }

    Vector participantes = new Vector();
    Vector prestamos = new Vector();

    for(int i=0; i<numeroParticipantes; i++){
        String monto = request.getParameter("monto"+i);
	String montoMaximo = request.getParameter("montoMaximo"+i);
	String tasa = request.getParameter("tasa"+i);
	String comision = request.getParameter("comision"+i);
        String tipoPrestamo = request.getParameter("tipoPrestamo"+i);
	String mensaje = "";

        if(monto.equals("")) monto = "0.0";
	if(tasa.equals("")) tasa = "0.0";
	if(comision.equals("")) comision = "0.0";

	verificaMonto = negValidacionPrestamo.verificaNumeroDouble(monto);
	verificaTasa = negValidacionPrestamo.verificaNumeroDouble(tasa);
	verificaComision = negValidacionPrestamo.verificaNumeroDouble(comision);

	if(!verificaMonto) {mensaje += mensajes[0]; erroresMonto++;}
	if(!verificaTasa) {mensaje += mensajes[2]; erroresTasa++;}
	if(!verificaComision) {mensaje += mensajes[3]; erroresComision++;}
        
        //aqui van las validaciones de tipo de prestamos mas fechas
        //comentado para mas adelante
        /*
        NegPrestamosConLog negPrestamosConLog = new NegPrestamosConLog();
        
        int IdParticipante=Integer.parseInt(request.getParameter("idParticipante"+i));
        
        ObjParticipante objPart= new EjbParticipantes().buscaParticipante(IdParticipante); //= new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
        String revision = negPrestamosConLog.validaPrestamo((ObjParticipante)session.getAttribute("ObjParticipante"),         plan,new java.util.Date().getTime(),                        true,sis.neg.NegConstantes.PRESTAMOS_ID_DESCRIPCION.PrestamoOrdinario.getValor());

        */
        //
        

	if(Double.parseDouble(monto)>Double.parseDouble(montoMaximo)){
            mensaje += mensajes[1];
            erroresMonto++;
	}
	
        if(parametros.get("60").equals("No"))erroresMonto = 0;

	sis.obj.ObjValidaPrestamo objValidaPrestamo = new sis.obj.ObjValidaPrestamo();
	objValidaPrestamo.setIdParticipante(request.getParameter("idParticipante"+i));
        objValidaPrestamo.setIdCuenta(request.getParameter("idCuenta"+i));
        objValidaPrestamo.setNombre(request.getParameter("nombre"+i));
        objValidaPrestamo.setMonto(monto);
        objValidaPrestamo.setMontoMaximo(request.getParameter("montoMaximo"+i));
        objValidaPrestamo.setTasa(tasa);
        objValidaPrestamo.setComision(comision);
        objValidaPrestamo.setFormaDeposito(request.getParameter("formaDeDeposito"+i));
        objValidaPrestamo.setNumeroDePagos(request.getParameter("numeroDePagos"+i));
        objValidaPrestamo.setMensaje(mensaje);
        participantes.addElement(objValidaPrestamo);
        
        
        ObjPrestamo op = new ObjPrestamo();
        op.setFecha(fecha);
        op.setIdCuenta(Integer.parseInt(objValidaPrestamo.getIdCuenta()));
        op.setMonto(Double.parseDouble(objValidaPrestamo.getMonto()));
        op.setComision(Double.parseDouble(objValidaPrestamo.getComision()));
        op.setTasa(Double.parseDouble(objValidaPrestamo.getTasa()));
        op.setNumeroDePagos(objValidaPrestamo.getNumeroDePagos());
        op.setFormaDeposito(objValidaPrestamo.getFormaDeposito());
        op.setTelefono("");
        op.setDireccionCorreo("");
        op.setEstatus(2);
        try{
            op.setIdDescripcion(Integer.parseInt(tipoPrestamo));
        }catch(Exception e){
            op.setIdDescripcion(0);
        }
        prestamos.addElement(op);
        
    }

    if(erroresMonto==0 & erroresTasa==0 & erroresComision==0){
                
        Vector result =   epr.insertarPrestamos3(prestamos, objGrupo.getIdGrupo(),fecha); //Agregado para incluir el folio
        epr.insertarPrestamosEnMovimientos(result,objGrupo.getIdGrupo(),fecha,""+plan);

        ObjArchivo objArchivo = (ObjArchivo)session.getAttribute("ObjArchivo");

        if(objArchivo != null){
            session.removeAttribute("ObjArchivo");
	}
        
        Vector datosTabla = epr.obtenerInfPrestamoUltimosRegistros(objGrupo.getIdGrupo(), Integer.parseInt(plan), participantes.size());
        new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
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
                <TR>
                    <TD class="texto" align="center">El pr&eacute;stamo ha sido solicitado satisfactoriamente.</TD>
                </TR>
                <TR>
                    <TD align="center">
                        <TABLE cellspacing="2" cellpadding="1" border="0" width="90%">
                            <TR>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Nombre Participante</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Monto</TD>
                                <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">Id Préstamo</TD>
                            </TR>
                            <%
                            for(int i=0; i<participantes.size(); i++){ 
                                sis.obj.ObjValidaPrestamo ovp= (ObjValidaPrestamo)participantes.elementAt(i);
                                sis.obj.ObjPrestamo objPrestamo = (ObjPrestamo)datosTabla.elementAt(i);
                            %>
                            <TR>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objPrestamo.getDireccionCorreo()%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=HerramientasFormato.formatoNumero(objPrestamo.getMonto())%></TD>
                                <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objPrestamo.getIdPrestamo()%></TD>
                            </TR>
                            <%}%>
                        </TABLE>
                    </TD>
                </TR>
            </TABLE>
            </CENTER>
            <BR>
	</TD>
    </TR>
</TABLE>
</form>
</CENTER>
<%}else{
    session.setAttribute("listaParticipantesPrestamo",participantes);
%>
<jsp:forward page="../operacionPrestamos/listaParticipantesPrestamo.jsp"/>
<%}%>
<%@ include file="../operacion/base.jsp" %>