<%@page import="java.util.Vector"%>
<%@page import="sis.obj.ObjGrupo"%>
<%@page import="java.util.Hashtable"%>
<%@page import="sis.obj.ObjUsuario"%>
<%@page contentType="text/html" session="true" %>
<%
    String tipoMenu = request.getParameter("tipoMenu");
    ObjUsuario objUsuarioEnSesion = (ObjUsuario) session.getAttribute("ObjUsuario");
    Hashtable permisosAux = new sis.ejb.AccesoEJB().inicializaEjbPermisos().buscaPermisos(objUsuarioEnSesion.getIdUsuario());
    ObjUsuario objUsuarioMenuLateral = (ObjUsuario) session.getAttribute("ObjUsuario");
    ObjGrupo objGrupoMenuLateral= new sis.ejb.AccesoEJB().inicializaEjbGrupos().traerGrupoParaUsuarioCliente(objUsuarioEnSesion);
    if(objGrupoMenuLateral==null && session.getAttribute("empEnCorporativo") != null){
        Hashtable empEnCorporativo = (Hashtable)session.getAttribute("empEnCorporativo");
        Vector vecFondos = (Vector)empEnCorporativo.get("vecFondos");
        Vector vecCajas = (Vector)empEnCorporativo.get("vecCajas");
        Vector vecPensiones = (Vector)empEnCorporativo.get("vecPensiones");
        if(vecFondos.size()>0){
            objGrupoMenuLateral=(ObjGrupo)vecFondos.get(0);
        }else if(vecCajas.size()>0){
            objGrupoMenuLateral=(ObjGrupo)vecCajas.get(0);
        }else if(vecPensiones.size()>0){
           objGrupoMenuLateral=(ObjGrupo)vecPensiones.get(0);
        }
    }
    Hashtable parametrosMenuLateral = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupoMenuLateral.getIdGrupo());
    String planSeleccionado = (String) session.getAttribute("plan");
%>
<div id ="menu_lateral">
    <div id ="encabezado_menu_lateral">
        <%if (tipoMenu != null && tipoMenu.equals("menuFondodeAhorroCliente")) {%>
        <p>FONDO DE AHORRO</p>
        <%}
        if (tipoMenu != null && tipoMenu.equals("menuCajadeAhorroCliente")) {%>
        <p>CAJA DE AHORRO</p>
        <%}
        if (tipoMenu != null && tipoMenu.equals("menuPlandePensionesCliente")) {%>
        <p>PLAN DE PENSIONES</p>
        <%} else {%>
        <p>&nbsp;</p>
        <%}%>
    </div>
    <div id ="barra_vertical_menu_lateral">

    </div>
    <div id ="contenido_menu_lateral">

    </div>
    <div id ="ligas_menu_lateral">
        <%if (tipoMenu != null && tipoMenu.equals("menuFondodeAhorroCliente")) {
            String requestTituloFondo = request.getParameter("requestTituloFondo");
            String usuarioSeg = request.getParameter("usuarioSeg");
            String botReportes = request.getParameter("botReportes");
            String botPrestamos = request.getParameter("botPrestamos");
            String botLiquidaciones = request.getParameter("botLiquidaciones");
            String verFormatos = request.getParameter("verFormatos");
            String verDescuentos = request.getParameter("verDescuentos");
            String botAportacion = request.getParameter("botAportacion");
            String botDispersion = request.getParameter("botDispersion");
            %>
        <%if(botReportes.equals("1")){%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesReportes/menuReportesFA.jsp?plan=<%=planSeleccionado%>&requestTituloFondo=<%=requestTituloFondo%>">REPORTES</a></p>
        <%}%>
        <%if(usuarioSeg.equals("0")){
            if(botDispersion!=null && botDispersion.equals("1")){%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesReportes/validacionCifras.jsp?plan=1">PROCESO DE DISPERSION</a></p>
            <%}%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesCambios/listaParticipantesDatosPersonales.jsp?plan=<%=planSeleccionado%>">DATOS PARTICIPANTES</a></p>
        <%}%>
        <%if(botPrestamos.equals("1")){%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesPrestamos/solicitudesParticipantes.jsp?plan=<%=planSeleccionado%>&requestTituloFondo=<%=requestTituloFondo%>">PRESTAMOS</a></p>
        <%}
        if(verFormatos.equals("1")){%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesFormatos/menuFormatos.jsp?plan=<%=planSeleccionado%>&requestTituloFondo=<%=requestTituloFondo%>">FORMATOS</a></p>
        <%}
        if(verDescuentos.equals("1")){%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesHerramientas/descuentosSolicitados.jsp?plan=<%=planSeleccionado%>&requestTituloFondo=<%=requestTituloFondo%>">DESCUENTOS SOLICITADOS</a></p>
        <%}%>
            <%} else if (tipoMenu != null && tipoMenu.equals("menuCajadeAhorroCliente")) {
            String requestTituloFondo = request.getParameter("requestTituloFondo");
            String usuarioSeg = request.getParameter("usuarioSeg");
            String botReportes = request.getParameter("botReportes");
            String botPrestamos = request.getParameter("botPrestamos");
            String botLiquidaciones = request.getParameter("botLiquidaciones");
            String botVentaProductos = request.getParameter("botVentaProductos");
            String botPrepagos = request.getParameter("botPrepagos");
            String verFormatos = request.getParameter("verFormatos");
            String verDescuentos = request.getParameter("verDescuentos");
            String botAportacion = request.getParameter("botAportacion");
            String botDispersion = request.getParameter("botDispersion");
            %>
        <%if(botReportes.equals("1")){%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesReportes/menuReportesCA.jsp?plan=3&requestTituloFondo=<%=requestTituloFondo%>">REPORTES</a></p>
        <%}%>
        <%if(usuarioSeg.equals("0")){%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesCambios/listaParticipantesDatosPersonales.jsp?plan=3">DATOS PARTICIPANTES</a></p>
            <%if(botDispersion!=null && botDispersion.equals("1")){%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesReportes/validacionCifras.jsp?plan=3">PROCESO DE DISPERSION</a></p>
            <%}
        }
        if(botAportacion.equals("1")){%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesAportaciones/aportacionFA.jsp?plan=3&requestTituloFondo=<%=requestTituloFondo%>">APORTACI&Oacute;N</a></p>
        <%}
        if(verFormatos.equals("1")){%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesFormatos/menuFormatos.jsp?plan=3&requestTituloFondo=<%=requestTituloFondo%>">FORMATOS</a></p>
        <%}

        if(verDescuentos.equals("1")){%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesHerramientas/descuentosSolicitados.jsp?plan=3&requestTituloFondo=<%=requestTituloFondo%>">DESCUENTOS SOLICITADOS</a></p>
        <%}%>
            <%} else if (tipoMenu != null && tipoMenu.equals("menuPlandePensionesCliente")) {
            String requestTituloFondo = request.getParameter("requestTituloFondo");
            String pubc = request.getParameter("pubc");
            %>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesReportes/menuReportesPP.jsp?plan=2&requestTituloFondo=<%=requestTituloFondo%>">REPORTES</a></p>
            <%
        if (pubc.equals("1")) {%>
        <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../clientesCambios/listaParticipantesDatosPersonales.jsp?plan=<%=planSeleccionado%>">DATOS PARTICIPANTES</a></p>
            <%}%>
            <%}%>
    </div>
</div>