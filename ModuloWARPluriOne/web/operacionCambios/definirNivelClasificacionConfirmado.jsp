<%@page contentType="text/html;charset=iso-8859-1" import="sis.obj.*,sis.ejb.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    EjbGruposRemote ejbGruposRemote = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
    EjbUsuariosRemote ejbUsuariosRemote = new sis.ejb.AccesoEJB().inicializaEjbUsuarios();
    ObjClasificacion objClasificacionAux = new ObjClasificacion();
    int idUsuario = 0;
    boolean exitoUsuario = false;
    boolean exitoClasificacion = false;

    String codigo = request.getParameter("codigo");
    String descripcion = request.getParameter("descripcion");
    int idTipoClasificacion = Integer.parseInt(request.getParameter("idTipoClasificacion"));
    int idDependencia = Integer.parseInt(request.getParameter("idDependencia"));

    String validaciones = new sis.neg.NegValidacion().validaCamposClasificacion(codigo,descripcion);
    if(validaciones.equals("") || validaciones == null){
           validaciones = ejbGruposRemote.verificaCodigoClasificacionXSegmento(objGrupo.getIdGrupo(),idTipoClasificacion,idDependencia,codigo);
    if(validaciones.equals("") || validaciones == null){

        String tempLogin = "tempLogin";
        String tempPassword = "";
        Random randomGenerator = new Random();
        for (int i=1; i<=6; i++){
          int randomInt = randomGenerator.nextInt(9);
          tempPassword = tempPassword + randomInt;
        }
        ObjUsuario objUsuarioClasificacion = new ObjUsuario();
        objUsuarioClasificacion.setLogin(tempLogin);
        objUsuarioClasificacion.setPassword(tempPassword);
        objUsuarioClasificacion.setNombre("Usuario de "+objGrupo.getNombre());
        objUsuarioClasificacion.setDireccionCorreo("sincorreo@corporativo-ag.com.mx");
        objUsuarioClasificacion.setTelefono("55");
        objUsuarioClasificacion.setTipo(NegConstantes.TIPO_USUARIO_SEGMENTACION_REGION);
        objUsuarioClasificacion.setPasswordEliminarEmpresa(Integer.toString(objGrupo.getIdGrupo()));
        idUsuario = ejbUsuariosRemote.insertaUsuarioConPermisoAGrupo(objUsuarioClasificacion, objGrupo.getIdGrupo(), Integer.parseInt(plan));
        if (idUsuario!=0){
            tempLogin = "uc".concat(Integer.toString(objGrupo.getIdGrupo()))+"t".concat(Integer.toString(idTipoClasificacion))+"id".concat(Integer.toString(idUsuario));
            objUsuarioClasificacion.setLogin(tempLogin);
            exitoUsuario = ejbUsuariosRemote.actualizaUsuario(idUsuario, objUsuarioClasificacion);
            objClasificacionAux.setIdGrupo(objGrupo.getIdGrupo());
            objClasificacionAux.setIdTipoClasificacion(idTipoClasificacion);
            objClasificacionAux.setCodigo(codigo);
            objClasificacionAux.setDescripcion(descripcion);
            objClasificacionAux.setIdUsuario(idUsuario);
            objClasificacionAux.setIdDependencia(idDependencia);
            exitoClasificacion = ejbGruposRemote.insertaClasificacion(objClasificacionAux);
%>
<BR><BR>
<TABLE width="60%" bgcolor="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEFINIR NIVEL CLASIFICACION</B></TD></TR>
    <TR align="center">
        <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR align="center"><TD>
            <%if (exitoUsuario && exitoClasificacion){%>
            <jsp:forward page="definirClasificacion.jsp"></jsp:forward>
            <%}else{%>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR align="center">
                        <TD CLASS="instruccion" BGCOLOR="#DDDDDD" align="center">NO se registro la Clasificacion!</TD>
                    </TR>
                </TABLE>
            <%}%>
                </TD></TR>
                <TR><TD>&nbsp;</TD></TR>
                <TR>
                    <TD align="center"><A HREF="definirClasificacion.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD>
                </TR>
            </TABLE>
            </CENTER>
            <BR>
        </TD>
    </TR>
</TABLE>
        <%}
    }else{%>
        <jsp:forward page="definirNivelClasificacion.jsp"><jsp:param name="mensaje" value="<%=validaciones%>"/></jsp:forward>
    <%}}else{%>
        <jsp:forward page="definirNivelClasificacion.jsp"><jsp:param name="mensaje" value="<%=validaciones%>"/></jsp:forward>
    <%}%>
<BR><BR>
<%@ include file="../operacion/base.jsp" %>
