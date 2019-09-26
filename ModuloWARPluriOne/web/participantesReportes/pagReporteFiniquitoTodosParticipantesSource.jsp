<%@page language="java" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,java.text.*,sis.dat.*" session="true"%>
<%@page import="java.util.*, sis.ejb.*, sis.obj.*"%> 
<%
    String tipoDeDescarga = request.getParameter("descarga");
    if("xls".equals(tipoDeDescarga)){
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.xls\"");
	}else if("doc".equals(tipoDeDescarga)){
		response.setContentType("application/word");
		response.setHeader("Content-Disposition","attachment; filename=\"reporte.doc\"");
	}else{
		response.setContentType("text/html");
	}

	StringBuffer url = request.getRequestURL();
	url.delete(url.lastIndexOf("/"),url.length());
	url.delete(url.lastIndexOf("/"),url.length());
	String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll(NegConstantes.CONTEXTO_PRIVADO,NegConstantes.CONTEXTO_PUBLICO);
    
    String orden = "nombreParticipante ASC";
            
    if(request.getParameter("orden") != null){
        orden = request.getParameter("orden");
        if(orden.equals("nombre")){
            orden = "nombreParticipante ASC";
        }else if(orden.equals("clave")){
            orden = "claveParticipante ASC";
        }
    }
    
    

    /*Esta Variable Sirve para guardar el Descriptor del archivo en Excel*/
    String descripXMLExcel="";
    /*Esta variable llevara el conteo de las filas dinamicas que se creen en el reporte*/
    int lineasBrake=0;

    String ap1;
    String ap2;
    String ap3;
    String ap4 = "";

      if(((String)request.getParameter("tipoUsuario"))!=null){

    //ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
      int tipoUsuario = Integer.parseInt((String)request.getParameter("tipoUsuario"));

	  boolean isSolectron= false;
	  String strIdGrupo = request.getParameter("idGrupo");
	  String nombreSolectron=request.getParameter("nombreGrupo").toString();
          String nombreEmpresa = request.getParameter("nombreGrupo").toString();
	  nombreSolectron=nombreSolectron.trim();
	  nombreSolectron=nombreSolectron.toUpperCase();

	  int resultSolectron=nombreSolectron.indexOf("SOLECTRON");
      if(resultSolectron >= 0){ isSolectron=true;}

	  String plan = request.getParameter("plan");

	  String esParticipante = "false";
	  if((request.getParameter("esParticipante"))!=null)esParticipante=request.getParameter("esParticipante");

      String textoSaldo = "";
	  if(tipoUsuario==3 || tipoUsuario==4 || esParticipante.equals("true")){
		  textoSaldo = "SALDO DISPONIBLE";
	  }else{
		  textoSaldo = "SALDO A LIQUIDAR";
	  }
	  int idGrupo = Integer.parseInt(strIdGrupo);
	  Vector listaParticipantesYCuentas[]= new Vector[3] ;
	  int paginas = 0;
	  int tamanioPagina = 0;
	  /*Datos para aplicar filtro*/
	   String filtrar=request.getParameter("filtrar");

        sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
           
       ArrayList arrayIds = null;
       String queryEjecutar = "";
	   if(((String[])request.getParameterValues("idparticipantesFiltrados")) != null ){
            String []   SarrayIds =(String[])request.getParameterValues("idparticipantesFiltrados");
            arrayIds = new ArrayList(Arrays.asList(SarrayIds));
            queryEjecutar= (String)session.getAttribute("consultaParticipantesFiltrados");
       }else{
            arrayIds= (ArrayList)session.getAttribute("idparticipantesFiltrados");
            queryEjecutar= (String)session.getAttribute("consultaParticipantesFiltrados");
       }
       if(request.getParameter("idsResultado") != null) {
           paginas = Integer.parseInt(request.getParameter("pagina"));
           tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
           String idsResultado = request.getParameter("idsResultado");
           listaParticipantesYCuentas  = ejbParticipantes.traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS_Orden(idGrupo, plan, (1 + ((paginas*tamanioPagina)-tamanioPagina)), (paginas*tamanioPagina), idsResultado,orden);
       } else {
            if(filtrar!=null){
                if(filtrar.equals("Filtrar")){
                            paginas = Integer.parseInt(request.getParameter("pagina"));
                                tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
                                listaParticipantesYCuentas  = ejbParticipantes.traerSeccionParticipantesYcuentasDeUnGrupoFiltroN_Orden(idGrupo, plan,(1 + ((paginas*tamanioPagina)-tamanioPagina)),(paginas*tamanioPagina),arrayIds,queryEjecutar,orden);
                }
            }else{//sin filtro
                if(request.getParameter("pagina") != null){
                        paginas = Integer.parseInt(request.getParameter("pagina"));
                        tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
                        listaParticipantesYCuentas  = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerSeccionParticipantesYCuentasDeUnGrupo_Orden(idGrupo, plan,(1 + ((paginas*tamanioPagina)-tamanioPagina)),(paginas*tamanioPagina),(String)session.getAttribute("PatronClasificacion"),orden);
                }else{
                        listaParticipantesYCuentas  = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion(idGrupo, plan);
                }
            }
       }
    Hashtable parametrosEtiquetas = null;

	  int valorColspan = 1;
	  String patron = "$###,###,###,##0.00";
	  String cadCompletarRuta = "1\">";
	  String full = request.getParameter("full");
	  if (full != null) {
		  if (full.equals("1")) {
			  patron = "$###,###,###,##0.0000000000";
			  cadCompletarRuta = "0\">No ";
		  }
		  else {
			  patron = "$###,###,###,##0.00";
			  cadCompletarRuta = "1\">";
		  }
	  }
	  NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
	  DecimalFormat df = (DecimalFormat) nf;
	  df.applyPattern("$###,###,###,##0.00");
	  NumberFormat nf1 = NumberFormat.getNumberInstance(Locale.ENGLISH);
	  DecimalFormat df1 = (DecimalFormat) nf1;
	  df1.applyPattern(patron);
	  Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();
	  ResourceBundle texto = ResourceBundle.getBundle("sis.pro.rutas");
	  String dirWeb = texto.getString("dirWeb");
	  String dirInterno = texto.getString("dirInterno");
	  Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

          EjbMovimientosRemote ejbMovimientosRemote = new sis.ejb.AccesoEJB().inicializaEjbMovimientos();

      char [] valoresReporte;
      { // este scope es para que la variable tmp se pierda en el momento de hacer la conversion, y no
        // ocupe espacio de memoria inecesariamente
        String tmp = (String) parametros.get("11");
        while(tmp.length()<=sis.neg.NegConstantes.COLUMNAS_REPORTE) tmp+="0";
        valoresReporte = tmp.toCharArray();
      }
	  String comentario=(String)parametros.get("91");
      String tipoArchivoAportacion = (String)parametros.get("59");

      String paramClasificacion = (String)parametros.get("93");

      boolean resultadoParam_93 = !"No".equals(paramClasificacion);
      double valorRendimiento = 0;

        long fechaInicioFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 3));
      long fechaFinFondo = Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 2));


      /*
      double montoDivisor = 0;
      if(((String)parametros.get("171")).equals("Si")){
        montoDivisor = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtenerSaldoPorMovimiento(idGrupo,0,HerramientasFecha.obtenFinDia(fechaFinFondo),sis.neg.NegConstantes.movimientosFA.INTERESES_RECIBIDOS_PRESTAMOS);
      }
 */



      String textoPlan = "";
			textoPlan=(String)parametros.get("99");
		if(plan.equals("1")){
		}
		else if(plan.equals("2"))textoPlan = "Pensiones";
		else if(plan.equals("3")||plan.equals("4")){
                parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(idGrupo);
		}

    //Numero de segmentos

    String segmentosS = "";
    int numeroSegmentosS = 0;
    String cadenaClasificacion = "";
    Hashtable hashClasificacion = new Hashtable();


    if(((String)parametros.get("185")).equals("Si")){
        if(!parametros.get("93").equals("No")){
            segmentosS = (String)parametros.get("93");
            for(int g=0; g<segmentosS.length(); g++){
                if(segmentosS.charAt(g) == '1'){
                    numeroSegmentosS++;
                }
            }
        }
    }


      String saldoDelPlan = "";
	  String textoRecuadro = "";
	  if(plan.equals("3")){
	    saldoDelPlan = " de la Caja de Ahorro";
		textoRecuadro = " de la Caja";
		if ((tipoArchivoAportacion).equals("3")){
		  textoRecuadro+=" de Ahorro";
		}
	  }else if(plan.equals("1")){
        saldoDelPlan = " del Fondo de Ahorro";
		textoRecuadro = " del Fondo de Ahorro";
	  }else if(plan.equals("4")){
            saldoDelPlan = " del Plan Educacional";
            textoRecuadro = " del Plan Educacional";
	  }
          
      if("xls".equals(tipoDeDescarga)){
      %>
      <html xmlns:v="urn:schemas-microsoft-com:vml"
      xmlns:o="urn:schemas-microsoft-com:office:office"
      xmlns:x="urn:schemas-microsoft-com:office:excel"
      xmlns="http://www.w3.org/TR/REC-html40">
      <%}else{ %>
      <html>
      <%} %>
   <head>
      <title>Reportes de Finiquito</title>
   <script language="Javascript">
       function imprSelec()
       {
          document.getElementById("panel").style.display = "none";
          document.getElementById("panel2").style.display = "none";
          window.print();
       }
    </script>
    <%if(tipoDeDescarga.equals("web")){ %>
    <TABLE style="width: 21cm" align="center">
       <TR>
          <TD align="center"><DIV id="panel" style ="display: block"><input type="image" src="../imagenes/botonImprimir.jpg" name="imprimir" align="center" value="Imprimir" onClick="imprSelec();"></DIV></TD>
       </TR>
       <TR>
          <TD align="center"><DIV id="panel2" style ="display: block"class="imprimir_movimientos">Imprimir</DIV></TD>
       </TR>
    </TABLE>
    <%} %>
    <%
	  String tamfonac=(String)parametros.get("96");
      String tam=(String)parametros.get("96");
    %>

       <!-- ESTILOS PARA MANDAR A IMPRIMIR y DOC's XLS -->
       <style type="text/css" media="<%out.print((tipoDeDescarga !=null ? "all" :"print"));%>">
       .imprimir_titulos {
          font-size : <%=tamfonac%>px;
          font-weight: bold;
          font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
          color:#FFFFFF;
          line-height : <%=tamfonac%>px;
          /*padding: 0 4;*/
        }

        .imprimir_campos {
           font-size : <%=tamfonac%>px;
           font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
           color:#000000;
           line-height : <%=tamfonac%>px;
        }

        .imprimir_resultados{
           font-size : <%=tamfonac%>px;
           font-weight: bold;
           font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
           color:#FFFFFF;
           line-height : <%=tamfonac%>px;
        }

        .imprimir_movimientos{
           font-size : <%=tamfonac%>px;
           font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
           color:#000000;
           line-height : <%=tamfonac%>px;
        }

        .imprimir_movimientos_negrita{
           font-size : <%=tamfonac%>px;
           font-weight: bold;
           font-family:'Trebuchet MS', Verdana, Arial, Helvetica, Geneva, sans-serif;
           color:#000000;
           line-height : <%=tamfonac%>px;
           padding: 0 3;
           /*	border: 1px solid #00FF00;*/
        }

        .tabla_borde_marco{
           border: #999999 1px solid;
        }

        .tabla_borde{
           border-top: #999999 1px solid;
           border-left: #999999 1px solid;
        }

        .tabla_borde td{
           border-right: #999999 1px solid;
           border-bottom: #999999 1px solid;
        }
       </style>
<%if(request.getParameter("descarga").equals("web")){ %>
       <!-- ESTILOS PARA MANDAR HTML -->
       <style type="text/css" media="screen">
         <jsp:include flush="true" page="../screen.css"></jsp:include>
       </style>
    <%}%>

   </head>
		  <!-- FIN ESTILOS PARA MANDAR HTML -->
	  <body bgcolor="#ffffff" style="margin: 0px">
	  <%
      //if("xls".equals(tipoDeDescarga)){
        descripXMLExcel += "<!--[if gte mso 9]>"+
             "<xml>"+
             " <x:ExcelWorkbook>"+
             "  <x:ExcelWorksheets>"+
             "   <x:ExcelWorksheet>"+
             "    <x:Name>reporte</x:Name>"+
             "     <x:WorksheetOptions>"+
             "      <x:DefaultColWidth>10</x:DefaultColWidth>"+
             "      <x:PageBreakZoom>60</x:PageBreakZoom>"+
             "      <x:Selected/>"+
             "      <x:DoNotDisplayGridlines/>"+
             "     </x:WorksheetOptions>"+
             "     <x:PageBreaks>"+
             "      <x:RowBreaks>";

	  //}


      ObjParticipante objParticipante;
	  String requestParametroFechaseleccionada=(String)request.getParameter("fechaSeleccionada");

      long fechaSeleccionada=HerramientasFecha.convierteCadenaALong(requestParametroFechaseleccionada);
	  String fechaElegida 		= request.getParameter("fechaElegida");
	  String fechaEnCalendario 	= request.getParameter("fechaElegida");

			  if(fechaElegida!=null){
				  fechaSeleccionada = (HerramientasFecha.convierteCadenaALong(fechaElegida));
			  }

			  if(fechaEnCalendario==null){
				  fechaEnCalendario = HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));
			  }

			  NegReporteFiniquito negReporteFiniquito = new NegReporteFiniquito();

                          long fechaInicioFondoTemp = sis.neg.HerramientasFecha.adicionaDiasAFecha(new Date(Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 3))),0).getTime() ;
                        Date fechaInicioFondoDate = new Date(fechaInicioFondoTemp);


			  int numeroMeses = HerramientasFecha.calculaNumeroMeses(fechaInicioFondoDate,new Date(fechaSeleccionada));

			  Vector periodos = new Vector();
                          Vector periodos2 = new Vector();

			  for (int i=0; i<=numeroMeses; i++)
			  {
				  ObjPeriodo objPeriodo = new ObjPeriodo();
                                    if(i==0){
                                        objPeriodo.setFechaInicio(HerramientasFecha.obtenInicioDia(fechaInicioFondoDate.getTime()));
                                    }else{
                                        objPeriodo.setFechaInicio(HerramientasFecha.obtenPrimerDiaMes(fechaInicioFondoDate).getTime());
                                    }


				  if(i==numeroMeses)
				  {
					  objPeriodo.setFechaFin(HerramientasFecha.obtenFinDia(fechaSeleccionada));
				  }
				  else
				  {
					  objPeriodo.setFechaFin(HerramientasFecha.obtenUltimoDiaMes(fechaInicioFondoDate).getTime());
				  }
				  objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodo(fechaInicioFondoDate)+ " " + HerramientasFecha.obtenAnio(fechaInicioFondoDate.getTime()));
				  periodos.addElement(objPeriodo);
				  fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaMesSiguiente(fechaInicioFondoDate);
			  }


                fechaInicioFondoTemp = sis.neg.HerramientasFecha.adicionaDiasAFecha(new Date(Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 3))),0).getTime() ;
		fechaInicioFondoDate = new java.util.Date(fechaInicioFondoTemp);

			  for (int i=0; i<=numeroMeses; i++)
			  {
				  ObjPeriodo objPeriodo = new ObjPeriodo();
				  objPeriodo.setFechaInicio(fechaInicioFondoDate.getTime());
				  if(i==numeroMeses)
				  {
					  objPeriodo.setFechaFin(HerramientasFecha.obtenFinDia(fechaSeleccionada));
				  }
				  else
				  {
					  objPeriodo.setFechaFin(HerramientasFecha.obtenUltimoDiaMes(fechaInicioFondoDate).getTime());
				  }
				  objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodo(fechaInicioFondoDate)+ " " + HerramientasFecha.obtenAnio(fechaInicioFondoDate.getTime()));
				  periodos2.addElement(objPeriodo);
				  fechaInicioFondoDate = HerramientasFecha.obtenPrimerDiaMesSiguiente(fechaInicioFondoDate);
			  }

                //Para los movimientos informativos
                Hashtable totalesPorPeriodoInfo     = null;
                ObjSaldosMovimientosFA osmfaSTInfo  = null;
                Vector saldosPeriodosInfo           = null;
                int numeroMesesInfo = HerramientasFecha.calculaNumeroMeses(new Date(Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 3))),new Date(Long.parseLong((String)parametros.get("166"))));
                Vector periodosInfo = new Vector();

                if(((String)parametros.get("165")).equals("Si")){

                Date fechaOrigen = new Date(Long.parseLong(new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(idGrupo, 3)));

		for (int i=0; i<=numeroMesesInfo; i++)
		{
			ObjPeriodo objPeriodo = new ObjPeriodo();
			objPeriodo.setFechaInicio(HerramientasFecha.obtenPrimerDiaMes(fechaOrigen).getTime());
			if(i==numeroMeses)
			{
				objPeriodo.setFechaFin(HerramientasFecha.obtenFinDia(Long.parseLong((String)parametros.get("166"))));
			}
			else
			{
				objPeriodo.setFechaFin(HerramientasFecha.obtenUltimoDiaMes(fechaOrigen).getTime());
			}
			objPeriodo.setPeriodo(HerramientasFecha.obtenPeriodo(fechaOrigen)+ " " + HerramientasFecha.obtenAnio(fechaOrigen.getTime()));
			periodosInfo.addElement(objPeriodo);
			fechaOrigen = HerramientasFecha.obtenPrimerDiaMesSiguiente(fechaOrigen);
		}
                }
                //Fin Para los movimientos informativos

                    //Para obtener el rendimiento
    long fechaPrimerMovimiento = sis.neg.HerramientasFecha.obtenInicioDia(new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMinimaFechaMovimientos(idGrupo,plan));
    Hashtable resultadoPeriodos3 = new sis.neg.NegReporteFiniquito().obtenerPeriodosReporte((String)parametros.get("70"), fechaPrimerMovimiento, fechaSeleccionada);

    Hashtable resultadoPeriodosNormal = new sis.neg.NegReporteFiniquito().obtenerPeriodosReporteNormal((String)parametros.get("70"), fechaPrimerMovimiento, fechaSeleccionada);
    String cadFechaInicioNormal = (String)resultadoPeriodosNormal.get("cadFechaInicio");
    String cadFechaFinNormal = (String)resultadoPeriodosNormal.get("cadFechaFin");

    Vector periodos3 = (Vector)resultadoPeriodos3.get("VectorPeriodos");
    String cadFechaInicio3 = (String)resultadoPeriodos3.get("cadFechaInicio");
    String cadFechaFin3 = (String)resultadoPeriodos3.get("cadFechaFin");

    
      for (int participanteActual = 0; participanteActual < listaParticipantesYCuentas[0].size(); participanteActual++) {
		  objParticipante = (ObjParticipante) listaParticipantesYCuentas[0].elementAt(participanteActual);
		  int idParticipante = objParticipante.getIdParticipante();
                double porcentajeIntTot = 0;

		  if(objParticipante!=null){


			  ObjCuenta objCuenta = (ObjCuenta) listaParticipantesYCuentas[1].elementAt(participanteActual);
			  int est = objCuenta.getEstatus();

			  String estatus = "";
			  if(est==1){ estatus = "Activo"; }
			  else if(est==2){ estatus = "No aportó"; }
			  else if(est==3){ estatus = "Liquidado"; }
			  else if(est==311){
				  estatus = "Fallecimiento";
			  }else if(est==301){
				  estatus = "Baja en la entidad donde presta servicios";
			  }else if(est==302){
				  estatus = "Transferencia a otra entidad";
			  }else if(est==303){
				  estatus = "Renuncia al Plan";
			  }else if(est==304){
				  estatus = "Promoción a nivel mas alto";
			  }else if(est==305){
				  estatus = "Licencia sin goce de sueldo";
			  }else if(est==306){
				  estatus = "Enfermedad que cauce que el trabajador deje de pecibir salario";
			  }else if(est==307){
				  estatus = "Incorporación al Plan de Retiro Voluntario";
			  }else if(est==308){
				  estatus = "Disolución o extinción de la entidad donde presta servicios el participante";
			  }else if(est==309){
				  estatus = "Incapacidad total y permanente";
			  }else if(est==310){
				  estatus = "Baja Voluntaria";
			  }else if(est==312){
				  estatus = "Jubilado";
			  } else if(est==313){
				  estatus = "Baja Obligatoria";
			  }


			  Hashtable totalesPorPeriodo = negReporteFiniquito.obtenTotalesParticipantePorPorPeriodo2(periodos,idParticipante,tipoUsuario, objCuenta,new String(valoresReporte),parametros,plan,idGrupo,1);
			  Hashtable totalesPorPeriodo2 = negReporteFiniquito.obtenTotalesParticipantePorPorPeriodo2(periodos2,idParticipante,tipoUsuario, objCuenta,new String(valoresReporte),parametros,plan,idGrupo,1);

                          ObjSaldosMovimientosFA osmfaST	= (ObjSaldosMovimientosFA)totalesPorPeriodo.get("totalesAcumulados");
                          ObjSaldosMovimientosFA osmfaST2	= (ObjSaldosMovimientosFA)totalesPorPeriodo2.get("totalesAcumulados");

                          Vector saldosPeriodos						= (Vector)totalesPorPeriodo.get("saldosPeriodos");
			  String movimientosExistentes				= (String)totalesPorPeriodo.get("movimientosExistentes");

                          //Para los movimientos informativos
                          if(((String)parametros.get("165")).equals("Si")){
                            totalesPorPeriodoInfo   = negReporteFiniquito.obtenTotalesParticipantePorPorPeriodo2Info(periodosInfo,idParticipante,tipoUsuario,objCuenta,new String(valoresReporte),parametros,plan,objParticipante.getIdGrupo(),objParticipante.getIdStatus());
                            osmfaSTInfo             = (ObjSaldosMovimientosFA)totalesPorPeriodoInfo.get("totalesAcumulados");
                            saldosPeriodosInfo      = (Vector)totalesPorPeriodoInfo.get("saldosPeriodos");
                          }
                          //Fin Para los movimientos informativos

			  String clasificacionActual = " ";

			  //Clasificacion de Tipo de nomina
			  if(resultadoParam_93){
				  /////String cadenaClasificacion=new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfaST,paramClasificacion);
                                
                                if(((String)parametros.get("185")).equals("Si")){
                                    hashClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipanteSeg(osmfaST,paramClasificacion,objParticipante.getIdGrupo(),parametros,numeroSegmentosS);
                                    cadenaClasificacion = (String)hashClasificacion.get("msgSegmento");
                                }else{
                                    cadenaClasificacion = new sis.neg.NegClasificacion().obtieneClasificacionParticipante(osmfaST,paramClasificacion);
                                }


                                  if(!cadenaClasificacion.equals("")){
					  clasificacionActual +="Clasificación"+ cadenaClasificacion;
				  }
			  }
			  long fechaLiquidacion = ((Long)listaParticipantesYCuentas[2].elementAt(participanteActual)).longValue();

			  if(((String)parametros.get("66")).equals("Si") & (fechaLiquidacion < fechaFinFondo)){
				  osmfaST.intPrestamo = 0;
			  }else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
				  osmfaST.intPrestamo = 0;
			  }


                          String rendimiento = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().obtenerRendimientoParticipante(idGrupo, objCuenta.getIdCuenta(), cadFechaInicioNormal, cadFechaFinNormal);

                         StringTokenizer lineaPartida = null;
                                 
                         if(null != rendimiento){
                            lineaPartida = new StringTokenizer(rendimiento, ",");
                         }

                         //double saldoRecuadro = ((ObjSaldosMovimientosFA) ejbMovimientosRemote.obtenSaldosParticipanteFA(objParticipante.getIdParticipante(), objParticipante.getIdGrupo())).getSaldosBrutosCompuestos();

                         ObjSaldosMovimientosFA objSR = (ObjSaldosMovimientosFA) ejbMovimientosRemote.obtenSaldosParticipanteFA(objParticipante.getIdParticipante(), objParticipante.getIdGrupo());
                        
                         
                         
                        DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
                        if(((String)parametros.get("59")).equals("6")){
                            datInformacionParticipante = ejbParticipantes.traeInformacionParticipante(objParticipante.getIdParticipante());
                        }
                         
                         double saldoRecuadro = objSR.getSaldoTot() ;
                        /*Si la empresa liquida sin intereses*/
                        if(((String)(parametros.get("25"))).equals("No")){
                            saldoRecuadro = objSR.getSaldoSinIntereses() ;
                        }
			  if((tipoArchivoAportacion).equals("4")){
                %>
                
                <%@ include file="../participantesReportes/pagReporteFiniquitoTodosParticipantesSourceFonac.jsp" %>
                
              <%}else{%>
                <!--
			    <div style="width: 20cm">
				  <IMG src="<%= imagenesurl + "logos/plecaSuperior.gif"%>" width="770" height="38" alt="">
			    </div>-->
                <table  width="100%" border="0">
                  <TR><%lineasBrake++;%>
                    <TD width="33%" colspan="1" align="left">
                      <IMG src="<%= imagenesurl + "logos/logoPluri.gif"%>" alt="">
                    </TD>
                    <%//Para los reporte de excel
                    if("xls".equals(tipoDeDescarga)){
                      out.print("<td>&nbsp;<td/>");
                    }
                    %>
                    <td  width="33%" align="center"  class="imprimir_movimientos_negrita">
                        <%if(((String)parametros.get("173")).equals("Si")){%><%=nombreEmpresa%><%}%><br/>
                      <%if((tipoUsuario==3 | tipoUsuario==4) | esParticipante.equals("true")){%>
                        Estado de Cuenta Individual<%lineasBrake++;%><br/>
                      <%}else{%>
                        <%lineasBrake++;%><%=parametros.get("149")%><br/>
                      <%}%>
                      <%lineasBrake++;%><%=textoPlan%><br/>
                      <%if(resultadoParam_93){%>
                        <%lineasBrake++;%><%=clasificacionActual%><br/>
                      <%}%>
                      <%=objParticipante.getNombre()%>
                    </td>
                    <TD width="33%" align="right" colspan="1">
                      <IMG src=<%=dirInterno + nombresImagenes.get(""+objParticipante.getIdGrupo())%> alt="">
                    </TD>
                  </TR>
                  <%//Para los reporte de excel
                  if("xls".equals(tipoDeDescarga)){
                    out.print("<tr><td>&nbsp;<br/><br/><br/><td/><td>&nbsp;</td></tr>");
                    lineasBrake+=3;
                  }
				  %>
                  <TR><%lineasBrake++;%>
                    <%//Para los reporte de excel
                    if("xls".equals(tipoDeDescarga)){
                      out.print("<td>&nbsp;<td/><td>&nbsp;</td><td>&nbsp;</td>");
                    }
                    %>
                    <TD colspan="5" align="right">
                      <table  border="0"  >
                        <tr><%lineasBrake++;%>
                          <td align="right" >
                            <table  border="0" class="tabla_borde_marco" cellspacing="0" bordercolor="#000000" bordercolorlight="#000000" bordercolordark="#000000">
                              <tr><%lineasBrake++;%>
                                <td >
                                  <table border="0" cellspacing="0">
                                    <tr><%lineasBrake++;%>
                                      <td width="62%" class="imprimir_movimientos">N&uacute;mero de empleado:</td>
                                      <td width="38%" align="right" class="imprimir_movimientos"><%=objParticipante.getClave()%></td>
                                    </tr>
                                      <tr><%lineasBrake++;%>
                                        <td width="62%" class="imprimir_movimientos">Estatus:</td>
                                        <td width="38%" align="right" class="imprimir_movimientos"><%=estatus%></td>
                                      </tr>
                                    <tr><%lineasBrake++;%>
                                      <td width="62%" class="imprimir_movimientos">Fecha de inicio <%=textoRecuadro%>:</td>
                                      <td width="38%" align="right" class="imprimir_movimientos"><%=HerramientasFecha.fechaDiaMesAnio(HerramientasFecha.convierteCadenaADate(HerramientasFecha.convierteLongACadenaCorta(objParticipante.getFechaIngreso())))%></td>
                                    </tr>
                                    <tr><%lineasBrake++;%>
                                        
                                    <%if(((String)parametros.get("59")).equals("6")){%>
                                    <tr>
                                        <td width="62%" class="imprimir_movimientos">Programa de inversión:</td>
                                        <td width="38%" align="right" class="imprimir_movimientos"><%=(String)parametros.get("211")%></td>
                                    </tr>
                                    <tr>
                                        <td width="62%" class="imprimir_movimientos">Tipo de plan:</td>
                                        <td width="38%" align="right" class="imprimir_movimientos"><%=datInformacionParticipante.getTipoDePlan()%></td>
                                    </tr>
                                    <tr>
                                        <td width="62%" class="imprimir_movimientos">Contrato:</td>
                                        <td width="38%" align="right" class="imprimir_movimientos"><%=datInformacionParticipante.getContrato()%></td>
                                    </tr>
                                    <tr>
                                        <td width="62%" class="imprimir_movimientos">Año de maduración:</td>
                                        <td width="38%" align="right" class="imprimir_movimientos"><%=datInformacionParticipante.getAnioDeMaduracion()%></td>
                                    </tr>
                                    <%}%> 
                                        
                                      <%if(tipoUsuario==3 || tipoUsuario==4  || esParticipante.equals("true")){%>
                                        <td width="62%" class="imprimir_movimientos">Saldo Disponible:</td>
                                      <%}else{%>
                                        <td width="62%" class="imprimir_movimientos">Saldo a liquidar:</td>
                                      <%}%>
                                      <%if(est==1 || est==312){%>
                                        <td width="38%" align="right" class="imprimir_movimientos"><%=df.format(saldoRecuadro)%></td>
                                      <%}else{%>
                                        <td width="38%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST.liquidacion)%></td>
                                      <%}%>
                                    </tr>
                                  </table>
                                </td>
                              </tr>
                            </table>
                          </td>
                        </tr>
                      </table>
                    </TD>
                  </TR>
                </table>
                <%//Para los reporte de excel
                if("xls".equals(tipoDeDescarga)){
                  out.print("<br/><br/>");
                  lineasBrake+=2;
                }
                %>
                <!-- *****************************TERMINA  ENCABEZADO DEL REPORTE INDIVIFUAL(TEXTOS PLANOS)   -->
                <!-- *****************************ENCABEZADO DEL REPORTE INDIVIFUAL(VALORES DE REPORTES (SI-NO))   -->
                <!-- *****************************SE FORMATEAN LOS COLSPAN DE LOS ENCABEZADOS    -->
                <table  class="tabla_borde" width="100%" cellspacing="0">
                <%
                int colSpanApo = 0;
                int colSpanInt = 0;
                int colSpanPre = 0;
                int colSpanRet = 0;
                int colSpanPagoExcedido = 0;
                int colSpanMovs = 0;
                int colSpanComisiones = 0;
                int colSpanPrimas =0;
                int colSpanIngresos = 0;
                int colSpanEgresos = 0;
                int colSpanTotalRecibido = 0;
                double interesSolectron=0;
                /*APORTACIONES*/
                if(valoresReporte[0]=='1') {colSpanApo++;colSpanIngresos++;}
                if(valoresReporte[2]=='1') {colSpanApo++;colSpanIngresos++;}
                if(valoresReporte[4]=='1') {colSpanApo++;colSpanIngresos++;}
                if(((tipoArchivoAportacion).equals("3") && valoresReporte[23]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[23]=='1' & plan.equals("4"))) {colSpanApo++;colSpanIngresos++;}
                if(valoresReporte[6]=='1') {colSpanApo++;colSpanIngresos++;}
                /*INTERESES*/
                if(valoresReporte[1]=='1') {colSpanInt++;colSpanIngresos++;}
                if(valoresReporte[3]=='1') {colSpanInt++;colSpanIngresos++;}
                if(valoresReporte[5]=='1') {colSpanInt++;colSpanIngresos++;}
                if(((tipoArchivoAportacion).equals("3") && valoresReporte[24]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[24]=='1' & plan.equals("4"))) {colSpanInt++;colSpanIngresos++;}
                if(valoresReporte[7]=='1') {colSpanInt++;colSpanIngresos++;}
                // para solectron
                if(resultSolectron >= 0){ colSpanInt=1;  colSpanIngresos=colSpanIngresos-2; }
                //if(valoresReporte[31]=='1') {colSpanInt++;colSpanIngresos++;}
                /*TOTAL RECIBIDO*/
                if(valoresReporte[21]=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
                if(valoresReporte[19]=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
                if(valoresReporte[20]=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
                if(valoresReporte[26]=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
                if(valoresReporte[27]=='1') {colSpanTotalRecibido++;colSpanIngresos++;}
                if(valoresReporte[38]=='1') {colSpanTotalRecibido++;colSpanIngresos++;}//Premio al Ahorro
                /*PRESTAMOS*/
                if(valoresReporte[8]=='1') {colSpanPre++;colSpanEgresos++;}
                if(valoresReporte[9]=='1') {colSpanPre++;colSpanEgresos++;}
                if(valoresReporte[10]=='1') {colSpanPre++;colSpanEgresos++;}
                if(valoresReporte[11]=='1') {colSpanPre++;colSpanEgresos++;}
                if(valoresReporte[12]=='1') {colSpanPre++;colSpanEgresos++;}
                if(valoresReporte[13]=='1') {colSpanPre++;colSpanEgresos++;}
                if(valoresReporte[25]=='1') {colSpanPre++;colSpanEgresos++;}
                /*PRIMA*/
                if(valoresReporte[34]=='1') {colSpanPrimas++;colSpanEgresos++;}
                /*COMISIONES*/
                //System.out.println("est: " + est);
                if(((tipoArchivoAportacion).equals("3") && valoresReporte[33]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[33]=='1' & plan.equals("4"))) {colSpanComisiones++;colSpanEgresos++;}
                if(valoresReporte[35]=='1') {colSpanComisiones++;colSpanEgresos++;}
                if(valoresReporte[36]=='1' & !(est == 1 | est == 2)) {colSpanComisiones++;colSpanEgresos++;}
                if(valoresReporte[37]=='1') {colSpanComisiones++;colSpanEgresos++;}
                if(valoresReporte[54]=='1') {colSpanComisiones++;colSpanEgresos++;}
                if(valoresReporte[55]=='1') {colSpanComisiones++;colSpanEgresos++;}
                if(valoresReporte[56]=='1') {colSpanComisiones++;colSpanEgresos++;}
                if(valoresReporte[57]=='1') {colSpanComisiones++;colSpanEgresos++;}
                if(valoresReporte[39]=='1') {colSpanComisiones++;colSpanEgresos++;}
                /*RETIROS*/
                if(valoresReporte[14]=='1' ) {colSpanRet++;colSpanEgresos++;}
                if(valoresReporte[15]=='1') {colSpanRet++;colSpanEgresos++;}
                if(valoresReporte[22]=='1') {colSpanRet++;colSpanEgresos++;}
                if(valoresReporte[43]=='1') {colSpanRet++;colSpanEgresos++;}
                if(((tipoArchivoAportacion).equals("3") && valoresReporte[32]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[32]=='1' & plan.equals("4"))) {colSpanRet++;colSpanEgresos++;}
                if(valoresReporte[16]=='1') {colSpanRet++;colSpanEgresos++;}
                
                if(valoresReporte[47]=='1') {colSpanRet++;colSpanEgresos++;}
                if(valoresReporte[48]=='1') {colSpanRet++;colSpanEgresos++;}
                if(valoresReporte[49]=='1') {colSpanRet++;colSpanEgresos++;}
                if(valoresReporte[50]=='1') {colSpanRet++;colSpanEgresos++;}
                if(valoresReporte[51]=='1') {colSpanRet++;colSpanEgresos++;}
                if(valoresReporte[52]=='1') {colSpanRet++;colSpanEgresos++;}
                if(valoresReporte[53]=='1') {colSpanRet++;colSpanEgresos++;}
                
                //System.out.println("colSpanComisxiones:" + colSpanComisiones);
                /*TRANSITO*/
                if(valoresReporte[17]=='1') {colSpanMovs++;colSpanEgresos++;}
                if(valoresReporte[18]=='1') {colSpanMovs++;colSpanEgresos++;}
                /*Recuperacion De Prestamos or Liquidciones*/
                //if(valoresReporte[30]=='1') colSpanInt++;//
                //System.out.println("colSpanInt: " + colSpanInt);
                %>
                <!-- *************************************** SE FORMATEAN LOS ENCABEZADOS CON LOS VALORES EN LAS REGLAS DE LOS REPORTES -->
                <tr><%lineasBrake++;%>
                  <td rowspan="4"   bgcolor="#1369A2" align="center" class="imprimir_titulos">PERIODO</td>
                  <%valorColspan++;%>
                  <%if(colSpanIngresos>0){
                    colSpanIngresos++;%>
                    <td colspan="<%=colSpanIngresos%>"  bgcolor="#1369A2" align="center" class="imprimir_titulos">INGRESOS</td>
                  <%}%>
                  <%if(colSpanEgresos>0){
                    colSpanEgresos++;%>
                    <td colspan="<%=colSpanEgresos%>"   bgcolor="#1369A2" align="center" class="imprimir_titulos">EGRESOS</td>
                  <%}%>
                  <%if(valoresReporte[40]=='1'){%>
                        <td rowspan="4"  align="center"  bgcolor="#1369A2" class="imprimir_titulos"><%=textoSaldo%></td>
                    <%}%>
                  <%if( (((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2")) & ((String)parametros.get("178")).equals("Si")){%>
                  <td rowspan="4"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">PORCENTAJE DE INVERSION</td>
                  <%}%>
                </tr>
                <tr><%lineasBrake++;%>
                  <%valorColspan++;valorColspan++;%>
				  <%if(colSpanApo>0){%>
                    <td colspan="<%=colSpanApo%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">APORTACIONES</td>
				  <%}%>
                  <%if(colSpanInt>0){
                      if (isSolectron){
                        if(valoresReporte[31]=='1'){colSpanInt=1;}
                        %>
                        <td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">INTERESES</td>
                      <% }else{%>
                        <td colspan="<%=colSpanInt%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">INTERESES DEVENGADOS</td>
                      <%}%>
                  <%}if(colSpanTotalRecibido>0){%>
                    <td colspan="<%=colSpanTotalRecibido%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">TOTAL RECIBIDO</td>
                  <%}%>
                  <td rowspan="3"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO FINAL INGRESOS</td>
                  <%valorColspan++;%>
		  <%if(colSpanPre>0){%>
                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                        <td colspan="<%=colSpanPre%>" bgcolor="#1369A2" align="center"  rowspan="2" class="imprimir_titulos">PRESTAMOS</td>
                    <%} else {%>
                        <td colspan="<%=colSpanPre-1%>" bgcolor="#1369A2" align="center"  rowspan="2" class="imprimir_titulos">PRESTAMOS</td>
                    <%}%>
                  <%} if(colSpanComisiones>0){%>
                  <%if(((String)(parametros.get("199"))).equals("No")){%>
                    <td colspan="<%=colSpanComisiones%>" rowspan="2"  bgcolor="#1369A2" align="center" class="imprimir_titulos">COMISIONES </td>
                  <%} else {%>
                    <td colspan="<%=colSpanComisiones+1%>" rowspan="2"  bgcolor="#1369A2" align="center" class="imprimir_titulos">COMISIONES </td>
                  <%}%>
                  <%}if(colSpanPrimas>0){%>
                    <td colspan="<%=colSpanPrimas%>" rowspan="3" bgcolor="#1369A2" align="center" class="imprimir_titulos">PRIMA SEGURO DE VIDA</td>
                  <%}if(colSpanRet>0){%>
                    <td colspan="<%=colSpanRet%>" bgcolor="#1369A2" align="center" rowspan="2" class="imprimir_titulos">RETIROS</td>
                  <%}%>
                  <%if(colSpanMovs>0){%>
                    <td colspan="<%=colSpanMovs%>" bgcolor="#1369A2" align="center"  rowspan="2" class="imprimir_titulos">MOVIMIENTOS EN TRANSITO</td>
                  <%}%>
                  <%if(colSpanEgresos>=1){%>
                    <td rowspan="3"  align="center"  bgcolor="#1369A2" class="imprimir_titulos">SALDO FINAL EGRESOS</td>
                  <%}
                  valorColspan++;valorColspan++; %>
                </tr>
                <tr>
                  <%
                  if((plan.equals("3") & tipoArchivoAportacion.equals("3"))|plan.equals("4")){
                    ap1=" " + (String)parametrosEtiquetas.get("1001");
                    ap2=" " + (String)parametrosEtiquetas.get("1002");
                    ap3=" " + (String)parametrosEtiquetas.get("1003");
                    ap4=" " + (String)parametrosEtiquetas.get("1026");
                  }else{
                    ap1 =" Empresa";
                    ap2 =" Participante";
                    ap3 =" Voluntaria";
                  }
                  %>
                  <tr><%lineasBrake++;%>
                    <%if(valoresReporte[0]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2"class="imprimir_titulos" ><%=ap1%></td>
                      <%valorColspan++;
                    } if(valoresReporte[2]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap2%></td>
                      <%valorColspan++;
                    } if(valoresReporte[4]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap3%></td>
                      <%valorColspan++;
                    }if(((tipoArchivoAportacion).equals("3") && valoresReporte[23]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[23]=='1' & plan.equals("4"))){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap4%></td>
                      <%valorColspan++;
                    }if(valoresReporte[6]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Total</td>
                      <%valorColspan++;
                    }%>
                    <% if (isSolectron){ %>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Total</td>
                      <%valorColspan++;
                    }else{
                        if(valoresReporte[1]=='1'){%>
                          <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap1%></td>
                          <%valorColspan++;
                        } if(valoresReporte[3]=='1'){%>
                          <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap2%></td>
                          <%valorColspan++;
                        } if(valoresReporte[5]=='1'){%>
                          <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap3%></td>
                          <%valorColspan++;
                        } if(((tipoArchivoAportacion).equals("3") && valoresReporte[24]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[24]=='1' & plan.equals("4"))){%>
                          <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap4%></td>
                          <%valorColspan++;
                        }if(valoresReporte[7]=='1'){%>
                        <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Total</td>
                        <%}%>
                    <%}%>
                    <%if(valoresReporte[21]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Recibidos por Préstamos </td>
                      <%valorColspan++;
                    }valorColspan++; %>
                    <%-- Inician columnas que no deben aparecer si el usuario es de caja de ahorro--%>
                    <% if(valoresReporte[19]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Pago Excedido</td>
                      <%valorColspan++;
                    } if(valoresReporte[20]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Interés de Pago Excedido</td>
                      <%valorColspan++;
                    }if(valoresReporte[26]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Por diferencia en Liquidacion</td>
                      <%valorColspan++;
                    }if(valoresReporte[38]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Premio al Ahorro</td>
                      <%valorColspan++;
                    }if(valoresReporte[27]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Total</td>
                      <%valorColspan++;
                    }if(valoresReporte[8]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Prestamos</td>
                      <%valorColspan++;
                    } if(valoresReporte[9]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Interés sobre Prestamos </td>
                      <%valorColspan++;
                    }if(valoresReporte[10]=='1'){%>
                        <%if(((String)(parametros.get("199"))).equals("No")){%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Comisión de Préstamo</td>
                            <%valorColspan++;%>
                        <%}
                    } if(valoresReporte[11]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Pago Capital</td>
                      <%valorColspan++;
                    } if(valoresReporte[12]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Pago Intereses</td>
                      <%valorColspan++;
                    } if(valoresReporte[13]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Total Pagos</td>
                      <%valorColspan++;
                    } if(valoresReporte[25]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Total</td>
                      <%valorColspan++;
                    } if(valoresReporte[33]=='1' & !(tipoUsuario==3 | tipoUsuario==4)){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Depósito Extraordinario</td>
                      <%valorColspan++;
                    } if(valoresReporte[37]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=(String)parametros.get("206")%></td>
                      <%valorColspan++;
                    } if(valoresReporte[54]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=(String)parametros.get("207")%></td>
                      <%valorColspan++;
                    } if(valoresReporte[55]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=(String)parametros.get("208")%></td>
                      <%valorColspan++;
                    } if(valoresReporte[56]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=(String)parametros.get("209")%></td>
                      <%valorColspan++;
                    } if(valoresReporte[57]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=(String)parametros.get("210")%></td>
                      <%valorColspan++;
                    } if(valoresReporte[39]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Retiro</td>
                      <%valorColspan++;
                    } if(valoresReporte[10]=='1'){
                          if(((String)(parametros.get("199"))).equals("Si")){
                              %> <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Préstamo</td> <%
                              valorColspan++;
                          }
                    } if(valoresReporte[36]=='1' & !(est == 1 | est == 2)) {%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Liquidación</td>
                      <%valorColspan++;
                    }if(valoresReporte[35]=='1' & colSpanComisiones >=1){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Total</td>
                      <%valorColspan++;
                    }if(valoresReporte[14]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap1 %></td>
                      <%valorColspan++;
                    } if(valoresReporte[15]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap2 %></td>
                      <%valorColspan++;
                    } if(valoresReporte[22]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap3 %></td>
                      <%valorColspan++;
                    } if(valoresReporte[43]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Pago Excedido</td>
                      <%valorColspan++;
                    } if(valoresReporte[32]=='1' & !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" ><%=ap4%></td>
                      <%valorColspan++;
                    }

                    if(valoresReporte[47]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Intereses <%=ap1%></td>
                      <%valorColspan++;
                    }if(valoresReporte[48]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Intereses <%=ap2%></td>
                      <%valorColspan++;
                    }if(valoresReporte[49]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Intereses <%=ap3%></td>
                      <%valorColspan++;
                    }if(valoresReporte[50]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Intereses Pago Excedido</td>
                      <%valorColspan++;
                    }if(valoresReporte[51]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Intereses Rec. por Pr&eacute;stamos</td>
                      <%valorColspan++;
                    }if(valoresReporte[52]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Intereses Rec. por Liquidaci&oacute;n</td>
                      <%valorColspan++;
                    }if(valoresReporte[53]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Premio al Ahorro</td>
                      <%valorColspan++;
                    }
                    
                    if(valoresReporte[16]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Total</td>
                      <%valorColspan++;
                    }if(valoresReporte[17]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Capital</td>
                      <%valorColspan++;
                    } if(valoresReporte[18]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_titulos" >Intereses</td>
                      <%valorColspan++;
                      valorColspan++;
                      valorColspan++;
                      valorColspan++;
                      valorColspan++;
                    }	%>
                    <%-- Terminan columnas que no deben aparecer si el usuario es de caja de ahorro--%>
                  </tr>
                  <%String color="";
                  boolean verificaPrimerMes = false;
                  double verificaSaldo = 0.0;
                  /*Linas para la descripcion del XML de Excel*/
                  descripXMLExcel += "       <x:RowBreak>"+
                                     "        <x:Row>";



                  if(((String)parametros.get("165")).equals("Si")){
                  for(int i=0;i<periodosInfo.size();i++)
                  {
                    //ObjPeriodo objPeriodo = new ObjPeriodo();
                    ObjPeriodo objPeriodo = (ObjPeriodo)periodosInfo.elementAt(i);
                    ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)saldosPeriodosInfo.elementAt(i);
                    color="bgcolor=\"#A5A0AD\"";
                    verificaSaldo += osmfa.getSaldo();
                    if(verificaSaldo != 0)verificaPrimerMes = true;
                    if(verificaPrimerMes){
                      
                      %>
                      <tr><%lineasBrake++;%>
                        <td   <%=color%> class="imprimir_campos" ><%=objPeriodo.getPeriodo()%></td>
                        <%if(valoresReporte[0]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.apoEmpresa)%></td>
                        <%}if(valoresReporte[2]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.apoEmpleado)%></td>
                        <%}if(valoresReporte[4]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.apoVoluntaria)%></td>
                        <%}if(((tipoArchivoAportacion).equals("3") && valoresReporte[23]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[23]=='1' & plan.equals("4"))){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.aportacionExtraordinaria)%></td>
                        <%}if(valoresReporte[6]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.saldoAportaciones)%></td>
                        <%}else if(valoresReporte[6]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.saldoAportaciones)%></td>
                        <%}
                        if(((String)parametros.get("66")).equals("Si") & (fechaLiquidacion < fechaFinFondo)){
                          osmfa.intPrestamo = 0;
                          osmfa.saldoALiquidar -= osmfa.intPrestamo;
                        }else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
                          osmfa.intPrestamo = 0;
                          osmfa.saldoALiquidar -= osmfa.intPrestamo;
                        }else if (isSolectron){
                          interesSolectron=osmfa.saldoIntereses-osmfa.intPrestamo;
                          osmfa.saldoALiquidar -= osmfa.intPrestamo;
                        }
                        if (isSolectron){
                          %>
                          <td  align="center"  <%=color%>class="imprimir_campos" ><%=df.format(interesSolectron)%></td>
                        <%}else{ %>
                          <%if(valoresReporte[1]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intApoEmpresa)%></td>
                          <%}if(valoresReporte[3]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intApoEmpleado)%></td>
                          <%}if(valoresReporte[5]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intApoVoluntaria)%></td>
                          <%}if(((tipoArchivoAportacion).equals("3") && valoresReporte[24]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[24]=='1' & plan.equals("4"))){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intAportacionExtraordinaria)%></td>
                          <%}
                          if(((tipoArchivoAportacion).equals("3") && valoresReporte[7]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[7]=='1' & plan.equals("4"))){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.saldoIntereses)%></td>
                          <%}else if (valoresReporte[7]=='1') {%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.saldoIntereses)%></td>
                          <%}%>
                        <%}
                        if(valoresReporte[21]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intRecibidosPorPrestamo)%></td>
                        <%}if(valoresReporte[19]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.pagoExcedido)%></td>
                        <%}
                        if(valoresReporte[20]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intPagoExcedido)%></td>
                        <%}if(valoresReporte[26]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intRecPorDifLiquidacion)%></td>
                        <%}if(valoresReporte[38]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.premioAlAhorro)%></td>
                        <%}if(valoresReporte[27]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getTotalRecibido())%></td>
                        <%}
                        if((tipoArchivoAportacion).equals("3") && !(tipoUsuario==3 || tipoUsuario==4)){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.saldoTotalDelFondo + osmfa.getTotalRecibido())%></td>
                        <%}else{%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.saldoTotalDelFondo + osmfa.getTotalRecibido())%></td>
                        <%}
                        if(valoresReporte[8]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.prestamo)%></td>
                        <%}if(valoresReporte[9]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intPrestamo)%></td>
                        <%}if(valoresReporte[10]=='1'){%>
                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comision)%></td>
                            <%}%>
                        <%}if(valoresReporte[11]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.prepagoCapital)%></td>
                        <%}if(valoresReporte[12]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.prepagoIntereses)%></td>
                        <%}if(valoresReporte[13]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoPrepago())%></td>
                        <%} if(valoresReporte[25]=='1'){%>
                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoPrestamos())%></td>
                            <%} else {%>
                                <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoPrestamos()-osmfa.comision)%></td>
                            <%}%>
                        <%} if(((tipoArchivoAportacion).equals("3") && valoresReporte[33]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[33]=='1' & plan.equals("4"))){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comisionDepositosExtr)%></td>
                        <%} if(valoresReporte[37]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comisionAdministracion)%></td>
                        <%} if(valoresReporte[54]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comision2)%></td>
                        <%} if(valoresReporte[55]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comision3)%></td>
                        <%} if(valoresReporte[56]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comision4)%></td>
                        <%} if(valoresReporte[57]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comision5)%></td>
                        <%} if(valoresReporte[39]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comisionRetiro)%></td>
                        <%} if(valoresReporte[10]=='1'){%>
                            <%if(((String)(parametros.get("199"))).equals("Si")){%>
                                <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comision)%></td>
                            <%}%>
                        <%} if(valoresReporte[36]=='1' & !(est == 1 | est == 2)){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comisionLiquidacion)%></td>
                        <%} if(valoresReporte[35]=='1' & colSpanComisiones>=1){%>
                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoComisiones())%></td>
                            <%} else {%>
                                <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoComisiones()+osmfa.comision)%></td>
                            <%}%>
                        <%}
                        if(valoresReporte[34]=='1' & (tipoArchivoAportacion).equals("3")){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comisionSeguro)%></td>
                        <%} if(valoresReporte[14]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.retiroEmpresa)%></td>
                        <%}if(valoresReporte[15]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.retiroParticipante)%></td>
                        <%}if(valoresReporte[22]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.retiroParticipanteVol)%></td>
                        <%}if(valoresReporte[43]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.retiroPagoExcedido)%></td>
                        <%}if(valoresReporte[32]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.retiroExtraordinarias)%></td>
                        <%}
                        
                        if(valoresReporte[47]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntEmpresa)%></td>
			<%}if(valoresReporte[48]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntEmpleado)%></td>
			<%}if(valoresReporte[49]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntEmpleadoVol)%></td>
			<%}if(valoresReporte[50]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntPagoExcedido)%></td>
			<%}if(valoresReporte[51]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntRecXPres)%></td>
			<%}if(valoresReporte[52]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntRecXLiq)%></td>
			<%}if(valoresReporte[53]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroPremioAlAhorro)%></td>
			<%}
                            
                        if(valoresReporte[16]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoRetiro())%></td>
                        <%}else
                          if(valoresReporte[16]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoRetiro())%></td>
                          <%}if(valoresReporte[17]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.movTransito)%></td>
                          <%}if(valoresReporte[18]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intMovTransito)%></td>
                          <%}if(colSpanEgresos>=1 && !(tipoUsuario==3 || tipoUsuario==4)){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones())%></td>
                          <%}if(valoresReporte[41]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.saldoALiquidar)%></td>
                          <%}else if(colSpanEgresos>=1){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones())%></td>
                            
                          <%}%>
                          <%if(valoresReporte[40]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.saldoALiquidar)%></td>
                          <%}%>

                      </tr>
                    <%}
                  }}
                  %>



                 <%
                 ObjSaldosMovimientosFA osmfaInicio = new ObjSaldosMovimientosFA();
                 if(((String)(parametros.get("187"))).equals("Si")){
                                 long fechaAjustada = sis.neg.HerramientasFecha.adicionaDiasAFecha(new java.util.Date(Long.parseLong((String)parametros.get("3"))),-1).getTime();

                    osmfaInicio = ejbMovimientosRemote.obtenSaldosParticipantePorPeriodoFA(objParticipante.getIdParticipante(), objParticipante.getIdGrupo(), HerramientasFecha.obtenInicioDia(fechaAjustada), HerramientasFecha.obtenFinDia(fechaAjustada));
                 %>
                 <tr><td></td></tr>
                  <tr><%lineasBrake++;%>
                    <td   align="left" bgcolor="#1369A2" class="imprimir_resultados">Saldos Iniciales</td>
                    <%if(valoresReporte[0]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.apoEmpresa)%></td>
                    <%}if(valoresReporte[2]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.apoEmpleado)%></td>
                    <%}if(valoresReporte[4]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.apoVoluntaria)%></td>
                    <%}if(((tipoArchivoAportacion).equals("3") && valoresReporte[23]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[23]=='1' & plan.equals("4"))){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.aportacionExtraordinaria)%></td>
                    <%}if(valoresReporte[6]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoAportaciones())%></td>
                    <%}else if(valoresReporte[6]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoAportaciones())%></td>
                    <%}
                    if (isSolectron){
                      osmfaInicio.saldoALiquidar -= osmfaInicio.intPrestamo;
                      %>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.saldoIntereses-osmfaInicio.intPrestamo)%> </td>
                    <%}else{%>
                      <%if(valoresReporte[1]=='1'){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intApoEmpresa)%></td>
                      <%}if(valoresReporte[3]=='1'){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intApoEmpleado)%></td>
                      <%}if(valoresReporte[5]=='1'){%>
                        <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intApoVoluntaria)%></td>
                      <%}if(((tipoArchivoAportacion).equals("3") && valoresReporte[24]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[24]=='1' & plan.equals("4"))){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intAportacionExtraordinaria)%></td>
                      <%}
                      if(((tipoArchivoAportacion).equals("3") && valoresReporte[7]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[7]=='1' & plan.equals("4"))){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoIntereses())%></td>
                      <%}else if (valoresReporte[7]=='1'){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoIntereses())%></td>
                      <%}
                    }
                    if(valoresReporte[21]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intRecibidosPorPrestamo)%></td>
                    <%}if(valoresReporte[19]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.pagoExcedido)%></td>
                    <%}
                    if(valoresReporte[20]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intPagoExcedido)%></td>
                    <%}if(valoresReporte[26]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intRecPorDifLiquidacion)%></td>
                    <%}if(valoresReporte[38]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.premioAlAhorro)%></td>
                    <%}if(valoresReporte[27]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getTotalRecibido())%></td>
                    <%}
                    if((tipoArchivoAportacion).equals("3") && !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoIngresos())%></td>
                    <%}else { // Valida parametro de reporte%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoIngresos())%></td>
                    <%}
                    if(valoresReporte[8]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.prestamo)%></td>
                    <%}if(valoresReporte[9]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intPrestamo)%></td>
                    <%}if(valoresReporte[10]=='1'){%>
                        <%if(((String)(parametros.get("199"))).equals("No")){%>
                            <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comision)%></td>
                        <%}%>
                    <%}if(valoresReporte[11]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.prepagoCapital)%></td>
                    <%}if(valoresReporte[12]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.prepagoIntereses)%></td>
                    <%}if(valoresReporte[13]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoPrepago())%></td>
                    <%} if(valoresReporte[25]=='1'){%>
                        <%if(((String)(parametros.get("199"))).equals("No")){%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoPrestamos())%></td>
                        <%} else {%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoPrestamos()-osmfaInicio.comision)%></td>
                        <%}%>
                    <%} if(((tipoArchivoAportacion).equals("3") && valoresReporte[33]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[33]=='1' & plan.equals("4"))){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comisionDepositosExtr)%></td>
                    <%} if(valoresReporte[37]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comisionAdministracion)%></td>
                    <%} if(valoresReporte[54]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comision2)%></td>
                    <%} if(valoresReporte[55]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comision3)%></td>
                    <%} if(valoresReporte[56]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comision4)%></td>
                    <%} if(valoresReporte[57]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comision5)%></td>
                    <%} if(valoresReporte[39]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comisionRetiro)%></td>
                    <%} if(valoresReporte[10]=='1'){%>
                        <%if(((String)(parametros.get("199"))).equals("Si")){%>
                            <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comision)%></td>
                        <%}%>
                    <%} if(valoresReporte[36]=='1' & !(est == 1 | est == 2)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comisionLiquidacion)%></td>
                    <%} if(valoresReporte[35]=='1' & colSpanComisiones>=1){%>
                        <%if(((String)(parametros.get("199"))).equals("No")){%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoComisiones())%></td>
                        <%} else {%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoComisiones()+osmfaInicio.comision)%></td>
                        <%}%>
                    <%}
                    if(valoresReporte[34]=='1' & (tipoArchivoAportacion).equals("3")){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.comisionSeguro)%></td>
                    <%} if(valoresReporte[14]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroEmpresa)%></td>
                    <%}if(valoresReporte[15]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroParticipante)%></td>
                    <%}if(valoresReporte[22]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroParticipanteVol)%></td>
                    <%}if(valoresReporte[43]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroPagoExcedido)%></td>
                    <%}if(valoresReporte[32]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroExtraordinarias)%></td>
                    <%}
                    
                    if(valoresReporte[47]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroIntEmpresa)%></td>
                    <%}if(valoresReporte[48]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroIntEmpleado)%></td>
                    <%}if(valoresReporte[49]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroIntEmpleadoVol)%></td>
                    <%}if(valoresReporte[50]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroIntPagoExcedido)%></td>
                    <%}if(valoresReporte[51]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroIntRecXPres)%></td>
                    <%}if(valoresReporte[52]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroIntRecXLiq)%></td>
                    <%}if(valoresReporte[53]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.retiroPremioAlAhorro)%></td>
                    <%}


                    if(valoresReporte[16]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.saldoRetiro)%></td>
                    <%}else if (valoresReporte[16]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.saldoRetiro)%></td>
                    <%}if(valoresReporte[17]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.movTransito)%></td>
                    <%}if(valoresReporte[18]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.intMovTransito)%></td>
                    <%}if(!(est==1 | est ==2)){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.liquidacion)%></td>
                <%}
                if(valoresReporte[8]=='1' || valoresReporte[11]=='1' || valoresReporte[12]=='1' || valoresReporte[14]=='1' || valoresReporte[15]=='1' || valoresReporte[22]=='1' || valoresReporte[16]=='1' || valoresReporte[17]=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoPrestamos() + osmfaInicio.comisionSeguro + osmfaInicio.getSaldoRetiro() + osmfaInicio.getSaldoComisiones())%></td>
		<%}if(valoresReporte[41]=='1'){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaInicio.getSaldoIngresos() - osmfaInicio.getSaldoEgresos())%></td>
		<%}%>







                  </tr>
                  <tr><td></td></tr>
                 <%}%>


                  <%
                  if(("Si").equalsIgnoreCase((String)parametros.get("123"))){
                      ObjSaldosMovimientosFA osmfaTemporalUV = new ObjSaldosMovimientosFA();
                        double acumMesAnterior = 0;
                        double acumEgresosMesAnterior = 0;

                        double saldoTotalDelFondoTT = 0;
                        double saldoEgresosTT = 0;
                        double saldoALiquidarTT = 0;

                  for(int i=0;i<periodos.size();i++)
                  {
                    //ObjPeriodo objPeriodo = new ObjPeriodo();
                    ObjPeriodo objPeriodo = (ObjPeriodo)periodos.elementAt(i);
                    ObjSaldosMovimientosFA osmfa = (ObjSaldosMovimientosFA)saldosPeriodos.elementAt(i);

                    if(i==0){

                    if(osmfaInicio.getSaldoIngresos() != 0 | osmfaInicio.getSaldoEgresos() !=0 ){
                   saldoTotalDelFondoTT += osmfaInicio.getSaldoIngresos();
                   saldoEgresosTT += osmfaInicio.getSaldoEgresos();
                    }
                }



                saldoTotalDelFondoTT += osmfa.getSaldoIngresos();
                saldoEgresosTT += osmfa.getSaldoEgresos();
                saldoALiquidarTT = (saldoTotalDelFondoTT-saldoEgresosTT);

                    if(i%2==0){
                      color="bgcolor=\"#C9E0ED\"";
                    }else{
                      color="bgcolor=\"#FFFFFF\"";
                    }
                    verificaSaldo += osmfa.getSaldo();

                    if(((String)parametros.get("170")).equals("Si")){
                        if((objPeriodo.getPeriodo().equals("Enero 2010") | objPeriodo.getPeriodo().equals("Febrero 2010"))){
                            osmfaTemporalUV.prestamo += osmfa.prestamo;
                            osmfaTemporalUV.intPrestamo += osmfa.intPrestamo;
                            osmfaTemporalUV.prepagoCapital += osmfa.prepagoCapital;
                            osmfaTemporalUV.prepagoIntereses += osmfa.prepagoIntereses;
                            osmfaTemporalUV.comisionDepositosExtr += osmfa.comisionDepositosExtr;
                            osmfaTemporalUV.comisionAdministracion += osmfa.comisionAdministracion;
                            osmfaTemporalUV.comision2 += osmfa.comision2;
                            osmfaTemporalUV.comision3 += osmfa.comision3;
                            osmfaTemporalUV.comision4 += osmfa.comision4;
                            osmfaTemporalUV.comision5 += osmfa.comision5;
                            osmfaTemporalUV.comisionRetiro += osmfa.comisionRetiro;
                            osmfaTemporalUV.comisionSeguro += osmfa.comisionSeguro;
                        }
                        if(objPeriodo.getPeriodo().equals("Abril 2010")){
                            osmfaTemporalUV.prestamo = 0;
                            osmfaTemporalUV.intPrestamo = 0;
                            osmfaTemporalUV.prepagoCapital = 0;
                            osmfaTemporalUV.prepagoIntereses = 0;
                            osmfaTemporalUV.comisionDepositosExtr = 0;
                            osmfaTemporalUV.comisionAdministracion = 0;
                            osmfaTemporalUV.comision2 = 0;
                            osmfaTemporalUV.comision3 = 0;
                            osmfaTemporalUV.comision4 = 0;
                            osmfaTemporalUV.comision5 = 0;
                            osmfaTemporalUV.comisionRetiro = 0;
                            osmfaTemporalUV.comisionSeguro = 0;
                            }
                    }


                    if(verificaSaldo != 0)verificaPrimerMes = true;
                    if(verificaPrimerMes){
                      		
                                    if(!(objPeriodo.getPeriodo().equals("Enero 2010") | objPeriodo.getPeriodo().equals("Febrero 2010")) & ((String)parametros.get("170")).equals("Si")  || ((String)parametros.get("170")).equals("No")){
                      %>
                      
                      

                      <tr><%lineasBrake++;%>
                        <td   <%=color%> class="imprimir_campos" ><%=objPeriodo.getPeriodo()%></td>
                        <%if(valoresReporte[0]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.apoEmpresa)%></td>
                        <%}if(valoresReporte[2]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.apoEmpleado)%></td>
                        <%}if(valoresReporte[4]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.apoVoluntaria)%></td>
                        <%}if(((tipoArchivoAportacion).equals("3") && valoresReporte[23]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[23]=='1' & plan.equals("4"))){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.aportacionExtraordinaria)%></td>
                        <%}if(valoresReporte[6]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.saldoAportaciones)%></td>
                        <%}else if(valoresReporte[6]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.saldoAportaciones)%></td>
                        <%}
                        if(((String)parametros.get("66")).equals("Si") & (fechaLiquidacion < fechaFinFondo)){
                          osmfa.intPrestamo = 0;
                          osmfa.saldoALiquidar -= osmfa.intPrestamo;
                        }else if(((String)parametros.get("67")).equals("Si") & (fechaLiquidacion >= fechaFinFondo)){
                          osmfa.intPrestamo = 0;
                          osmfa.saldoALiquidar -= osmfa.intPrestamo;
                        }else if (isSolectron){
                          interesSolectron=osmfa.saldoIntereses-osmfa.intPrestamo;
                          osmfa.saldoALiquidar -= osmfa.intPrestamo;
                        }
                        if (isSolectron){
                          %>
                          <td  align="center"  <%=color%>class="imprimir_campos" ><%=df.format(interesSolectron)%></td>
                        <%}else{ %>
                          <%if(valoresReporte[1]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intApoEmpresa)%></td>
                          <%}if(valoresReporte[3]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intApoEmpleado)%></td>
                          <%}if(valoresReporte[5]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intApoVoluntaria)%></td>
                          <%}if(((tipoArchivoAportacion).equals("3") && valoresReporte[24]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[24]=='1' & plan.equals("4"))){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intAportacionExtraordinaria)%></td>
                          <%}
                          if(((tipoArchivoAportacion).equals("3") && valoresReporte[7]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[7]=='1' & plan.equals("4"))){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.saldoIntereses)%></td>
                          <%}else if (valoresReporte[7]=='1') {%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.saldoIntereses)%></td>
                          <%}%>
                        <%}
                        if(valoresReporte[21]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intRecibidosPorPrestamo)%></td>
                        <%}if(valoresReporte[19]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.pagoExcedido)%></td>
                        <%}
                        if(valoresReporte[20]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intPagoExcedido)%></td>
                        <%}if(valoresReporte[26]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intRecPorDifLiquidacion)%></td>
                        <%}if(valoresReporte[38]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.premioAlAhorro)%></td>
                        <%}if(valoresReporte[27]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getTotalRecibido())%></td>
                        <%}if(i!=0){%>
			<td align="center"   class="imprimir_campos" <%=color%> ><%=df.format(saldoTotalDelFondoTT)%></td>
			<%}else{%>
                        <td align="center"   class="imprimir_campos" <%=color%> ><%=df.format(saldoTotalDelFondoTT)%></td>
                        <%}
                        if(valoresReporte[8]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.prestamo)%></td>
                        <%}if(valoresReporte[9]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intPrestamo)%></td>
                        <%}if(valoresReporte[10]=='1'){%>
                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comision)%></td>
                            <%}%>
                        <%}if(valoresReporte[11]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.prepagoCapital)%></td>
                        <%}if(valoresReporte[12]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.prepagoIntereses)%></td>
                        <%}if(valoresReporte[13]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoPrepago())%></td>
                        <%} if(valoresReporte[25]=='1'){%>
                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoPrestamos())%></td>
                            <%} else {%>
                                <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoPrestamos()-osmfa.comision)%></td>
                            <%}%>
                        <%} if(((tipoArchivoAportacion).equals("3") && valoresReporte[33]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[33]=='1' & plan.equals("4"))){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comisionDepositosExtr)%></td>
                        <%} if(valoresReporte[37]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comisionAdministracion)%></td>
                        <%} if(valoresReporte[54]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comision2)%></td>
                        <%} if(valoresReporte[55]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comision3)%></td>
                        <%} if(valoresReporte[56]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comision4)%></td>
                        <%} if(valoresReporte[57]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comision5)%></td>
                        <%} if(valoresReporte[39]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comisionRetiro)%></td>
                        <%} if(valoresReporte[10]=='1'){%>
                            <%if(((String)(parametros.get("199"))).equals("Si")){%>
                                <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comision)%></td>
                            <%}%>
                        <%} if(valoresReporte[36]=='1' & !(est == 1 | est == 2)){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comisionLiquidacion)%></td>
                        <%} if(valoresReporte[35]=='1' & colSpanComisiones>=1){%>
                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoComisiones())%></td>
                            <%} else {%>
                                <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoComisiones()+osmfa.comision)%></td>
                            <%}%>
                        <%}
                        if(valoresReporte[34]=='1' & (tipoArchivoAportacion).equals("3")){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.comisionSeguro)%></td>
                        <%} if(valoresReporte[14]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.retiroEmpresa)%></td>
                        <%}if(valoresReporte[15]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.retiroParticipante)%></td>
                        <%}if(valoresReporte[22]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.retiroParticipanteVol)%></td>
                        <%}if(valoresReporte[43]=='1'){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.retiroPagoExcedido)%></td>
                        <%}if(valoresReporte[32]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.retiroExtraordinarias)%></td>
                        <%}
                        
                        if(valoresReporte[47]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntEmpresa)%></td>
			<%}if(valoresReporte[48]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntEmpleado)%></td>
			<%}if(valoresReporte[49]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntEmpleadoVol)%></td>
			<%}if(valoresReporte[50]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntPagoExcedido)%></td>
			<%}if(valoresReporte[51]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntRecXPres)%></td>
			<%}if(valoresReporte[52]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroIntRecXLiq)%></td>
			<%}if(valoresReporte[53]=='1'){%>
                            <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.retiroPremioAlAhorro)%></td>
			<%}

                        if(valoresReporte[16]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                          <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoRetiro())%></td>
                        <%}else
                          if(valoresReporte[16]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.getSaldoRetiro())%></td>
                          <%}if(valoresReporte[17]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.movTransito)%></td>
                          <%}if(valoresReporte[18]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(osmfa.intMovTransito)%></td>
                          <%}if(colSpanEgresos>=1 && !(tipoUsuario==3 || tipoUsuario==4)){

                                if(i!=0){%>
                                    <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones() + acumEgresosMesAnterior)%></td>
                                <%}else{%>
                                    <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones())%></td>
                                <%}%>

                          <%}else{  if(colSpanEgresos>=1){ %>
                                    <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones() + acumEgresosMesAnterior)%></td>

                          
                          <%}}
                                if(valoresReporte[41]=='1'){%>
                            <td  align="center"  <%=color%> class="imprimir_campos" ><%=df.format(saldoALiquidarTT)%></td>
                          <%}else if(colSpanEgresos>=1){

                                if(i!=0){%>
                                    <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones() + acumEgresosMesAnterior)%></td>
                                <%}else{%>
                                    <td align="center"  class="imprimir_campos" <%=color%> ><%=df.format(osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones())%></td>
                                <%}

                          }%>
                          
                          <%if( (((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2")) & ((String)parametros.get("178")).equals("Si")){
                                            valorRendimiento = Double.parseDouble(lineaPartida.nextToken());
                                            porcentajeIntTot += valorRendimiento;
                                        %>
                                        <td align="right"  class="imprimir_campos" <%=color%> ><%=sis.neg.HerramientasFormato.formatoNumeroS$(valorRendimiento)%>%</td>

                                        <%}%>

                      </tr>
                    <%}}
                    acumMesAnterior += osmfa.getTotalRecibido();
                    acumEgresosMesAnterior += osmfa.getSaldoPrestamos() + osmfa.comisionSeguro + osmfa.getSaldoRetiro() + osmfa.getSaldoComisiones();
                  }}
                  %>
                  <tr><%lineasBrake++;%>
                    <td   align="left" bgcolor="#1369A2" class="imprimir_resultados">Totales</td>
                    <%if(valoresReporte[0]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpresa+osmfaInicio.apoEmpresa)%></td>
                    <%}if(valoresReporte[2]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpleado+osmfaInicio.apoEmpleado)%></td>
                    <%}if(valoresReporte[4]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoVoluntaria+osmfaInicio.apoVoluntaria)%></td>
                    <%}if(((tipoArchivoAportacion).equals("3") && valoresReporte[23]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[23]=='1' & plan.equals("4"))){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.aportacionExtraordinaria+osmfaInicio.aportacionExtraordinaria)%></td>
                    <%}if(valoresReporte[6]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoAportaciones+osmfaInicio.getSaldoAportaciones())%></td>
                    <%}else if(valoresReporte[6]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoAportaciones+osmfaInicio.getSaldoAportaciones())%></td>
                    <%}
                    if (isSolectron){
                      interesSolectron=osmfaST.saldoIntereses-osmfaST.intPrestamo;
                      osmfaST.saldoALiquidar -= osmfaST.intPrestamo;
                      %>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(interesSolectron)%> </td>
                    <%}else{%>
                      <%if(valoresReporte[1]=='1'){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpresa+osmfaInicio.intApoEmpresa)%></td>
                      <%}if(valoresReporte[3]=='1'){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpleado+osmfaInicio.intApoEmpleado)%></td>
                      <%}if(valoresReporte[5]=='1'){%>
                        <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoVoluntaria+osmfaInicio.intApoVoluntaria)%></td>
                      <%}if(((tipoArchivoAportacion).equals("3") && valoresReporte[24]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[24]=='1' & plan.equals("4"))){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intAportacionExtraordinaria+osmfaInicio.intAportacionExtraordinaria)%></td>
                      <%}
                      if(((tipoArchivoAportacion).equals("3") && valoresReporte[7]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[7]=='1' & plan.equals("4"))){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoIntereses+osmfaInicio.getSaldoIntereses())%></td>
                      <%}else if (valoresReporte[7]=='1'){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoIntereses+osmfaInicio.getSaldoIntereses())%></td>
                      <%}
                    }
                    if(valoresReporte[21]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intRecibidosPorPrestamo+osmfaInicio.intRecibidosPorPrestamo)%></td>
                    <%}if(valoresReporte[19]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.pagoExcedido+osmfaInicio.pagoExcedido)%></td>
                    <%}
                    if(valoresReporte[20]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intPagoExcedido+osmfaInicio.intPagoExcedido)%></td>
                    <%}if(valoresReporte[26]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intRecPorDifLiquidacion+osmfaInicio.intRecPorDifLiquidacion)%></td>
                    <%}if(valoresReporte[38]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.premioAlAhorro+osmfaInicio.premioAlAhorro)%></td>
                    <%}if(valoresReporte[27]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getTotalRecibido()+osmfaInicio.getTotalRecibido())%></td>
                    <%}
                    if((tipoArchivoAportacion).equals("3") && !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoTotalDelFondo + osmfaST.getTotalRecibido() +osmfaInicio.getSaldoIngresos())%></td>
                    <%}else { // Valida parametro de reporte%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoTotalDelFondo + osmfaST.getTotalRecibido())%></td>
                    <%}
                    if(valoresReporte[8]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prestamo+osmfaInicio.prestamo)%></td>
                    <%}if(valoresReporte[9]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intPrestamo+osmfaInicio.intPrestamo)%></td>
                    <%}if(valoresReporte[10]=='1'){%>
                        <%if(((String)(parametros.get("199"))).equals("No")){%>
                            <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision+osmfaInicio.comision)%></td>
                        <%}%>
                    <%}if(valoresReporte[11]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prepagoCapital+osmfaInicio.prepagoCapital)%></td>
                    <%}if(valoresReporte[12]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prepagoIntereses+osmfaInicio.prepagoIntereses)%></td>
                    <%}if(valoresReporte[13]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrepago()+osmfaInicio.getSaldoPrepago())%></td>
                    <%} if(valoresReporte[25]=='1'){%>
                        <%if(((String)(parametros.get("199"))).equals("No")){%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())%></td>
                        <%} else {%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format((osmfaST.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())-(osmfaST.comision+osmfaInicio.comision))%></td>
                        <%}%>
                    <%} if(((tipoArchivoAportacion).equals("3") && valoresReporte[33]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[33]=='1' & plan.equals("4"))){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionDepositosExtr+osmfaInicio.comisionDepositosExtr)%></td>
                    <%} if(valoresReporte[37]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionAdministracion+osmfaInicio.comisionAdministracion)%></td>
                    <%} if(valoresReporte[54]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision2+osmfaInicio.comision2)%></td>
                    <%} if(valoresReporte[55]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision3+osmfaInicio.comision3)%></td>
                    <%} if(valoresReporte[56]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision4+osmfaInicio.comision4)%></td>
                    <%} if(valoresReporte[57]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision5+osmfaInicio.comision5)%></td>
                    <%} if(valoresReporte[39]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionRetiro+osmfaInicio.comisionRetiro)%></td>
                    <%} if(valoresReporte[10]=='1'){%>
                        <%if(((String)(parametros.get("199"))).equals("Si")){%>
                            <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision+osmfaInicio.comision)%></td>
                        <%}%>
                    <%} if(valoresReporte[36]=='1' & !(est == 1 | est == 2)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionLiquidacion+osmfaInicio.comisionLiquidacion)%></td>
                    <%} if(valoresReporte[35]=='1' & colSpanComisiones>=1){%>
                        <%if(((String)(parametros.get("199"))).equals("No")){%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())%></td>
                        <%} else {%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format((osmfaST.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())+(osmfaST.comision+osmfaInicio.comision))%></td>
                        <%}%>
                    <%}
                    if(valoresReporte[34]=='1' & (tipoArchivoAportacion).equals("3")){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionSeguro+osmfaInicio.comisionSeguro)%></td>
                    <%} if(valoresReporte[14]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroEmpresa+osmfaInicio.retiroEmpresa)%></td>
                    <%}if(valoresReporte[15]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroParticipante+osmfaInicio.retiroParticipante)%></td>
                    <%}if(valoresReporte[22]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroParticipanteVol+osmfaInicio.retiroParticipanteVol)%></td>
                    <%}if(valoresReporte[43]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroPagoExcedido+osmfaInicio.retiroPagoExcedido)%></td>
                    <%}if(valoresReporte[32]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroExtraordinarias+osmfaInicio.retiroExtraordinarias)%></td>
                    <%}
                    
                    if(valoresReporte[47]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntEmpresa+ osmfaInicio.retiroIntEmpresa)%></td>
                    <%}if(valoresReporte[48]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntEmpleado+ osmfaInicio.retiroIntEmpleado)%></td>
                    <%}if(valoresReporte[49]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntEmpleadoVol+ osmfaInicio.retiroIntEmpleadoVol)%></td>
                    <%}if(valoresReporte[50]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntPagoExcedido+ osmfaInicio.retiroIntPagoExcedido)%></td>
                    <%}if(valoresReporte[51]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntRecXPres+ osmfaInicio.retiroIntRecXPres)%></td>
                    <%}if(valoresReporte[52]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntRecXLiq+ osmfaInicio.retiroIntRecXLiq)%></td>
                    <%}if(valoresReporte[53]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroPremioAlAhorro+ osmfaInicio.retiroPremioAlAhorro)%></td>
                    <%}

                    if(valoresReporte[16]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoRetiro+osmfaInicio.getSaldoRetiro())%></td>
                    <%}else if (valoresReporte[16]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoRetiro+osmfaInicio.getSaldoRetiro())%></td>
                    <%}if(valoresReporte[17]=='1'){%>
                    <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.movTransito)%></td>
		<%}if(valoresReporte[18]=='1'){%>
		<td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intMovTransito)%></td>
		<%}if(!(est==1 | est ==2)){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.liquidacion)%></td>
                <%}if(valoresReporte[8]=='1' || valoresReporte[11]=='1' || valoresReporte[12]=='1' || valoresReporte[14]=='1' || valoresReporte[15]=='1' || valoresReporte[22]=='1' || valoresReporte[16]=='1' || valoresReporte[17]=='1'){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrestamos() + osmfaST.comisionSeguro + osmfaST.getSaldoRetiro() + osmfaST.getSaldoComisiones() + osmfaST.liquidacion +  osmfaInicio.getSaldoEgresos())%></td>
		<%}if(valoresReporte[41]=='1'){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoALiquidar - osmfaST.liquidacion + osmfaInicio.getSaldoIngresos() - osmfaInicio.getSaldoEgresos() )%></td>
		<%}%>
                    
                    
                    
                    
                    <%if( (((String)parametros.get("155")).equals("1") | ((String)parametros.get("155")).equals("2")) & ((String)parametros.get("178")).equals("Si")){%>
                        <td align="right"   bgcolor="#1369A2" class="imprimir_resultados"><%=HerramientasFormato.formatoNumeroS$((porcentajeIntTot/periodos.size())*12)%>%</td>
                    <%}%>
                  </tr>

                 <%if(((String)(parametros.get("188"))).equals("Si")){%>
                 <tr><td></td></tr>
                  <tr><%lineasBrake++;%>
                    <td   align="left" bgcolor="#1369A2" class="imprimir_resultados">Saldos Finales</td>
                    <%if(valoresReporte[0]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpresa+osmfaInicio.apoEmpresa)%></td>
                    <%}if(valoresReporte[2]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoEmpleado+osmfaInicio.apoEmpleado)%></td>
                    <%}if(valoresReporte[4]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.apoVoluntaria+osmfaInicio.apoVoluntaria)%></td>
                    <%}if(((tipoArchivoAportacion).equals("3") && valoresReporte[23]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[23]=='1' & plan.equals("4"))){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.aportacionExtraordinaria+osmfaInicio.aportacionExtraordinaria)%></td>
                    <%}if(valoresReporte[6]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoAportaciones+osmfaInicio.getSaldoAportaciones())%></td>
                    <%}else if(valoresReporte[6]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoAportaciones+osmfaInicio.getSaldoAportaciones())%></td>
                    <%}
                    if (isSolectron){
                      interesSolectron=osmfaST.saldoIntereses-osmfaST.intPrestamo;
                      osmfaST.saldoALiquidar -= osmfaST.intPrestamo;
                      %>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(interesSolectron)%> </td>
                    <%}else{%>
                      <%if(valoresReporte[1]=='1'){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpresa+osmfaInicio.intApoEmpresa)%></td>
                      <%}if(valoresReporte[3]=='1'){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoEmpleado+osmfaInicio.intApoEmpleado)%></td>
                      <%}if(valoresReporte[5]=='1'){%>
                        <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intApoVoluntaria+osmfaInicio.intApoVoluntaria)%></td>
                      <%}if(((tipoArchivoAportacion).equals("3") && valoresReporte[24]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[24]=='1' & plan.equals("4"))){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intAportacionExtraordinaria+osmfaInicio.intAportacionExtraordinaria)%></td>
                      <%}
                      if(((tipoArchivoAportacion).equals("3") && valoresReporte[7]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[7]=='1' & plan.equals("4"))){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoIntereses+osmfaInicio.getSaldoIntereses())%></td>
                      <%}else if (valoresReporte[7]=='1'){%>
                        <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoIntereses+osmfaInicio.getSaldoIntereses())%></td>
                      <%}
                    }
                    if(valoresReporte[21]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intRecibidosPorPrestamo+osmfaInicio.intRecibidosPorPrestamo)%></td>
                    <%}if(valoresReporte[19]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.pagoExcedido+osmfaInicio.pagoExcedido)%></td>
                    <%}
                    if(valoresReporte[20]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intPagoExcedido+osmfaInicio.intPagoExcedido)%></td>
                    <%}if(valoresReporte[26]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intRecPorDifLiquidacion+osmfaInicio.intRecPorDifLiquidacion)%></td>
                    <%}if(valoresReporte[38]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.premioAlAhorro+osmfaInicio.premioAlAhorro)%></td>
                    <%}if(valoresReporte[27]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getTotalRecibido()+osmfaInicio.getTotalRecibido())%></td>
                    <%}
                    if((tipoArchivoAportacion).equals("3") && !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoTotalDelFondo + osmfaST.getTotalRecibido() + osmfaInicio.getSaldoIngresos())%></td>
                    <%}else { // Valida parametro de reporte%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoTotalDelFondo + osmfaST.getTotalRecibido())%></td>
                    <%}
                    if(valoresReporte[8]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prestamo + osmfaInicio.prestamo)%></td>
                    <%}if(valoresReporte[9]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intPrestamo + osmfaInicio.intPrestamo)%></td>
                    <%}if(valoresReporte[10]=='1'){%>
                        <%if(((String)(parametros.get("199"))).equals("No")){%>
                            <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision + osmfaInicio.comision)%></td>
                        <%}%>
                    <%}if(valoresReporte[11]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prepagoCapital + osmfaInicio.prepagoCapital)%></td>
                    <%}if(valoresReporte[12]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.prepagoIntereses + osmfaInicio.prepagoIntereses)%></td>
                    <%}if(valoresReporte[13]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrepago() + osmfaInicio.getSaldoPrepago())%></td>
                    <%} if(valoresReporte[25]=='1'){%>
                        <%if(((String)(parametros.get("199"))).equals("No")){%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())%></td>
                        <%} else {%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format((osmfaST.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())-(osmfaST.comision + osmfaInicio.comision))%></td>
                        <%}%>
                    <%} if(((tipoArchivoAportacion).equals("3") && valoresReporte[33]=='1' & !(tipoUsuario==3 || tipoUsuario==4))|(valoresReporte[33]=='1' & plan.equals("4"))){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionDepositosExtr + osmfaInicio.comisionDepositosExtr)%></td>
                    <%} if(valoresReporte[37]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionAdministracion + osmfaInicio.comisionAdministracion)%></td>
                    <%} if(valoresReporte[54]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision2 + osmfaInicio.comision2)%></td>
                    <%} if(valoresReporte[55]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision3 + osmfaInicio.comision3)%></td>
                    <%} if(valoresReporte[56]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision4 + osmfaInicio.comision4)%></td>
                    <%} if(valoresReporte[57]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision5 + osmfaInicio.comision5)%></td>
                    <%} if(valoresReporte[39]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionRetiro + osmfaInicio.comisionRetiro)%></td>
                    <%} if(valoresReporte[10]=='1'){%>
                        <%if(((String)(parametros.get("199"))).equals("Si")){%>
                            <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comision + osmfaInicio.comision)%></td>
                        <%}%>
                    <%} if(valoresReporte[36]=='1' & !(est == 1 | est == 2)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionLiquidacion + osmfaInicio.comisionLiquidacion)%></td>
                    <%} if(valoresReporte[35]=='1' & colSpanComisiones>=1){%>
                        <%if(((String)(parametros.get("199"))).equals("No")){%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoComisiones() + osmfaInicio.getSaldoComisiones())%></td>
                        <%} else {%>
                            <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format((osmfaST.getSaldoComisiones() + osmfaInicio.getSaldoComisiones())+(osmfaST.comision + osmfaInicio.comision))%></td>
                        <%}%>
                    <%}
                    if(valoresReporte[34]=='1' & (tipoArchivoAportacion).equals("3")){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.comisionSeguro + osmfaInicio.comisionSeguro)%></td>
                    <%} if(valoresReporte[14]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroEmpresa + osmfaInicio.retiroEmpresa)%></td>
                    <%}if(valoresReporte[15]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroParticipante + osmfaInicio.retiroParticipante)%></td>
                    <%}if(valoresReporte[22]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroParticipanteVol + osmfaInicio.retiroParticipanteVol)%></td>
                    <%}if(valoresReporte[43]=='1'){%>
                      <td  align="center"  bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroPagoExcedido + osmfaInicio.retiroPagoExcedido)%></td>
                    <%}if(valoresReporte[32]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroExtraordinarias + osmfaInicio.retiroExtraordinarias)%></td>
                    <%}
                    
                    if(valoresReporte[47]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntEmpresa+ osmfaInicio.retiroIntEmpresa)%></td>
                    <%}if(valoresReporte[48]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntEmpleado+ osmfaInicio.retiroIntEmpleado)%></td>
                    <%}if(valoresReporte[49]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntEmpleadoVol+ osmfaInicio.retiroIntEmpleadoVol)%></td>
                    <%}if(valoresReporte[50]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntPagoExcedido+ osmfaInicio.retiroIntPagoExcedido)%></td>
                    <%}if(valoresReporte[51]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntRecXPres+ osmfaInicio.retiroIntRecXPres)%></td>
                    <%}if(valoresReporte[52]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroIntRecXLiq+ osmfaInicio.retiroIntRecXLiq)%></td>
                    <%}if(valoresReporte[53]=='1'){%>
                        <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.retiroPremioAlAhorro+ osmfaInicio.retiroPremioAlAhorro)%></td>
                    <%}

                    if(valoresReporte[16]=='1' && !(tipoUsuario==3 || tipoUsuario==4)){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoRetiro + osmfaInicio.getSaldoRetiro())%></td>
                    <%}else if (valoresReporte[16]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoRetiro + osmfaInicio.getSaldoRetiro())%></td>
                    <%}if(valoresReporte[17]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.movTransito + osmfaInicio.movTransito)%></td>
                    <%}if(valoresReporte[18]=='1'){%>
                      <td  align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.intMovTransito + osmfaInicio.intMovTransito)%></td>
                    <%}if(!(est==1 | est ==2)){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.liquidacion)%></td>
                <%}if(valoresReporte[8]=='1' || valoresReporte[11]=='1' || valoresReporte[12]=='1' || valoresReporte[14]=='1' || valoresReporte[15]=='1' || valoresReporte[22]=='1' || valoresReporte[16]=='1' || valoresReporte[17]=='1'){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.getSaldoPrestamos() + osmfaST.comisionSeguro + osmfaST.getSaldoRetiro() + osmfaST.getSaldoComisiones() + osmfaST.liquidacion +  osmfaInicio.getSaldoEgresos())%></td>
		<%}if(valoresReporte[41]=='1'){%>
                <td align="center"   bgcolor="#1369A2" class="imprimir_resultados"><%=df.format(osmfaST.saldoALiquidar - osmfaST.liquidacion + osmfaInicio.getSaldoIngresos() - osmfaInicio.getSaldoEgresos() )%></td>
		<%}%>                    




                  </tr>
                 <%}%>
                </table>
			  <br>
			  <div align="center">
				  <table border="0" style="width: 20cm">
					  <tr><%lineasBrake++;%>
						  <td  bgcolor="#527AAE" class="imprimir_resultados" align="center" style="padding-left:30px" >
						  Resumen de Movimientos
						  </td>
					  </tr>
				  </table>
				  <table border="0" cellspacing="0" width="70%">
					  <tr><%lineasBrake++;%>
						  <td  class="imprimir_movimientos">Total de Aportaciones</td>
						  <td  align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.getSaldoAportaciones()+osmfaInicio.getSaldoAportaciones())%></td>
						  <td >&nbsp;</td>
						  <%if(!(tipoArchivoAportacion.equals("3")) & valoresReporte[25]=='1'){ %>
						  <td  class="imprimir_movimientos">Total Préstamos</td>
                                                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                                                        <td  align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())%></td>
                                                    <%} else {%>
                                                        <td  align="right" class="imprimir_movimientos"><%=df.format((osmfaST2.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())-(osmfaST.comision + osmfaInicio.comision))%></td>
                                                    <%}%>
                                                  <%}else if((tipoArchivoAportacion).equals("3")){%>
						  <td  class="imprimir_movimientos">Total Comisiones</td>
                                                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                                                        <td  align="right" class="imprimir_movimientos"> <%=df.format(osmfaST2.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())%></td>
                                                    <%} else {%>
                                                        <td  align="right" class="imprimir_movimientos"> <%=df.format((osmfaST2.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())+(osmfaST.comision + osmfaInicio.comision))%></td>
                                                    <%}%>
                                                  <%}%>
					  </tr>
					  <tr><%lineasBrake++;%><%if(valoresReporte[3]=='1' || valoresReporte[4]=='1' || valoresReporte[5]=='1' || valoresReporte[7]=='1')%>
						  <td  class="imprimir_movimientos">Total Intereses Devengados</td>
						  <td  align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.getSaldoIntereses()+osmfaInicio.getSaldoIntereses())%></td>
						  <td ></td>
						  <%if(!(tipoArchivoAportacion.equals("3")) & valoresReporte[35]=='1'){ %>
						  <td  class="imprimir_movimientos">Total Comisiones</td>
                                                    <%if(((String)(parametros.get("199"))).equals("No")){%>
                                                        <td  align="right" class="imprimir_movimientos"> <%=df.format(osmfaST2.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())%></td>
                                                    <%} else {%>
                                                        <td  align="right" class="imprimir_movimientos"> <%=df.format((osmfaST2.getSaldoComisiones()+osmfaInicio.getSaldoComisiones())+(osmfaST.comision + osmfaInicio.comision))%></td>
                                                    <%}%>
                                                  <%}else if((tipoArchivoAportacion).equals("3")){%>
						  <td class="imprimir_movimientos">Total Retiros</td>
						  <td  align="right"class="imprimir_movimientos"><%=df.format((osmfaST2.getSaldoRetiro()+osmfaInicio.getSaldoRetiro()))%></td>
						  <%}%>
					  </tr>
					  <%if((tipoArchivoAportacion.equals("3"))){ %>
					  <tr><%lineasBrake++;%>
						  <%if((valoresReporte[27]=='1')){%>
						  <td class="imprimir_movimientos">Total recibido</td>
						  <td  align="right"class="imprimir_movimientos"><%=df.format(osmfaST2.getTotalRecibido()+osmfaInicio.getTotalRecibido())%></td>
						  <%}else{%>
						  <td class="imprimir_movimientos">&nbsp;</td>
						  <td  align="right">&nbsp;</td>
						  <%}%>
						  <td >&nbsp;</td>
                                                  <%if(valoresReporte[34]=='1'){%>
                                                    <td class="imprimir_movimientos">Prima Seguro de Vida</td>
                                                    <td align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.comisionSeguro+osmfaInicio.comisionSeguro)%></td>
                                                  <%}else{%>
                                                    <td>&nbsp;</td>
                                                    <td align="right">&nbsp;</td>
                                                <%}%>
					  </tr>







                                          <%if((valoresReporte[25]=='1')){%>
                 <tr>
                    <td width="30%" class="imprimir_movimientos"></td>
			<td width="15%" align="right" class="imprimir_movimientos"></td>
			<td width="10%"></td>
			<td width="30%" class="imprimir_movimientos">Total Préstamos</td>
                            <%if(((String)(parametros.get("199"))).equals("No")){%>
                                <td width="15%" align="right" class="imprimir_movimientos"><%=df.format(osmfaST2.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())%></td>
                            <%} else {%>
                                <td width="15%" align="right" class="imprimir_movimientos"><%=df.format((osmfaST2.getSaldoPrestamos()+osmfaInicio.getSaldoPrestamos())-(osmfaST.comision + osmfaInicio.comision))%></td>
                            <%}%>
                </tr>
                <%}%>











					  <%}%>
					  <tr><%lineasBrake++;%><%if(valoresReporte[27]=='1' & !(tipoArchivoAportacion.equals("3")) ){%>
						  <td class="imprimir_movimientos">Total recibido</td>
						  <td align="right"class="imprimir_movimientos"><%=df.format(osmfaST2.getTotalRecibido()+osmfaInicio.getTotalRecibido())%></td>
						  <%}else{%>
						  <td class="imprimir_movimientos">&nbsp;</td>
						  <td align="right"class="imprimir_movimientos_negrita">&nbsp;</td>
						  <%}%>
						  <td >&nbsp;</td>
						  <%if(!(tipoArchivoAportacion.equals("3")) & valoresReporte[16]=='1'){ %>
						  <td class="imprimir_movimientos">Total Retiros</td>
						  <td align="right"class="imprimir_movimientos"><%=df.format(osmfaST2.getSaldoRetiro()+osmfaInicio.getSaldoRetiro())%></td>
						  <%}%>
					  </tr>
					  <tr><%lineasBrake++;%>
						  <td colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos" >&nbsp;</td>
						  <td >&nbsp;</td>
						  <td colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos">&nbsp;</td>
					  </tr>
					  <tr><%lineasBrake++;%>
						  <td class="imprimir_movimientos_negrita">Saldo Final Ingresos</td>
						  <td  class="imprimir_movimientos_negrita" align="right"><%=df.format(osmfaST2.getSaldoIngresos()+osmfaInicio.getSaldoIngresos())%></td>
						  <td >&nbsp;</td>
						  <%if(!(tipoArchivoAportacion.equals("3"))){%>
						  <td class="imprimir_movimientos_negrita">Saldo Final Egresos</td>
						  <td  align="right"class="imprimir_movimientos_negrita"><%=df.format(osmfaST2.getSaldoPrestamos() + osmfaST.getSaldoComisiones() + osmfaST.comisionSeguro + osmfaST.getSaldoRetiro() +osmfaInicio.getSaldoEgresos())%></td>
						  <%}else{%>
						  <td class="imprimir_movimientos_negrita">Saldo Final Egresos</td>
						  <td  align="right"class="imprimir_movimientos_negrita"><%=df.format(osmfaST2.getSaldoPrestamos() + osmfaST.getSaldoComisiones() + osmfaST.comisionSeguro + osmfaST.getSaldoRetiro() +osmfaInicio.getSaldoEgresos())%></td>
						  <%}%>
					  </tr>
					  <tr><%lineasBrake++;%>
						  <td colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos">&nbsp;</td>
						  <td >&nbsp;</td>
						  <td  colspan="2" style="border-top: 1px solid #000000" class="imprimir_movimientos">&nbsp;</td>
					  </tr>
					  <tr><%lineasBrake++;%>
						  <td ></td>
                          <%if(tipoUsuario==3 || tipoUsuario==4  || esParticipante.equals("true")){%>
						  <td class="imprimir_movimientos_negrita" align="right">Saldo Disponible</td>
						  <%}else{%>
						  <td class="imprimir_movimientos_negrita" align="right">Saldo a liquidar</td>
						  <%}%>
						  <td ></td>

						  <%if(est==1 || est==312){%>
						  <td  align="left"class="imprimir_movimientos_negrita" ><%=df.format(osmfaST2.getSaldoTot()+osmfaInicio.getSaldoIngresos()-osmfaInicio.getSaldoEgresos())%></td>
						  <%}else{%>
						  <td  align="left"class="imprimir_movimientos_negrita"><%=df.format(osmfaST2.liquidacion)%></td>
						  <%}%>

					  </tr>

                <tr><%lineasBrake++;%>
						  <td ></td>
						  <td ></td>
						  <td ></td>
						  <td colspan="2" style="border-top: 1px solid #000000;  border-bottom: 1px solid #000000" class="imprimir_movimientos_negrita">&nbsp;</td>
		</tr>
                <%if(((String)parametros.get("186")).equals("Si") & est==1){%>
                <tr><td colspan="5">
                <table>
                <tr>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="3" width="35%"></td>
                    <td width="60%" align="right" class="imprimir_movimientos_negrita">Si desea retirar el total del saldo neto:</td>
                    <td align="right" class="imprimir_movimientos_negrita"><%=df.format(osmfaST2.getSaldoTot()+osmfaInicio.getSaldosBrutosCompuestos())%></td>
		</tr>
                <tr>
                    <td colspan="3" width="35%"></td>
                    <td width="60%" align="right" class="imprimir_movimientos_negrita">Su pago menos la comisión:</td>
                    <td align="right" class="imprimir_movimientos_negrita"><%=df.format(Double.parseDouble((String)parametros.get("80")))%></td>
		</tr>
                <tr>
                    <td colspan="3" width="35%"></td>
                    <td width="60%" align="right" class="imprimir_movimientos_negrita">Será de:</td>
                    <td align="right" class="imprimir_movimientos_negrita"><%=df.format((osmfaST2.getSaldoTot()+osmfaInicio.getSaldosBrutosCompuestos() - Double.parseDouble((String)parametros.get("80"))))%></td>
		</tr>
                </table>
                    </td></tr>
                <%}%>


                      
                             <%if(((String)parametros.get("59")).equals("3") & ((String)parametros.get("183")).equals("Si")){%>
        <TR><%lineasBrake++;%>
            <table width="70%">
                <TR><%lineasBrake++;%>
					<TD class="texto" COLSPAN="5">&nbsp;</TD>
				</TR>
                <TR><%lineasBrake++;%>
                    <TD width="25%" class="texto"></TD>
					<TD width="50%" bgcolor="#527AAE" colspan="3" class="imprimir_titulos" align="center">Saldos Disponibles</TD>
                    <TD width="25%" class="texto"></TD>
                </TR>
                <%if(valoresReporte[0]=='1'){%>
                <TR><%lineasBrake++;%>
                    <TD width="24%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="24%" class="imprimir_movimientos_negrita">En <%=(String)parametrosEtiquetas.get("1001")%></TD>
                    <TD width="4%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="24%" class="imprimir_movimientos_negrita" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfaST.apoEmpresa+osmfaST.intApoEmpresa-osmfaST.retiroEmpresa)%></TD>
                    <TD width="24%" class="imprimir_movimientos_negrita">&nbsp;</TD>
		</TR>
                <%}if(valoresReporte[2]=='1'){%>
                <TR><%lineasBrake++;%>
                    <TD width="22%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="23%" class="imprimir_movimientos_negrita">En <%=(String)parametrosEtiquetas.get("1002")%></TD>
                    <TD width="3%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="16%" class="imprimir_movimientos_negrita" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfaST.apoEmpleado+osmfaST.intApoEmpleado-osmfaST.retiroParticipante)%></TD>
                    <TD width="36%" class="imprimir_movimientos_negrita">&nbsp;</TD>
		</TR>
                <%}if(valoresReporte[4]=='1'){%>
                <TR><%lineasBrake++;%>
                    <TD width="22%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="23%" class="imprimir_movimientos_negrita">En <%=(String)parametrosEtiquetas.get("1003")%></TD>
                    <TD width="3%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="16%" class="imprimir_movimientos_negrita" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfaST.apoVoluntaria+osmfaST.intApoVoluntaria-osmfaST.retiroParticipanteVol)%></TD>
                    <TD width="36%" class="imprimir_movimientos_negrita">&nbsp;</TD>
		</TR>
                <%}if(valoresReporte[23]=='1'){%>
                <TR><%lineasBrake++;%>
                    <TD width="22%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="23%" class="imprimir_movimientos_negrita">En <%=(String)parametrosEtiquetas.get("1026")%></TD>
                    <TD width="3%" class="imprimir_movimientos_negrita">&nbsp;</TD>
                    <TD width="16%" class="imprimir_movimientos_negrita" ALIGN="right"><%=sis.neg.HerramientasFormato.formatoNumero(osmfaST.aportacionExtraordinaria+osmfaST.intAportacionExtraordinaria-osmfaST.retiroExtraordinarias-osmfaST.comisionDepositosExtr)%></TD>
                    <TD width="36%" class="imprimir_movimientos_negrita">&nbsp;</TD>
		</TR>
                <%}%>
            </table>
        </TR>
        <%}%>



				      <%if(!comentario.equals("0") && !("").equals(comentario.trim()) ){ %>
                        <tr><%lineasBrake++;%>
						  <td colspan="5" class="imprimir_movimientos"><br/><span class="imprimir_movimientos"><%out.print(comentario);%></span></td>
					    </tr>
                      <%}%>
                      <%if(("Si").equalsIgnoreCase((String)parametros.get("122"))){%>
            <tr><%lineasBrake++;%>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        <%= objParticipante.getNombre() %>
                  </td>
            </tr>
            <tr><%lineasBrake++;%>
                  <td>
                  &nbsp;
                  </td>
            </tr>
            <tr><%lineasBrake++;%>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        ________________________________________________________
                  </td>
            </tr>
            <tr><%lineasBrake++;%>
                  <td colspan="5" align="center" class="imprimir_movimientos">
                        Firma
                  </td>
            </tr>
        <%}
        %>
				  </table>
              </div>
              <%if(((String)parametros.get("167")).length()>1){%>
            <tr><td colspan="7" align="left" class="imprimir_movimientos_negrita"><span class="imprimir_movimientos_negrita"><%=parametros.get("167")%></span></td></tr><br/>
        <%}%>
              <%
                  descripXMLExcel += ""+lineasBrake+
                                     "</x:Row>"+
                                     "       </x:RowBreak>";%>
               <%if(participanteActual < (listaParticipantesYCuentas[0].size()-1)){%>
                 <BR style="PAGE-BREAK-BEFORE: always; mso-special-character: line-break" clear=all>
                 <%}%>
          <%}%>
        <%}
      }
      descripXMLExcel += "      </x:RowBreaks>"+
                         "     </x:PageBreaks>"+
                         "    </x:ExcelWorksheet>"+
                         "   </x:ExcelWorksheets>"+
                         "  </x:ExcelWorkbook>"+
                         " </xml>"+
                         "<![endif]-->";
    if("xls".equals(tipoDeDescarga)){
      out.print(descripXMLExcel);
	}
    }else{
      out.print("<script>window.close ();</script>");
    }
    %>
    </body>
</html>

