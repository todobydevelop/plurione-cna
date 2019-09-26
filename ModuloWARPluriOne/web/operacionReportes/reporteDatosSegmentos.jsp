<%@ page contentType="text/html" language="java" import="sis.obj.*,sis.ejb.*,sis.dat.*,sis.mbd.*,java.util.*,java.text.*,sis.neg.*" session="true"%>
<%
ObjUsuario objUsuario = (ObjUsuario)session.getAttribute("ObjUsuario");

if(objUsuario != null){
    EjbGruposRemote ejbGruposRemote = new sis.ejb.AccesoEJB().inicializaEjbGrupos();

    ObjGrupo objGrupo = (ObjGrupo)session.getAttribute("ObjGrupo");
    if(request.getParameter("idGrupo")!=null){
        objGrupo = ejbGruposRemote.buscaGrupo(Integer.parseInt(request.getParameter("idGrupo")) );
    }

    Vector clientesA = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo(3,objGrupo.getIdGrupo());

    String plan ="";
    if((String)session.getAttribute("plan") != null){
        plan=(String)session.getAttribute("plan");
    }else{
        plan=(String)request.getParameter("plan");
    }

    ResourceBundle texto 	= ResourceBundle.getBundle("sis.pro.rutas");
    String dirWeb 			= texto.getString("dirWeb");
    String dirInterno 			= texto.getString("dirInterno");

    StringBuffer url = request.getRequestURL();
    url.delete(url.lastIndexOf("/"),url.length());
    url.delete(url.lastIndexOf("/"),url.length());
    String imagenesurl = url + "/imagenes/";
    imagenesurl = imagenesurl.replaceAll("fondosDeAhorroMonex","sistemaFondos");

    Hashtable nombresImagenes = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerNombresImagenes();

    Hashtable htTipoClasificacion = ejbGruposRemote.traerTiposClasificacion();
    ObjTipoClasificacion objTipoClasificacion1 = (ObjTipoClasificacion)htTipoClasificacion.get("1");
    ObjTipoClasificacion objTipoClasificacion2 = (ObjTipoClasificacion)htTipoClasificacion.get("2");
    ObjTipoClasificacion objTipoClasificacion3 = (ObjTipoClasificacion)htTipoClasificacion.get("3");
    ObjTipoClasificacion objTipoClasificacion4 = (ObjTipoClasificacion)htTipoClasificacion.get("4");
    ObjTipoClasificacion objTipoClasificacion5 = (ObjTipoClasificacion)htTipoClasificacion.get("5");
    ObjTipoClasificacion objTipoClasificacion6 = (ObjTipoClasificacion)htTipoClasificacion.get("6");
    Vector nivelUno = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion1.getId(), 0);

%>
<link rel="stylesheet" href="../general.css">
<script src="../popcalendar.js" ></script>
<title>Reporte de Login y Password de Segmentados</title>
<table width="100%" height="1">
<tr>
    <td>
        <IMG src="../imagenes/logos/plecaSuperior.gif" width="770" height="38" >
    </td>
</tr>
<TR>
    <TD width="18%"><IMG src="<%=imagenesurl+"logoPluri.gif"%>"  alt=""></TD>
</TR>
</table>
<CENTER>
    <TABLE width="80%" BGCOLOR="#0089CF">
        <tr>
            <TD BGCOLOR="#FFFFFF" CLASS="lista" align="center"><IMG SRC="<%=dirInterno + nombresImagenes.get(""+objGrupo.getIdGrupo())%>" WIDTH="80" HEIGHT="40" BORDER=0 ALT=""></TD>
            <TD BGCOLOR="#1369A2" CLASS="Subseccion" align="center">EMPRESA</TD>
            <TD BGCOLOR="#C9E0ED" CLASS="lista" align="center"><%=objGrupo.getNombre()%></TD>
        </tr>
    </TABLE>
</CENTER>
<CENTER>
<TABLE width="80%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DATOS DE SEGMENTOS - <%=objGrupo.getNombre() %></B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
        <CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR><TD>&nbsp;</TD></TR>
                <TR>
                    <TD BGCOLOR="#424242" CLASS="Subseccion" style="font: bold" align="center">Segmento</TD>
                    <TD BGCOLOR="#424242" CLASS="Subseccion" style="font: bold" align="center">Código</TD>
                    <TD BGCOLOR="#424242" CLASS="Subseccion" style="font: bold" align="center">Descripción</TD>
                    <TD BGCOLOR="#424242" CLASS="Subseccion" style="font: bold" align="center">Login</TD>
                    <TD BGCOLOR="#424242" CLASS="Subseccion" style="font: bold" align="center">Password</TD>
                </TR>
            <%for(int i1=0;i1<nivelUno.size();i1++){
                ObjClasificacion oc1 = new ObjClasificacion();
                oc1 = (ObjClasificacion) (nivelUno.elementAt(i1));%>
                <TR>
                    <TD BGCOLOR="#0B3861" CLASS="Subseccion" style="font: bold" align="center">Región</TD>
                    <TD BGCOLOR="#0B3861" CLASS="Subseccion" style="font: bold" align="center"><%=oc1.getCodigo()%></TD>
                    <TD BGCOLOR="#0B3861" CLASS="Subseccion" style="font: bold" align="center"><%=oc1.getDescripcion()%></TD>
                    <TD BGCOLOR="#0B3861" CLASS="Subseccion" style="font: bold" align="center"><%=oc1.getLogin()%></TD>
                    <TD BGCOLOR="#0B3861" CLASS="Subseccion" style="font: bold" align="center"><%=oc1.getPassword()%></TD>
                </TR>
                <%Vector nivelDos = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion2.getId(), oc1.getId());
                if (nivelDos.size()>0){
                    for(int i2=0;i2<nivelDos.size();i2++){
                        ObjClasificacion oc2 = new ObjClasificacion();
                        oc2 = (ObjClasificacion) (nivelDos.elementAt(i2));%>
                        <TR>
                            <TD BGCOLOR="#084B8A" CLASS="lista" style="color: white" align="center">Sucursal</TD>
                            <TD BGCOLOR="#084B8A" CLASS="lista" style="color: white" align="center"><%=oc2.getCodigo()%></TD>
                            <TD BGCOLOR="#084B8A" CLASS="lista" style="color: white" align="center"><%=oc2.getDescripcion()%></TD>
                            <TD BGCOLOR="#084B8A" CLASS="lista" style="color: white" align="center"><%=oc2.getLogin()%></TD>
                            <TD BGCOLOR="#084B8A" CLASS="lista" style="color: white" align="center"><%=oc2.getPassword()%></TD>
                        </TR>
                        <%Vector nivelTres = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion3.getId(), oc2.getId());
                        if (nivelTres.size()>0){
                            for(int i3=0;i3<nivelTres.size();i3++){
                                ObjClasificacion oc3 = new ObjClasificacion();
                                oc3 = (ObjClasificacion) (nivelTres.elementAt(i3));%>
                                <TR>
                                    <TD BGCOLOR="#819FF7" CLASS="lista" style="color: white" align="center">Segmento <%=oc3.getIdTipoClasificacion()%></TD>
                                    <TD BGCOLOR="#819FF7" CLASS="lista" style="color: white" align="center"><%=oc3.getCodigo()%></TD>
                                    <TD BGCOLOR="#819FF7" CLASS="lista" style="color: white" align="center"><%=oc3.getDescripcion()%></TD>
                                    <TD BGCOLOR="#819FF7" CLASS="lista" style="color: white" align="center"><%=oc3.getLogin()%></TD>
                                    <TD BGCOLOR="#819FF7" CLASS="lista" style="color: white" align="center"><%=oc3.getPassword()%></TD>
                                </TR>
                                <%Vector nivelCuatro = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion4.getId(), oc3.getId());
                                if (nivelCuatro.size()>0){
                                    for(int i4=0;i4<nivelCuatro.size();i4++){
                                        ObjClasificacion oc4 = new ObjClasificacion();
                                        oc4 = (ObjClasificacion) (nivelCuatro.elementAt(i4));%>
                                        <TR>
                                            <TD BGCOLOR="#A9BCF5" CLASS="lista" style="color: white" align="center">Segmento <%=oc4.getIdTipoClasificacion()%></TD>
                                            <TD BGCOLOR="#A9BCF5" CLASS="lista" style="color: white" align="center"><%=oc4.getCodigo()%></TD>
                                            <TD BGCOLOR="#A9BCF5" CLASS="lista" style="color: white" align="center"><%=oc4.getDescripcion()%></TD>
                                            <TD BGCOLOR="#A9BCF5" CLASS="lista" style="color: white" align="center"><%=oc4.getLogin()%></TD>
                                            <TD BGCOLOR="#A9BCF5" CLASS="lista" style="color: white" align="center"><%=oc4.getPassword()%></TD>
                                        </TR>
                                        <%Vector nivelCinco = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion5.getId(), oc4.getId());
                                        if (nivelCinco.size()>0){
                                            for(int i5=0;i5<nivelCinco.size();i5++){
                                                ObjClasificacion oc5 = new ObjClasificacion();
                                                oc5 = (ObjClasificacion) (nivelCinco.elementAt(i5));%>
                                                <TR>
                                                    <TD BGCOLOR="#E6E6E6" CLASS="lista" style="color: white" align="center">Segmento <%=oc5.getIdTipoClasificacion()%></TD>
                                                    <TD BGCOLOR="#E6E6E6" CLASS="lista" style="color: white" align="center"><%=oc5.getCodigo()%></TD>
                                                    <TD BGCOLOR="#E6E6E6" CLASS="lista" style="color: white" align="center"><%=oc5.getDescripcion()%></TD>
                                                    <TD BGCOLOR="#E6E6E6" CLASS="lista" style="color: white" align="center"><%=oc5.getLogin()%></TD>
                                                    <TD BGCOLOR="#E6E6E6" CLASS="lista" style="color: white" align="center"><%=oc5.getPassword()%></TD>
                                                </TR>
                                                <%Vector nivelSeis = ejbGruposRemote.traerNivelesClasificacion(objGrupo.getIdGrupo(), objTipoClasificacion6.getId(), oc5.getId());
                                                if (nivelSeis.size()>0){
                                                    for(int i6=0;i6<nivelSeis.size();i6++){
                                                        ObjClasificacion oc6 = new ObjClasificacion();
                                                        oc6 = (ObjClasificacion) (nivelSeis.elementAt(i6));%>
                                                        <TR>
                                                            <TD BGCOLOR="#BDBDBD" CLASS="lista" style="color: white" align="center">Segmento <%=oc6.getIdTipoClasificacion()%></TD>
                                                            <TD BGCOLOR="#BDBDBD" CLASS="lista" style="color: white" align="center"><%=oc6.getCodigo()%></TD>
                                                            <TD BGCOLOR="#BDBDBD" CLASS="lista" style="color: white" align="center"><%=oc6.getDescripcion()%></TD>
                                                            <TD BGCOLOR="#BDBDBD" CLASS="lista" style="color: white" align="center"><%=oc6.getLogin()%></TD>
                                                            <TD BGCOLOR="#BDBDBD" CLASS="lista" style="color: white" align="center"><%=oc6.getPassword()%></TD>
                                                        </TR>
<%
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
%>
                <TR><TD>&nbsp;</TD></TR>
            <%}%>
            </TABLE>
        </CENTER>
        <BR>
        </TD>
    </TR>
</TABLE>
</CENTER>
<%}%>