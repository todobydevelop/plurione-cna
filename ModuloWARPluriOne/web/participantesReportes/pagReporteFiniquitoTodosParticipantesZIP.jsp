<%@page language="java" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*,java.text.*,sis.dat.*" session="true"%>
<%@page import="java.util.*, sis.ejb.*, sis.obj.*"%> 
<%
    String tipoDeDescarga = request.getParameter("descarga");
    if ("zip".equals(tipoDeDescarga)) {
        response.setContentType("application/zip");

        String orden = "nombreParticipante ASC";

        if (request.getParameter("orden") != null) {
            orden = request.getParameter("orden");
            if (orden.equals("nombre")) {
                orden = "nombreParticipante ASC";
            } else if (orden.equals("clave")) {
                orden = "claveParticipante ASC";
            }
        }

        if (((String) request.getParameter("tipoUsuario")) != null) {
            ObjUsuario objUsuario = (ObjUsuario) session.getAttribute("ObjUsuario");
            ResourceBundle rutas = ResourceBundle.getBundle("sis.pro.rutas");
            String carpetaTemporal = rutas.getString("rutaDocumentosCliente");

            String strIdGrupo = request.getParameter("idGrupo");
            String nombreGrupo = request.getParameter("nombreGrupo").toString();
            String fechaSeleccionada = (String) request.getParameter("fechaSeleccionada");

            String plan = request.getParameter("plan");

            int idGrupo = Integer.parseInt(strIdGrupo);
            Vector listaParticipantesYCuentas[] = new Vector[3];
            int paginas = 0;
            int tamanioPagina = 0;
            /*Datos para aplicar filtro*/
            String filtrar = request.getParameter("filtrar");

            sis.ejb.EjbParticipantesRemote ejbParticipantes = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();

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
                listaParticipantesYCuentas = ejbParticipantes.traerSeccionParticipantesYcuentasDeUnGrupoFiltroIDS_Orden(idGrupo, plan, (1 + ((paginas * tamanioPagina) - tamanioPagina)), (paginas * tamanioPagina), idsResultado, orden);
            } else {
                if (filtrar != null) {
                    if (filtrar.equals("Filtrar")) {
                        paginas = Integer.parseInt(request.getParameter("pagina"));
                        tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
                        listaParticipantesYCuentas = ejbParticipantes.traerSeccionParticipantesYcuentasDeUnGrupoFiltroN_Orden(idGrupo, plan, (1 + ((paginas * tamanioPagina) - tamanioPagina)), (paginas * tamanioPagina), arrayIds, queryEjecutar, orden);
                    }
                } else {//sin filtro
                    if (request.getParameter("pagina") != null) {
                        paginas = Integer.parseInt(request.getParameter("pagina"));
                        tamanioPagina = Integer.parseInt(request.getParameter("tamanioPagina"));
                        listaParticipantesYCuentas = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerSeccionParticipantesYCuentasDeUnGrupo_Orden(idGrupo, plan, (1 + ((paginas * tamanioPagina) - tamanioPagina)), (paginas * tamanioPagina), (String) session.getAttribute("PatronClasificacion"), orden);
                    } else {
                        listaParticipantesYCuentas = new sis.ejb.AccesoEJB().inicializaEjbReporteFiniquito().traerTodosLosParticipantesYCuetnasDeUnGrupoConClasificacion(idGrupo, plan);
                    }
                }
            }
            String fileNames[] = new String[listaParticipantesYCuentas[0].size()];
            for (int participanteActual = 0; participanteActual < listaParticipantesYCuentas[0].size(); participanteActual++) {
                ObjParticipante objParticipante = (ObjParticipante) listaParticipantesYCuentas[0].elementAt(participanteActual);
                ObjCuenta objCuenta = (ObjCuenta) listaParticipantesYCuentas[1].elementAt(participanteActual);
                long fechaLiquidacion = ((Long) listaParticipantesYCuentas[2].elementAt(participanteActual)).longValue();
                String rutaURL = request.getRequestURL().toString().replaceAll("pagReporteFiniquitoTodosParticipantesZIP.jsp", "") + "pagReporteFiniquito.jsp?nombreGrupo=" + nombreGrupo + "&idParticipante=" + objParticipante.getIdParticipante() + "&idUsuario=" + objUsuario.getIdUsuario() + "&plan=" + plan + "&descarga=pdf&fechaSeleccionada=" + fechaSeleccionada;
                NegPDF.guardaPagina(carpetaTemporal + objParticipante.getNombre() + ".pdf", rutaURL);

                //Guardando nombres para elzip
                fileNames[participanteActual] = carpetaTemporal + objParticipante.getNombre() + ".pdf";

            }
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
    }
%>

