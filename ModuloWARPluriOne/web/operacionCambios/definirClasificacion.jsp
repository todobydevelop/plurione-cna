<%@page contentType="text/html;charset=utf-8" import="sis.ejb.*,sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%    EjbGruposRemote ejbGruposRemote = new sis.ejb.AccesoEJB().inicializaEjbGrupos();
    Hashtable htTipoClasificacion = ejbGruposRemote.traerTiposClasificacion();
    ObjTipoClasificacion objTipoClasificacion1 = (ObjTipoClasificacion) htTipoClasificacion.get("1");
    ObjTipoClasificacion objTipoClasificacion2 = (ObjTipoClasificacion) htTipoClasificacion.get("2");
    ObjTipoClasificacion objTipoClasificacion3 = (ObjTipoClasificacion) htTipoClasificacion.get("3");
    ObjTipoClasificacion objTipoClasificacion4 = (ObjTipoClasificacion) htTipoClasificacion.get("4");
    ObjTipoClasificacion objTipoClasificacion5 = (ObjTipoClasificacion) htTipoClasificacion.get("5");
    ObjTipoClasificacion objTipoClasificacion6 = (ObjTipoClasificacion) htTipoClasificacion.get("6");
    Vector nivelUno = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion1.getId(), 0);
    session.setAttribute("htTipoClasificacion", htTipoClasificacion);
%>
<BR><BR>
<CENTER>
    <form method="POST" action="definirNivelClasificacion.jsp" name="definirClasificacion">
        <TABLE width="70%" bgcolor="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DEFINIR CLASIFICACION</B></TD></TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <BR>
            <CENTER>
	
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <TR>
                        <TD colspan="3" align="center"><input type="submit" name="definirNivel" value="Definir Nivel Region"></TD>
                    </TR>
                    <TR>
                        <TD colspan="3" align="center"><input type="button" onclick="window.location = '../operacionCambios/definirClasificacionPorArchivo.jsp';" name="definirNivel" value="Archivo CSV"></TD>
                    </TR>
                    <TR><TD>&nbsp;</TD></TR>
                    <TR><TD>
                            <%if (nivelUno.size() > 0) {%>
                            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0">
                                <TR>
                                    <TD bgcolor="#0089CF" CLASS="Subseccion" align="center">Nivel Region</TD>
                                </TR>
                                <%for (int i1 = 0; i1 < nivelUno.size(); i1++) {
                                        ObjClasificacion objClasificacion1 = new ObjClasificacion();
                                        objClasificacion1 = (ObjClasificacion) (nivelUno.elementAt(i1));%>
                                <TR valign="top">
                                    <TD BGCOLOR="#DDDDDD"><A CLASS="lista"><%=objClasificacion1.getCodigo() + "-" + objClasificacion1.getDescripcion()%></A></TD>
                                    <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="definirNivelClasificacion.jsp?idTipoClasificacion=<%=objTipoClasificacion2.getId()%>&idDependencia=<%=objClasificacion1.getId()%>">+</A></TD>
                                    <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="eliminarNivelClasificacion.jsp?id=<%=objClasificacion1.getId()%>&idUsuario=<%=objClasificacion1.getIdUsuario()%>&idTipoClasificacion=<%=objTipoClasificacion1.getId()%>">-</A></TD>
                                    <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="modificarNivelClasificacion.jsp?id=<%=objClasificacion1.getId()%>">M</A></TD>
                                            <%Vector nivelDos = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion2.getId(), objClasificacion1.getId());
                                                if (nivelDos.size() > 0) {%>
                                    <TD>
                                        <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0">
                                            <%for (int i2 = 0; i2 < nivelDos.size(); i2++) {
                                                    ObjClasificacion objClasificacion2 = new ObjClasificacion();
                                                    objClasificacion2 = (ObjClasificacion) (nivelDos.elementAt(i2));%>
                                            <TR valign="top">
                                                <TD BGCOLOR="#DDDDDD"><A CLASS="lista"><%=objClasificacion2.getCodigo() + "-" + objClasificacion2.getDescripcion()%></A></TD>
                                                <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="definirNivelClasificacion.jsp?idTipoClasificacion=<%=objTipoClasificacion3.getId()%>&idDependencia=<%=objClasificacion2.getId()%>">+</A></TD>
                                                <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="eliminarNivelClasificacion.jsp?id=<%=objClasificacion2.getId()%>&idUsuario=<%=objClasificacion2.getIdUsuario()%>&idTipoClasificacion=<%=objTipoClasificacion2.getId()%>">-</A></TD>
                                                <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="modificarNivelClasificacion.jsp?id=<%=objClasificacion2.getId()%>">M</A></TD>
                                                        <%Vector nivelTres = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion3.getId(), objClasificacion2.getId());
                                                            if (nivelTres.size() > 0) {%>
                                                <TD>
                                                    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0">
                                                        <%for (int i3 = 0; i3 < nivelTres.size(); i3++) {
                                                                ObjClasificacion objClasificacion3 = new ObjClasificacion();
                                                                objClasificacion3 = (ObjClasificacion) (nivelTres.elementAt(i3));
                                                                if (objClasificacion3.getCodigo() == null) {
                                                                    objClasificacion3.setCodigo("");

                                                                }

                                                                if (objClasificacion3.getCodigo().equals("0")) {
                                                                    objClasificacion3.setCodigo("");

                                                                }

                                                                if (objClasificacion3.getDescripcion().equals("0")) {
                                                                    objClasificacion3.setDescripcion("");

                                                                }

                                                                if (objClasificacion3.getDescripcion()== null) {
                                                                    objClasificacion3.setCodigo("");

                                                                }
                                                        %>
                                                         <TR valign="top">
                                                            <TD BGCOLOR="#DDDDDD"><A CLASS="lista"><%=objClasificacion3.getCodigo() + "-" + objClasificacion3.getDescripcion()%></A></TD>
                                                            <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="definirNivelClasificacion.jsp?idTipoClasificacion=<%=objTipoClasificacion4.getId()%>&idDependencia=<%=objClasificacion3.getId()%>">+</A></TD>
                                                            <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="eliminarNivelClasificacion.jsp?id=<%=objClasificacion3.getId()%>&idUsuario=<%=objClasificacion3.getIdUsuario()%>&idTipoClasificacion=<%=objTipoClasificacion3.getId()%>">-</A></TD>
                                                            <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="modificarNivelClasificacion.jsp?id=<%=objClasificacion3.getId()%>">M</A></TD>
                                                                    <%Vector nivelCuatro = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion4.getId(), objClasificacion3.getId());
                                                                        if (nivelCuatro.size() > 0) {%>
                                                            <TD>
                                                                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0">
                                                                    <%for (int i4 = 0; i4 < nivelCuatro.size(); i4++) {
                                                                            ObjClasificacion objClasificacion4 = new ObjClasificacion();
                                                                            objClasificacion4 = (ObjClasificacion) (nivelCuatro.elementAt(i4));%>
                                                                    <TR valign="top">
                                                                        <TD BGCOLOR="#DDDDDD"><A CLASS="lista"><%=objClasificacion4.getCodigo() + "-" + objClasificacion4.getDescripcion()%></A></TD>
                                                                        <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="definirNivelClasificacion.jsp?idTipoClasificacion=<%=objTipoClasificacion5.getId()%>&idDependencia=<%=objClasificacion4.getId()%>">+</A></TD>
                                                                        <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="eliminarNivelClasificacion.jsp?id=<%=objClasificacion4.getId()%>&idUsuario=<%=objClasificacion4.getIdUsuario()%>&idTipoClasificacion=<%=objTipoClasificacion4.getId()%>">-</A></TD>
                                                                        <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="modificarNivelClasificacion.jsp?id=<%=objClasificacion4.getId()%>">M</A></TD>
                                                                                <%Vector nivelCinco = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion5.getId(), objClasificacion4.getId());
                                                                                    if (nivelCinco.size() > 0) {%>
                                                                        <TD>
                                                                            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0">
                                                                                <%for (int i5 = 0; i5 < nivelCinco.size(); i5++) {
                                                                                        ObjClasificacion objClasificacion5 = new ObjClasificacion();
                                                                                        objClasificacion5 = (ObjClasificacion) (nivelCinco.elementAt(i5));

                                                                                %>
                                                                                <TR valign="top">
                                                                                    <TD BGCOLOR="#DDDDDD"><A CLASS="lista"><%=objClasificacion5.getCodigo() + "-" + objClasificacion5.getDescripcion()%></A></TD>
                                                                                    <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="definirNivelClasificacion.jsp?idTipoClasificacion=<%=objTipoClasificacion6.getId()%>&idDependencia=<%=objClasificacion5.getId()%>">+</A></TD>
                                                                                    <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="eliminarNivelClasificacion.jsp?id=<%=objClasificacion5.getId()%>&idUsuario=<%=objClasificacion5.getIdUsuario()%>&idTipoClasificacion=<%=objTipoClasificacion5.getId()%>">-</A></TD>
                                                                                    <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="modificarNivelClasificacion.jsp?id=<%=objClasificacion5.getId()%>">M</A></TD>
                                                                                            <%Vector nivelSeis = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion6.getId(), objClasificacion5.getId());
                                                                                                if (nivelSeis.size() > 0) {%>
                                                                                    <TD>
                                                                                        <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0">
                                                                                            <%for (int i6 = 0; i6 < nivelSeis.size(); i6++) {
                                                                                                    ObjClasificacion objClasificacion6 = new ObjClasificacion();
                                                                                                    objClasificacion6 = (ObjClasificacion) (nivelSeis.elementAt(i6));

                                                                                            %>
                                                                                            <TR valign="top">
                                                                                                <TD BGCOLOR="#DDDDDD"><A CLASS="lista"><%=objClasificacion6.getCodigo() + "-" + objClasificacion6.getDescripcion()%></A></TD>
                                                                                                <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="eliminarNivelClasificacion.jsp?id=<%=objClasificacion6.getId()%>&idUsuario=<%=objClasificacion6.getIdUsuario()%>&idTipoClasificacion=<%=objTipoClasificacion6.getId()%>">-</A></TD>
                                                                                                <TD BGCOLOR="#EAF4FF"><A CLASS="lista" HREF="modificarNivelClasificacion.jsp?id=<%=objClasificacion6.getId()%>">M</A></TD>
                                                                                            </TR>
                                                                                            <%}%>
                                                                                        </TABLE>
                                                                                    </TD>
                                                                                    <%}%>
                                                                                </TR>
                                                                                <%}%>
                                                                            </TABLE>
                                                                        </TD>
                                                                        <%}%>
                                                                    </TR>
                                                                    <%}%>
                                                                </TABLE>
                                                            </TD>
                                                            <%}%>
                                                        </TR>
                                                        <%}%>
                                                    </TABLE>
                                                </TD>
                                                <%}%>
                                            </TR>
                                            <%}%>
                                        </TABLE>
                                    </TD>
                                    <%}%>
                                </TR>
                                <%}%>
                                <TR><TD>&nbsp;</TD></TR>
                            </TABLE>
                            <%} else {%>
                            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                                <TR>
                                    <TD CLASS="instruccion" BGCOLOR="#DDDDDD">No hay Niveles por Region!</TD>
                                </TR>
                                <TR><TD>&nbsp;</TD></TR>
                            </TABLE>
                            <%}%>
                        </TD></TR>
                    <TR>
                        <TD colspan="2" ALIGN="CENTER">
                            <A HREF="listaParticipantesDatosPersonales.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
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
<%@ include file="../operacion/base.jsp" %>
