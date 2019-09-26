<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    long hi=new Date().getTime();
    long fecha =0;

    NegValidacionPrestamo negValidacionPrestamo = new NegValidacionPrestamo();
    NegRetiros negRetiros = new NegRetiros();
    int numeroParticipantes = Integer.valueOf(request.getParameter("numeroParticipantes")).intValue();

    fecha = HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fecha"));
    String mensajeDeError = "";
    String mensajeDeConfirmacion = "El Retiro ha sido solicitado satisfactoriamente.";

    //Sólo aplica para archivos CSV
    String nombreArchivo = request.getParameter("nombreArchivo");;
    String tipoEnvio = request.getParameter("tipoEnvio");
    boolean esPorCSV = false; //No es un archivo CSV
    
    if((tipoEnvio != null)){
        if(!(tipoEnvio.equals("")))
	esPorCSV = true; //Es un archivo CSV
    }

    //Verifica que los montos sean números flotantes y obtiene los saldos solicitados
    int erroresMonto = 0;
    boolean verificaMonto = true;
    Vector montos = new Vector();

    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    sis.ejb.EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
    sis.ejb.EjbRetirosRemote err = new sis.ejb.AccesoEJB().inicializaEjbRetiros();
            
    for(int i=0; i<numeroParticipantes; i++){
        double []saldoRequerido = new double[12];for(int j=0; j<saldoRequerido.length;j++){saldoRequerido[j]=0;}

	String montoE = request.getParameter("montoE"+i);
	if(montoE==null)
            montoE = "0.0";
	else if(montoE.equals(""))
            montoE = "0.0";
            verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoE);
	if(verificaMonto == false)
            erroresMonto++;
	else{
          saldoRequerido[0]=Double.parseDouble(montoE);
        }

        String montoP = request.getParameter("montoP"+i);
	if(montoP==null)
            montoP = "0.0";
	else if(montoP.equals(""))
            montoP = "0.0";
            verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoP);
	if(verificaMonto == false)
            erroresMonto++;
        else{
          saldoRequerido[1]=Double.parseDouble(montoP);
        }

        String montoPVol = request.getParameter("montoPVol"+i);
	if(montoPVol==null)
            montoPVol = "0.0";
	else if(montoPVol.equals(""))
            montoPVol = "0.0";
            verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoPVol);
	if(verificaMonto == false)
            erroresMonto++;
	else{
          saldoRequerido[2]=Double.parseDouble(montoPVol);
        }

        String montoPExtr = request.getParameter("montoPExtr"+i);
	if(montoPExtr==null)
            montoPExtr = "0.0";
	else if(montoPExtr.equals(""))
            montoPExtr = "0.0";
            verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoPExtr);
	if(verificaMonto == false)
            erroresMonto++;
	else{
            saldoRequerido[4]=Double.parseDouble(montoPExtr);
        }

	String montoPExc = request.getParameter("montoPExc"+i);
	if(montoPExc==null)
            montoPExc = "0.0";
	else if(montoPExc.equals(""))
            montoPExc = "0.0";
            verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoPExc);
	if(verificaMonto == false)
            erroresMonto++;
	else{
          saldoRequerido[3]=Double.parseDouble(montoPExc);
        }

        String montoIntEmpresa = request.getParameter("montoIntEmpresa"+i);
	if(montoIntEmpresa==null)
            montoIntEmpresa = "0.0";
	else if(montoIntEmpresa.equals(""))
            montoIntEmpresa = "0.0";
            verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoIntEmpresa);
	if(verificaMonto == false)
            erroresMonto++;
	else{
          saldoRequerido[5]=Double.parseDouble(montoIntEmpresa);
        }
        
        String montoIntEmpleado = request.getParameter("montoIntEmpleado"+i);
	if(montoIntEmpleado==null)
            montoIntEmpleado = "0.0";
	else if(montoIntEmpleado.equals(""))
            montoIntEmpleado = "0.0";
            verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoIntEmpleado);
	if(verificaMonto == false)
            erroresMonto++;
	else{
          saldoRequerido[6]=Double.parseDouble(montoIntEmpleado);
        }
        
        String montoIntEmpleadoVol = request.getParameter("montoIntEmpleadoVol"+i);
	if(montoIntEmpleadoVol==null)
            montoIntEmpleadoVol = "0.0";
	else if(montoIntEmpleadoVol.equals(""))
            montoIntEmpleadoVol = "0.0";
            verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoIntEmpleadoVol);
	if(verificaMonto == false)
            erroresMonto++;
	else{
          saldoRequerido[7]=Double.parseDouble(montoIntEmpleadoVol);
        }
        
        String montoIntPagoExcedido = request.getParameter("montoIntPagoExcedido"+i);
	if(montoIntPagoExcedido==null)
            montoIntPagoExcedido = "0.0";
	else if(montoIntPagoExcedido.equals(""))
            montoIntPagoExcedido = "0.0";
            verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoIntPagoExcedido);
	if(verificaMonto == false)
            erroresMonto++;
	else{
          saldoRequerido[8]=Double.parseDouble(montoIntPagoExcedido);
        }
        
        String montoIntRecXPres = request.getParameter("montoIntRecXPres"+i);
	if(montoIntRecXPres==null)
            montoIntRecXPres = "0.0";
	else if(montoIntRecXPres.equals(""))
            montoIntRecXPres = "0.0";
            verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoIntRecXPres);
	if(verificaMonto == false)
            erroresMonto++;
	else{
          saldoRequerido[9]=Double.parseDouble(montoIntRecXPres);
        }
        
        String montoIntRecXLiq = request.getParameter("montoIntRecXLiq"+i);
	if(montoIntRecXLiq==null)
            montoIntRecXLiq = "0.0";
	else if(montoIntRecXLiq.equals(""))
            montoIntRecXLiq = "0.0";
            verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoIntRecXLiq);
	if(verificaMonto == false)
            erroresMonto++;
	else{
          saldoRequerido[10]=Double.parseDouble(montoIntRecXLiq);
        }
        
        String montoPremioAlAhorro = request.getParameter("montoPremioAlAhorro"+i);
	if(montoPremioAlAhorro==null)
            montoPremioAlAhorro = "0.0";
	else if(montoPremioAlAhorro.equals(""))
            montoPremioAlAhorro = "0.0";
            verificaMonto = negValidacionPrestamo.verificaNumeroDouble(montoPremioAlAhorro);
	if(verificaMonto == false)
            erroresMonto++;
	else{
          saldoRequerido[11]=Double.parseDouble(montoPremioAlAhorro);
        }
        
        montos.add(saldoRequerido);
    }

    //Verifica que los montos de los retiros solicitados esten dentro de los saldos disponibles
    int erroresSaldo = 0;
    if(erroresMonto == 0){
        double [] saldosDisponibles = new double[12]; //Empresa, Participante, Participante Voluntaria, Pago excedido
	double [] saldosRequeridos = new double[12]; //Empresa, Participante, Participante Voluntaria, Pago excedido
	
        for(int i=0; i<numeroParticipantes; i++){
            String elIdParticipante = request.getParameter("idParticipante"+i);

            saldosDisponibles = err.obtenSaldosEmpEmpl(Integer.parseInt(elIdParticipante),objGrupo.getIdGrupo(),plan);

            saldosRequeridos = (double[])montos.elementAt(i);
	
            if((saldosRequeridos[0] > saldosDisponibles[0]) & ((String)(parametros.get("32"))).equals("No")){ //Verifica Monto Empresa
                erroresSaldo++;
            }
            if((saldosRequeridos[1] > saldosDisponibles[1]) & ((String)(parametros.get("32"))).equals("No")){ //Verifica Monto Participante
                erroresSaldo++;
            }
            if((saldosRequeridos[2] > saldosDisponibles[2]) & ((String)(parametros.get("32"))).equals("No")){ //Verifica Monto Participante Voluntaria
                erroresSaldo++;
            }
            if((saldosRequeridos[3] > saldosDisponibles[3]) & ((String)(parametros.get("32"))).equals("No")){ //Verifica Monto Pago Excedido
                erroresSaldo++;
            }
            if((saldosRequeridos[4] > saldosDisponibles[4]) & ((String)(parametros.get("32"))).equals("No")){ //Verifica Monto Extraordinaria
                erroresSaldo++;
            }
            if((saldosRequeridos[5] > saldosDisponibles[5]) & ((String)(parametros.get("32"))).equals("No")){
                erroresSaldo++;
            }
            if((saldosRequeridos[6] > saldosDisponibles[6]) & ((String)(parametros.get("32"))).equals("No")){
                erroresSaldo++;
            }
            if((saldosRequeridos[7] > saldosDisponibles[7]) & ((String)(parametros.get("32"))).equals("No")){
                erroresSaldo++;
            }
            if((saldosRequeridos[8] > saldosDisponibles[8]) & ((String)(parametros.get("32"))).equals("No")){
                erroresSaldo++;
            }
            if((saldosRequeridos[9] > saldosDisponibles[9]) & ((String)(parametros.get("32"))).equals("No")){
                erroresSaldo++;
            }
            if((saldosRequeridos[10] > saldosDisponibles[10]) & ((String)(parametros.get("32"))).equals("No")){
                erroresSaldo++;
            }
            if((saldosRequeridos[11] > saldosDisponibles[11]) & ((String)(parametros.get("32"))).equals("No")){
                erroresSaldo++;
            }
	}
    }

    //Solicita los retiros solicitados si no hay errores en los montos y no se exceden a los saldos
    Vector retiros = new Vector();
    if((erroresMonto==0) && (erroresSaldo == 0)){

        for(int i=0; i<numeroParticipantes; i++){
    
            double [] saldosRequeridos = new double[12]; //Empresa, Participante, Participante Voluntaria, Pago excedido
            String claveParticipante = request.getParameter("idParticipante"+i);
            saldosRequeridos = (double[])montos.elementAt(i);
	
            ObjRetiro objRetiro = new ObjRetiro();
            objRetiro.setIdGrupo(objGrupo.getIdGrupo());
            objRetiro.setClaveParticipante(claveParticipante);
            objRetiro.setFecha(fecha);
            objRetiro.setMontoE(saldosRequeridos[0]);
            objRetiro.setMontoP(saldosRequeridos[1]);
            objRetiro.setMontoPVol(saldosRequeridos[2]);
            objRetiro.setMontoPExc(saldosRequeridos[3]);
            objRetiro.setMontoExtraordinaria(saldosRequeridos[4]);
            
            objRetiro.setMontoIntEmpresa(saldosRequeridos[5]);
            objRetiro.setMontoIntEmpleado(saldosRequeridos[6]);
            objRetiro.setMontoIntEmpleadoVol(saldosRequeridos[7]);
            objRetiro.setMontoIntPagoExcedido(saldosRequeridos[8]);
            objRetiro.setMontoIntRecXPres(saldosRequeridos[9]);
            objRetiro.setMontoIntRecXLiq(saldosRequeridos[10]);
            objRetiro.setMontoPremioAlAhorro(saldosRequeridos[11]);

            retiros.add(objRetiro);
        }
			
        err.insertarRetirosEnMovimientos(retiros,plan,objGrupo.getIdGrupo());
	long hf=new Date().getTime();

    }else if(erroresMonto != 0){
        mensajeDeError = "No se realiz&oacute; el Retiro, algunos montos no son números.";
    }else if(erroresSaldo != 0){
        mensajeDeError = "No se realiz&oacute; el Retiro, algunos retiros exceden los saldos disponibles.";
    }if(mensajeDeError.equals("")){
        new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
        %>

<BR><BR>
    <CENTER>
    <form name="verificaRetiros" method="post" action="../operacionPrestamos/">
    <TABLE width="80%" BGCOLOR="#0089CF">
        <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RETIROS</B></TD></TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
            <CENTER>
            <BR>
                <TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
                    <TR>
                        <%
			if(esPorCSV){
			
                            //Verifica si hay alguna modificacion para el archivo que viene de operacionRetiros/solicitarPorCSVConfirmado.jsp
                            String modificacion = request.getParameter("modificacion");
                            
                            if((modificacion != null) && modificacion.equals("true")){
                                nombreArchivo = request.getParameter("nombreArchivo");
				negRetiros.sobreEscribeArchivoRetiros(nombreArchivo,retiros);
				mensajeDeConfirmacion += "<BR><CENTER><A HREF=\""+nombreArchivo+"\">Archivo modificado</A></CENTER>";
                            }
			
                            File nuevoArchivo = new File(nombreArchivo);
                            byte[] archivoEnBytes = HerramientasArchivo.getBytesFromFile(new File(nombreArchivo));
                            nuevoArchivo.delete();
			}%>
			<TD class="texto" align="center"><%=mensajeDeConfirmacion %></TD>
                    </TR>
		</TABLE>
                <BR>
            </CENTER>
            </TD>
        </TR>
    </TABLE>
    </form>
    </CENTER>
<BR><BR>
<%}else{%>
<BR><BR>
    <CENTER>
    <form name="listaPrestamos" method="post" action="">
        <TABLE width="80%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>RETIROS</B></TD></TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <TABLE border="0" cellpadding="0" cellspacing="0" width="100%">
                        <TR><TD class="texto" align="center"><%=mensajeDeError %></TD></TR>
			<TR><TD align="center"><A HREF="../operacionRetiros/menuRetiros.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD></TR>
                    </TABLE>
		</TD>
            </TR>
	</TABLE>
    </form>
    </CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>