<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*,sis.dat.*" session="true"%>
<%
    String parametrosFlash = (String) session.getAttribute("parametrosMenu");

    String conComision;

    String comision;
    String tipo;
    String tipoLiq;
    String operacion;
    String problemas;
    String claveA;
    String planUtilizado;
    String lista[] = (String[]) session.getAttribute("lista");
    comision = (String) session.getAttribute("comision");
    tipo = (String) session.getAttribute("tipo");
    tipoLiq = (String) session.getAttribute("tipoLiq");
    operacion = (String) session.getAttribute("operacion");
    problemas = ((String) session.getAttribute("problemas") != null) ? (String) session.getAttribute("problemas") : "";
    claveA = ((String) session.getAttribute("claveA") != null) ? (String) session.getAttribute("claveA") : "";
    planUtilizado = (String) session.getAttribute("plan");
    conComision = (String) session.getAttribute("comision");
    session.removeAttribute("comision");
    session.removeAttribute("tipo");
    session.removeAttribute("tipoLiq");
    session.removeAttribute("operacion");
    session.removeAttribute("problemas");
    session.removeAttribute("claveA");

    /*
System.out.println("lista : " + lista);
System.out.println("comision : " + comision);
System.out.println("tipo : " + tipo);
System.out.println("tipoLiq : " + tipoLiq);
System.out.println("operacion : " + operacion);
System.out.println("problemas : " + problemas);
System.out.println("claveA : " + claveA);
System.out.println("planUtilizado : " + planUtilizado);
System.out.println("conComision : " + conComision);
     */

    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%    int idGrupo = objGrupo.getIdGrupo();
    String nombreArchivo = "dispersion.xls";

    int numParticipantes = lista.length;

    String descripcion = "";
    double montoTotal = 0;
    String cad = "";
    boolean errorInsertarDatos = false;
    Hashtable aplicaDisperion = null;
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(idGrupo);
    String correosDeParametro = (String) parametros.get("150");

    ObjUsuario usuario = null;
    Vector usuarios = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo(2, objGrupo.getIdGrupo());
    Vector usuariosAP = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo(sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA_AP, objGrupo.getIdGrupo());
    usuarios.addAll(usuariosAP);

    if (usuarios.size() > 0) {
        usuario = (ObjUsuario) usuarios.elementAt(0);
    }

    sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
    boolean envio = false;
    if (operacion.equals("0")) {
        descripcion = "Se completo carta de dispersion de " + (numParticipantes - 1) + " participantes";
        String montoPrestamo[] = (String[]) session.getAttribute("montoPrestamo");

        try {
            aplicaDisperion = new sis.ejb.AccesoEJB().inicializaEjbLiquidaciones().aplicarDispersiones2(lista, montoPrestamo, conComision, idGrupo, 1, tipoLiq, tipo);
        } catch (Exception e) {
            errorInsertarDatos = true;
        e.printStackTrace();
        }

    String folio = "SIN FOLIO";
    String password = "NO HAY PASSWORD";
    String strMonto = "";
    String errorDispersion = "";
    
    String msgError = "";
    
    if(aplicaDisperion!=null){
        folio = (String)aplicaDisperion.get("folio");
        password = (String)aplicaDisperion.get("password");
        strMonto = (String)aplicaDisperion.get("monto");
        errorDispersion = (String)aplicaDisperion.get("error");
        
        if(folio==null){
            errorInsertarDatos = true;
            msgError = "No se gener&oacute; folio. Imposible generar la carta.";
        }
        
        if(errorDispersion!=null && errorDispersion.length()>0){
            errorInsertarDatos = true;
            msgError = errorDispersion;
        }
    }else{
            errorInsertarDatos = true;
            msgError = "No se termin&oacute; el proceso de dispersi&oacute;n. Imposible generar la carta.";
    }

    if(!errorInsertarDatos){
            double monto = strMonto != null ? Double.parseDouble(strMonto) : 0;

            if (tipo.equals("0")) {
                cad = new NegInformacionMail().completaInformacionMailDispersiones(objGrupo.getNombre(), folio, password, ("" + (numParticipantes - 1)), monto, parametros);
            } else {
                cad = new NegInformacionMail().completaInformacionMailDispersiones(objGrupo.getNombre(), folio, password, ("" + (numParticipantes - 1)), monto, parametros);
            }

            if (usuario != null) {
                try {
                    if (operacion.equals("0")) {
                        epr.enviarMail("200.57.71.82", "sistemaFondos@monex.com.mx", usuario.getDireccionCorreo(), "jcardenas@monex.com.mx", "Envio de Dispersión - Sistema Fondos", cad, correosDeParametro.trim());
                    } else {
                        epr.enviarMail("200.57.71.82", "sistemaFondos@monex.com.mx", usuario.getDireccionCorreo(), "jcardenas@monex.com.mx", "Envio de Traspasos a Cuenta de la Empresa - Sistema Fondos", cad, correosDeParametro.trim());
                    }
                } catch (Exception e) {
                    envio = false;
                    e.printStackTrace();
                }
            }
////////////////////////////////////////////////////////////////////////////////
            String confirmacion = null;
            String tipoCarta = (String) session.getAttribute("tipoCarta");
            session.removeAttribute("tipoCarta");

            if (!claveA.equals("claveA")) { // Registro de las reglas que no se cumplieron, pero fueron aprobadas
                String nombreUsuarioAP = "";
                int idUsuarioAP = 0;
                for (int i = 0; i < usuariosAP.size(); i++) {
                    ObjUsuario ou = (ObjUsuario) usuarios.elementAt(i);
                    if (ou.getPasswordEliminarEmpresa().equals(claveA)) {
                        nombreUsuarioAP = ou.getNombre();
                        idUsuarioAP = ou.getIdUsuario();
                    }
                }
                long hora = System.currentTimeMillis();
                String descripcionAP = nombreUsuarioAP + ";" + problemas + ";" + folio;
                sis.neg.NegBitacora.insertaBitacora(idUsuarioAP, 102, sis.neg.NegConstantes.TIPO_USUARIO_EJECUTIVO_CUENTA_AP, objGrupo.getIdGrupo(), hora, 0.0, descripcionAP, hora, hora, planUtilizado);
            }

            /*SECCION DEL REGISTRO DE CARTAS EN PDF*/
            response.sendRedirect("pagCartaDispersionGeneral.jsp?comision=" + comision + "&tipoLiq=" + tipoLiq + "&tipo=" + tipo + "&operacion=" + operacion + "&plan=" + planUtilizado + "&guardar=si" + "&descripcion=" + descripcion + "&folio=" + folio + "&contrasenia=" + password + "&monto=" + monto + "&idGrupo=" + idGrupo + "&visualizacionCarta=" + parametros.get("201"));
%>
<%
} else {%>
<BR><BR>
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>ERROR - APLICAR PROCESO DE DISPERSION</B></TD></TR>
        <TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Ocurri&oacute; un Error al aplicar la dispersi&oacute;n, verificar que el contrato sea válido.</TD></TR>
                <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED"><%=msgError%></TD></TR>
                <%if(usuario==null){%><TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No se han definido ejecutivos para esta empresa.</TD></TR><%}%>
                <TR><TD align="center"><a href="validacionCifras.jsp?plan=<%=planUtilizado%>&tipo=<%=tipo%>&operacion=<%=operacion%>"><img alt="" src="../imagenes/botonRegresar.gif" border="0"/></a></TD></TR>
            </TABLE>
        </CENTER>
        <BR>
        </TD>
        </TR>
    </TABLE>
</CENTER>
<%}
} else {
    descripcion = "Se solicitó el traspaso para " + (numParticipantes - 1) + " participantes";
    String montoPrestamo[] = (String[]) session.getAttribute("montoPrestamo");
    String monto[] = (String[]) session.getAttribute("montos");
    Hashtable completarInformacion = null;

    double montoComision = 0;
    if (((String) (parametros.get("146"))).equals("Si")) {
        montoComision = (Double.parseDouble((String) parametros.get("147")));
    }

    if (tipo.equals("0")) {
        completarInformacion = new NegInformacionMail().completaInformacionMailTraspasos(objGrupo.getNombre(), lista, monto, "Liquidación", "" + montoComision);
        cad = (String) completarInformacion.get("cadCorreo");

        for (int h = 0; h < monto.length; h++) {
            montoTotal += Double.parseDouble(monto[h]);
        }

    } else {
        completarInformacion = new NegInformacionMail().completaInformacionMailTraspasos(objGrupo.getNombre(), lista, montoPrestamo, "Préstamo", "" + montoComision);
        cad = (String) completarInformacion.get("cadCorreo");

        for (int h = 0; h < montoPrestamo.length; h++) {
            montoTotal += Double.parseDouble(montoPrestamo[h]);
        }
    }

    if (usuario != null) {
        try {
            if (operacion.equals("0")) {
                epr.enviarMail("200.57.71.82", "sistemaFondos@monex.com.mx", usuario.getDireccionCorreo(), "jcardenas@monex.com.mx", "Envio de Dispersión - Sistema Fondos", cad, correosDeParametro.trim());
            } else {
                epr.enviarMail("200.57.71.82", "sistemaFondos@monex.com.mx", usuario.getDireccionCorreo(), "jcardenas@monex.com.mx", "Envio de Traspasos a Cuenta de la Empresa - Sistema Fondos", cad, correosDeParametro.trim());
            }
        } catch (Exception e) {
            envio = false;
            e.printStackTrace();
        }
    }

    long hora = System.currentTimeMillis();
    String cadBitacora = "Se realizó el traspaso para " + (numParticipantes - 1) + " participantes";
    cadBitacora += "<BR>" + (String) completarInformacion.get("cadBitacora");

    sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 88, 3, objGrupo.getIdGrupo(), hora, montoTotal, cadBitacora, hora, hora, planUtilizado);

    session.removeAttribute("montoPrestamo");
    session.removeAttribute("montos");
%>
<BR><BR>
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>APLICAR PROCESO DE DISPERSION</B></TD></TR>
        <TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED"><%=descripcion%></TD></TR>
                <%if(usuario==null){%><TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">NOTA: No se han definido ejecutivos para esta empresa.</TD></TR><%}%>
                <TR><TD align="center"><a href="validacionCifras.jsp?plan=<%=planUtilizado%>&tipo=<%=tipo%>&operacion=<%=operacion%>"><img alt="" src="../imagenes/botonRegresar.gif" border="0"/></a></TD></TR>
            </TABLE>
        </CENTER>
        <BR>
        </TD>
        </TR>
    </TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>