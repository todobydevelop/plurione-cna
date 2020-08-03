<%@page import="sis.obj.ObjGrupo"%>
<%@page import="sis.obj.ObjUsuario"%>
<%@page contentType="text/html" session="true" %>
<%
    String tipoMenu = request.getParameter("tipoMenu");
    ObjUsuario objUsuarioEnSesion = (ObjUsuario) session.getAttribute("ObjUsuario");
    ObjGrupo grupoObj = (ObjGrupo) session.getAttribute("ObjGrupo");
    int numeroParticipantes=0;
    try{
        numeroParticipantes=Integer.parseInt(((sis.dat.DatMenuOperaciones) session.getAttribute("DatMenuOperaciones")).getNumeroParticipantes());
    }catch(Exception e){}
%>
<div id ="menu_lateral">
    <div id ="encabezado_menu_lateral">
    <%if(tipoMenu!=null&&tipoMenu.equals("menuReglasFA") || tipoMenu!=null&&tipoMenu.equals("menuReglasPP")){%>
        <p>REGLAS</p>
    <%}if(tipoMenu!=null&&tipoMenu.equals("menuReportesFA") || tipoMenu!=null&&tipoMenu.equals("menuReportesPP")){%>
        <p>REPORTES</p>
    <%}if(tipoMenu!=null&&tipoMenu.equals("menuUsuariosFA")){%>
        <p>USUARIOS</p>
    <%}if(tipoMenu!=null&&tipoMenu.equals("menuOperacionesFA") || tipoMenu!=null&&tipoMenu.equals("menuOperacionesPP")){%>
        <p>OPERACION</p>
    <%}if(tipoMenu!=null&&tipoMenu.equals("menuOperativosFA")){%>
        <p>OPERATIVOS</p>
    <%}if(tipoMenu!=null&&tipoMenu.equals("menuIndicesFA")){%>
        <p>INDICES</p>
    <%}else{%>
        <p>&nbsp;</p>
    <%}%>
    </div>
    <div id ="barra_vertical_menu_lateral">
    </div>
    <div id ="contenido_menu_lateral">
    </div>
    <div id ="ligas_menu_lateral">
        <%if(tipoMenu!=null&&tipoMenu.equals("menuReglasFA")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionValores.jsp?ran=<%=Math.random()%>">Par&aacute;metros de la Empresa</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/reglasDelFondo.jsp?ran=<%=Math.random()%>">Reglas del Fondo</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/reglasDeLasAportaciones.jsp?ran=<%=Math.random()%>">Reglas de las Aportaciones</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/reglasDeLosIntereses.jsp?ran=<%=Math.random()%>">Reglas de los Intereses</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionPrestamos.jsp?ran=<%=Math.random()%>">Reglas de los Pr&eacute;stamos</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionRetiros.jsp?ran=<%=Math.random()%>">Reglas de los Retiros</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionLiquidaciones.jsp?ran=<%=Math.random()%>">Reglas de las Liquidaciones</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionReportes.jsp?ran=<%=Math.random()%>">Reglas de los Reportes</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionValoresOtrosParametros.jsp?ran=<%=Math.random()%>">Par&aacute;metros Adicionales</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/listaMensajes.jsp?ran=<%=Math.random()%>">Par&aacute;metros de Mensajes</a></p>
    <%}else if(tipoMenu!=null&&tipoMenu.equals("menuReglasPP")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionValores.jsp?ran=<%=Math.random()%>">Par&aacute;metros de la Empresa</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/reglasDelFondo.jsp?ran=<%=Math.random()%>">Reglas del Fondo</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/reglasDeLosIntereses.jsp?ran=<%=Math.random()%>">Reglas de los Intereses</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionLiquidaciones.jsp?ran=<%=Math.random()%>">Reglas de las Liquidaciones</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionReportes.jsp?ran=<%=Math.random()%>">Reglas de los Reportes</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/beneficiosAdquiridos.jsp?ran=<%=Math.random()%>">Beneficios Adquiridos</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionValoresOtrosParametros.jsp?ran=<%=Math.random()%>">Par&aacute;metros Adicionales</a></p>
    <%}else if(tipoMenu!=null&&tipoMenu.equals("menuUsuariosFA")){
    if(objUsuarioEnSesion.getTipo()==1){
    if(grupoObj!=null){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionUsuarios/administracionUsuarios3.jsp?ran=<%=Math.random()%>">Clientes A</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionUsuarios/administracionUsuarios4.jsp?ran=<%=Math.random()%>">Clientes B</a></p>
    <%}%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionUsuarios/administracionUsuarios2.jsp?ran=<%=Math.random()%>">Ejecutivos de Cuenta</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionUsuarios/administracionUsuarios2Ap.jsp?ran=<%=Math.random()%>">Ejecutivos de Cuenta Ap</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionUsuarios/administracionUsuarios1.jsp?ran=<%=Math.random()%>">Superusuarios</a></p>
<%}else if(objUsuarioEnSesion.getTipo()==2 || objUsuarioEnSesion.getTipo() == sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA_AP){;%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionUsuarios/administracionUsuarios3.jsp?ran=<%=Math.random()%>">Clientes A</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionUsuarios/administracionUsuarios4.jsp?ran=<%=Math.random()%>">Clientes B</a></p>
<%}%>
    <%}else if(tipoMenu!=null&&tipoMenu.equals("menuReportesFA")){
if(numeroParticipantes>0){
String tasa = request.getParameter("tasa");
String solicitante = request.getParameter("solicitante");
String fechaFin = request.getParameter("fechaFin");
String verIndividuales = request.getParameter("verIndividuales");
String op = request.getParameter("op");
String pubc=request.getParameter("pubc");
if(verIndividuales.equals("5")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReportes/menuReportesParticipantesFA.jsp?ran=<%=Math.random()%>">Reportes Individuales</a></p>
<%}else if(verIndividuales.equals("6")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReportes/menuReportesParticipantesFA.jsp?ran=<%=Math.random()%>">Reportes Individuales</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReportes/menuDescargaDeReportes.jsp?ran=<%=Math.random()%>">Descarga de Reportes</a></p>
<%}else{%>
<%--Se cambi&oacute; la forma en la que abr&iacute;a los reportes para que se abrieran en una p&aacute;gina aparte  --%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="#" onclick="javascript:window.open('../operacionReportes/resumenEstadoDeCuentaEmpresaFA.jsp?op=orig', '_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false" target="_blank">Resumen de Estado de Cta</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="#" onclick="javascript:window.open('../operacionReportes/estadoDeCuentaEmpresaFA_2.jsp?op=orig', '_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false" target="_blank">Estado de Cuenta</a></p>
    <%if(op.equals("2")){%>    
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="#" onclick="javascript:window.open('../operacionReportes/estadoDeCuentaEmpresaFA_2.jsp?ran=<%=Math.random()%>', '_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false" target="_blank">Estado de Cuenta Real</a></p>
    <%}%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="#" onclick="javascript:window.open('../operacionReportes/detalleDeMovimientosFA2.jsp?op=orig', '_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false" target="_blank">Detalle de Movimientos</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReportes/menuReportesParticipantesFA.jsp?ran=<%=Math.random()%>">Reportes Individuales</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReportes/menuDescargaDeReportes.jsp?ran=<%=Math.random()%>">Descarga de Reportes</a></p>
    <%if(pubc.equals("1")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReportes/calculadoraDePrestamos.jsp?ran=<%=Math.random()%>">Calculadora</a></p>
    <%}else if(pubc.equals("2")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReportes/calculadoraDeUniversidades.jsp?ran=<%=Math.random()%>">Calculadora</a></p>
    <%}else if(pubc.equals("3")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReportes/calculadoraDePrestamosGeneral.jsp?ran=<%=Math.random()%>">Calculadora</a></p>
    <%}%>
    <%}//Fin de la condici&oacute;n de verIndividuales
    /*
        Estas rutas nunca se activan, por lo que no aparecen en el men&uacute;:
        9 - Cubo de reportes - ../operacionReportes/cuboDeReportes.jsp
        Dispersiones - ../operacionReportes/reporteDispersiones.jsp
        Estado de Cuenta F2 - ../operacionReportes/estadoDeCuentaEmpresaFA2.jsp
        Dep&oacute;sitos extraordinarios - ../operacionReportes/resumenDFepositosFA.jsp
        Estado de Cuenta Real 2 - ../operacionReportes/estadoDeCuentaEmpresaFA_2.jsp
        Resumen de Ctrl de Grupos - ../operacionReportes/resumenDeControlFA.jsp
        Estado de Cuenta PluriOne - ../operacionReportes/estadoDeCuentaEmpresaFA.jsp
    */
        }else{%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="#">NO HAY PARTICIPANTES</a></p>
    <%  }
    }else if(tipoMenu!=null&&tipoMenu.equals("menuReportesPP")){
    if(numeroParticipantes>0){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="#" onclick="javascript:window.open('../operacionReportes/resumenEstadoDeCuentaEmpresaPP.jsp?ran=<%=Math.random()%>', '_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false" target="_blank">Resumen de Estado de Cta</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="#" onclick="javascript:window.open('../operacionReportes/estadoDeCuentaEmpresaPP2.jsp?ran=<%=Math.random()%>', '_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false" target="_blank">Estado de Cuenta</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="#" onclick="javascript:window.open('../operacionReportes/estadoDeCuentaEmpresaPP_2.jsp?ran=<%=Math.random()%>', '_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false" target="_blank">Estado de Cuenta 2</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="#" onclick="javascript:window.open('../operacionReportes/detalleDeMovimientosPP.jsp?ran=<%=Math.random()%>', '_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=630 , left=10,top=10');return false" target="_blank">Detalle de Movimientos</a></p--%>
    <%--p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReportes/detalleDeMovimientosPP.jsp?ran=<%=Math.random()%>">Detalle de Movimientos</a></p--%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReportes/menuReportesParticipantesPP.jsp?ran=<%=Math.random()%>">Reportes Individuales</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReportes/menuDescargaDeReportesPP.jsp?ran=<%=Math.random()%>">Descarga de Reportes</a></p>
    <%  }else{%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="#">NO HAY PARTICIPANTES</a></p>
    <%  }
    }else if(tipoMenu!=null&&tipoMenu.equals("menuOperacionesFA")){
        String idGrupo = request.getParameter("idGrupo");
        String repartirIntereses = request.getParameter("repartirIntereses");
    %>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionAportaciones/aportacionFA.jsp?ran=<%=Math.random()%>">Aportar</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionIntereses/menuIntereses.jsp?ran=<%=Math.random()%>">Calcular Intereses</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionPrestamos/menuPrestamos.jsp?ran=<%=Math.random()%>">Pr&eacute;stamos</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionRetiros/menuRetiros.jsp?ran=<%=Math.random()%>">Retiros</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionPrepagos/menuPrepagos.jsp?ran=<%=Math.random()%>">Pagos</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionLiquidaciones/menuLiquidaciones.jsp?ran=<%=Math.random()%>">Liquidaci&oacute;n de Participantes</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionComisiones/listaComisiones.jsp?ran=<%=Math.random()%>">Comisiones</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionCuentaEmpresa/listaCuentasEmpresa.jsp?ran=<%=Math.random()%>">Cuentas Empresa</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionLiquidaciones/liquidacionesEnTransito.jsp?ran=<%=Math.random()%>">Movimientos en tr&aacute;nsito</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionCambios/listaParticipantesDatosPersonales.jsp?ran=<%=Math.random()%>">Datos de Participantes</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionCambios/listaParticipantesCambioEnCorporativo.jsp?ran=<%=Math.random()%>">Cambios entre empresas</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionTransferencias/menuTransferencias.jsp?ran=<%=Math.random()%>">Transferencias</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionDeshacerMovimientos/deshacerMovimientos.jsp?ran=<%=Math.random()%>">Deshacer movimientos</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionAjustarMovimientos/menuAjustarMovimientos.jsp?ran=<%=Math.random()%>">Ajustar movimientos</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionFormatos/menuFormatos.jsp?idGrupo=<%=idGrupo%>&ran=<%=Math.random()%>">Formatos</a></p>
    <%
    String verIncidencias = request.getParameter("verFormatos");
    String verDepositosExtraordinarios = request.getParameter("verDepositosExtraordinarios");
    
    if(verDepositosExtraordinarios!=null && verDepositosExtraordinarios.equals("1")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionDepositosExtraordinarios/listaTipoDepositos.jsp?idGrupo=<%=idGrupo%>&ran=<%=Math.random()%>">Dep&oacute;sitos Extraordinarios</a></p>
    <%}
    
    if(verIncidencias!=null && verIncidencias.equals("1")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionIncidencias/buscaParticipantes.jsp?idGrupo=<%=idGrupo%>&ran=<%=Math.random()%>">Incidencias</a></p>
    <%}

    }else if(tipoMenu!=null&&tipoMenu.equals("menuOperacionesPP")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionAportaciones/aportacionPP.jsp?ran=<%=Math.random()%>">Aportar</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionIntereses/menuIntereses.jsp?ran=<%=Math.random()%>">Calcular Intereses</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionLiquidaciones/menuLiquidaciones.jsp?ran=<%=Math.random()%>">Liquidaci&oacute;n de Participantes</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionComisiones/listaComisiones.jsp?ran=<%=Math.random()%>">Comisiones</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionCuentaEmpresa/listaCuentasEmpresa.jsp?ran=<%=Math.random()%>">Cuentas Empresa</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionLiquidaciones/liquidacionesEnTransito.jsp?ran=<%=Math.random()%>">Movimientos en tr&aacute;nsito</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionCambios/listaParticipantesDatosPersonales.jsp?ran=<%=Math.random()%>">Datos de Participantes</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionCambios/listaParticipantesCambioEnCorporativo.jsp?ran=<%=Math.random()%>">Cambios entre empresas</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionTransferencias/menuTransferencias.jsp?ran=<%=Math.random()%>">Transferencias</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionDeshacerMovimientos/deshacerMovimientos.jsp?ran=<%=Math.random()%>">Deshacer movimientos</a></p>
    <%}else if(tipoMenu!=null&&tipoMenu.equals("menuOperativosFA")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReportes/EstadoActual.jsp?ran=<%=Math.random()%>">Estado Actual</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionConstantes.jsp?ran=<%=Math.random()%>">Definir Constantes Prestamo</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionConstantesSistema.jsp?ran=<%=Math.random()%>">Definir Constantes Sistema</a></p>
    <%}else if(tipoMenu!=null&&tipoMenu.equals("menuOperativosPP")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionReglas/definicionConstantesSistema.jsp?ran=<%=Math.random()%>">Definir Constantes Sistema</a></p>
    <%}else if(tipoMenu!=null&&tipoMenu.equals("menuIndicesFA")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionIndices/reglasDelPlan.jsp?ran=<%=Math.random()%>">Salario m&iacute;nimo y relacionados</a></p>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionIndices/indices.jsp?ran=<%=Math.random()%>">Indices</a></p>
    <%}else if(tipoMenu!=null&&tipoMenu.equals("menuIndicesPP")){%>
    <p><img src="../imagenes/vineta.png" height="10" alt=">"/><a href="../operacionIndices/reglasDelPlan.jsp?ran=<%=Math.random()%>">Salario m&iacute;nimo y relacionados</a></p>
    <%}%>
    </div>
</div>