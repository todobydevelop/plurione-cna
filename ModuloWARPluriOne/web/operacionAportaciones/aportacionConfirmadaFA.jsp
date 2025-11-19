<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    long iniTime=System.currentTimeMillis();
    long iniTimet=System.currentTimeMillis();
     System.out.println("Paso1 obteniendo valores de sesion -> ");
	if(objGrupo != null){
		Date fechaAportacion = HerramientasFecha.convierteCadenaADate(request.getParameter("fechaAportacion"));
		Vector normales = (Vector)session.getAttribute("Normales");
		Vector reingresos = (Vector)session.getAttribute("Reingresos");
		ObjArchivo objArchivo = (ObjArchivo)session.getAttribute("ObjArchivo");

		Vector nuevosTodo = (Vector)session.getAttribute("Nuevos");//Contiene los dos vectores producto del cammbio por el nuevo layout

		String nombreArchivo = request.getParameter("nombreArchivo");
		String actualizarNombres = request.getParameter("actualizarNombres");

		double montoInicial= 0;
		long hi= new Date().getTime();
                System.out.print("Paso2 aportando normal -> ");
		new sis.ejb.AccesoEJB().inicializaEjbAportacion().aportarNormal(objGrupo.getIdGrupo(),normales,reingresos,nuevosTodo,fechaAportacion,(String) session.getAttribute("plan"),actualizarNombres);
System.out.println(" Se tardo:"+(System.currentTimeMillis()-iniTime)/1000+" seg"); 
             
                 System.out.println("Paso3 borrando variables de session -> ");
		session.removeAttribute("Normales");
		session.removeAttribute("Reingresos");
		session.removeAttribute("Nuevos");

		//Inicia calculo de prepagos
		Hashtable prepagos = (Hashtable)session.getAttribute("Prepagos");
                iniTime=System.currentTimeMillis();
                     System.out.println("Paso4 aportando prepago -> ");
		if(prepagos != null)
			new sis.ejb.AccesoEJB().inicializaEjbAportacion().aportarConPrepago(prepagos, objGrupo, fechaAportacion, plan);
		session.removeAttribute("Prepagos");
		//Termina calculo de prepagos
System.out.println(" Se tardo:"+(System.currentTimeMillis()-iniTime)/1000+" seg"); 
		long hf= new Date().getTime();
		double montoFinal=0;
		int idUsuario = objUsuario.getIdUsuario();
iniTime=System.currentTimeMillis();
                     System.out.println("Paso5 haciendo algunos calculos -> ");
		double saldoTotal = Double.parseDouble(datMenuOperaciones.getSaldoTotal().trim()); 
                System.out.println("EL SALDO TOTAL ES: "+saldoTotal);
		String sumaDeAportaciones = request.getParameter("SumaDeAportaciones");
		double sumaAportaciones = 0.0;
		if(sumaDeAportaciones!= null) sumaAportaciones += Double.parseDouble(sumaDeAportaciones);
		
		String sumaDePrepagos = request.getParameter("SumaDePrepagos");
		double sumaPrepagos = 0.0;
		if(sumaDePrepagos!= null) sumaPrepagos += Double.parseDouble(sumaDePrepagos);

		saldoTotal = saldoTotal+sumaAportaciones+sumaPrepagos;
System.out.println(" Se tardo:"+(System.currentTimeMillis()-iniTime)/1000+" seg"); 
		sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),5,1,objGrupo.getIdGrupo(),hf,montoFinal-montoInicial,"[Fondo de Ahorro] montoInicial:"+montoInicial+",montoFinal:"+montoFinal,fechaAportacion.getTime(),hi,objArchivo.getNombreArchivo(),objArchivo.getArchivo(),plan);//Tipo mov.5 Operacion. Aportacion realizada

		//Actualiza la información del parámetro Comercial de la última fecha de aportación (Requerida para cronogramas)
		new sis.neg.NegParametros().actualizaParametroComercial(objGrupo.getIdGrupo(),""+fechaAportacion.getTime(),4);
System.out.println("Actualizando encbezado>"); 
long init=System.currentTimeMillis();
		new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, (String) session.getAttribute("plan"), objUsuario, session);
                System.out.println("se tardo>"+(System.currentTimeMillis()-init)/1000+" seg en Actualizar encabezado"); 
		session.removeAttribute("ObjArchivo");
                
System.out.print("se tardo:"+(System.currentTimeMillis()-iniTimet)/1000+" seg en finalizar"); 
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Resultado</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Aportaci&oacute;n realizada.  <strong>Saldo Total: <%=sis.neg.HerramientasFormato.aMoneda("" +saldoTotal)%></strong></TD></TR> 
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp"%>
