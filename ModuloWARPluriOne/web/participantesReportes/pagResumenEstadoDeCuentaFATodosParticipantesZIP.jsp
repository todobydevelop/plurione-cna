<%@ page language="java" import="sis.obj.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*,sis.dat.*" session="true"%>
<%
    String tipoDeDescarga = request.getParameter("descarga");
    if ("zip".equals(tipoDeDescarga)) {
        response.setContentType("application/zip");

            ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
            ResourceBundle rutas = ResourceBundle.getBundle("sis.pro.rutas");
            String carpetaTemporal = rutas.getString("rutaDocumentosCliente");

    String orden = "nombreParticipante ASC";

    if (request.getParameter("orden") != null) {
        orden = request.getParameter("orden");
        if (orden.equals("nombre")) {
            orden = "nombreParticipante ASC";
        } else if (orden.equals("clave")) {
            orden = "claveParticipante ASC";
        }
    }

    sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

    String strIdGrupo = request.getParameter("idGrupo");
    String plan = request.getParameter("plan");
    int idGrupo = Integer.parseInt(strIdGrupo);

    Vector[] listaParticipantes = null;
    int paginas = 0;
    int tamanioPagina = 0;
    /*Datos para aplicar filtro*/
    String filtrar = request.getParameter("filtrar");

    //ArrayList arrayIds= (ArrayList)session.getAttribute("idparticipantesFiltrados");
    ArrayList arrayIds = null;
    String queryEjecutar = "";
    if (((String[]) request.getParameterValues("idparticipantesFiltrados")) != null) {
        String[] SarrayIds = (String[]) request.getParameterValues("idparticipantesFiltrados");
        arrayIds = new ArrayList(Arrays.asList(SarrayIds));
        queryEjecutar = (String) session.getAttribute("consultaParticipantesFiltrados");
    } else {
        arrayIds = (ArrayList) session.getAttribute("idparticipantesFiltrados");
        queryEjecutar = (String) session.getAttribute("consultaParticipantesFiltrados");
    }

    if (request.getParameter("idsResultado") != null) {
        paginas = Integer.parseInt(request.getParameter("pagina"));
        tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
        String idsResultado = request.getParameter("idsResultado");
        listaParticipantes = ejbParticipantes.traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS_Orden(idGrupo, plan, (1 + ((paginas * tamanioPagina) - tamanioPagina)), (paginas * tamanioPagina), idsResultado, orden);
    } else {
        if (filtrar != null) {
            if (filtrar.equals("Filtrar")) {
                paginas = Integer.parseInt(request.getParameter("pagina"));
                // listaParticipantes  = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacionFiltro(idGrupo, plan,arrayIds);
                tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
                listaParticipantes = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerSeccionParticipantesYCuentasDeUnGrupoFiltroN_Orden(idGrupo, plan, (1 + ((paginas * tamanioPagina) - tamanioPagina)), (paginas * tamanioPagina), arrayIds, queryEjecutar, orden);

            }
        } else {//sin filtro
            if (request.getParameter("pagina") != null) {
                paginas = Integer.parseInt(request.getParameter("pagina"));
                tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
                listaParticipantes = ejbParticipantes.traerSeccionParticipantesYcuentasDeUnGrupo_Orden(idGrupo, plan, (1 + ((paginas * tamanioPagina) - tamanioPagina)), (paginas * tamanioPagina), (String) session.getAttribute("PatronClasificacion"), orden);
            } else {
                listaParticipantes = ejbParticipantes.traerTodosLosParticipantesYcuentasDeUnGrupo_Orden(idGrupo, plan, orden);
            }
        }
    }

    String nombreGrupo = request.getParameter("nombreGrupo");
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);

    String requestParametroFechaseleccionada = (String) request.getParameter("fechaSeleccionada");
    long fechaSeleccionada = HerramientasFecha.convierteCadenaALong(requestParametroFechaseleccionada);
    //long fechaSeleccionada = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objParticipante.getIdGrupo(),plan);
    String fechaBase = HerramientasFecha.fechaDiaMesAnio(new Date(fechaSeleccionada));

    String fechaEnCalendario = request.getParameter("fechaSeleccionada");
    if (fechaEnCalendario != null) {
        fechaSeleccionada = HerramientasFecha.convierteCadenaALong(fechaEnCalendario);
    }

    
    String fileNames[] = new String[listaParticipantes[0].size()];

    for (int participanteActual = 0; participanteActual < listaParticipantes[0].size(); participanteActual++) {

        ObjParticipante objParticipante = (ObjParticipante) listaParticipantes[0].get(participanteActual);

        if (objParticipante != null) {
            String rutaURL = request.getRequestURL().toString().replaceAll("pagReporteFiniquitoTodosParticipantesZIP.jsp", "") + "pagResumenEstadoDeCuentaFA.jsp?nombreGrupo=" + nombreGrupo + "&idParticipante=" + objParticipante.getIdParticipante() + "&idUsuario=" + objUsuario.getIdUsuario() + "&plan=" + plan + "&descarga=pdf&fechaSeleccionada=" + fechaSeleccionada;
            NegPDF.guardaPagina(carpetaTemporal + objParticipante.getNombre() + ".pdf", rutaURL);

            //Guardando nombres para elzip
            fileNames[participanteActual] = carpetaTemporal + objParticipante.getNombre() + ".pdf";
        }//fin del if
    }//fin del for
    String nombreZip = carpetaTemporal + nombreGrupo + ".zip";
    NegPDF.guardaZIP(nombreZip, fileNames, true);
    response.setHeader("Content-Disposition", "attachment; filename=\"" + nombreZip + "\"");
    java.io.FileInputStream fileInputStream = new java.io.FileInputStream(nombreZip);

    int i;
    while ((i = fileInputStream.read()) != -1) {
        out.write(i);
    }
    fileInputStream.close();
    }
%>