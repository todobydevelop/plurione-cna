<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.NumberFormat"%>
<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%    String mensajeArchivo = request.getParameter("mensajeArchivo");
    long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(), plan);
    if (fechaUltimoCalculoLong == 0) {
        fechaUltimoCalculoLong = new Date().getTime();
    }

    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    String tipoArchivo = (String) parametros.get("59");
    

    if (tipoArchivo.equals("5")) {

%>
<jsp:forward page="aportacionInfonavit.jsp"></jsp:forward>
<%}%>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
    <form method="POST" action="subirArchivoAportacionFA.jsp" enctype="multipart/form-data" name="apo">

        <TABLE width="60%" BGCOLOR="#0089CF">
            <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>APORTAR</B></TD></TR>
            <TR>
                <TD BGCOLOR="#FFFFFF">
                    <BR>
            <CENTER>
                <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                    <%if (mensajeArchivo != null) {%>
                    <TR>
                        <TD CLASS="instruccion" colspan="2"><%=mensajeArchivo%></TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD CLASS="campo" BGCOLOR="#C9E0ED">Fecha Aportaci&oacute;n:</TD>
                        <TD BGCOLOR="#C9E0ED">
                            <INPUT type="hidden" value="<%=tipoArchivo%>" name="tipoArchivo">
                            <INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fechaAportacion">
                            <SCRIPT type=""> <!--
                                if (!document.layers) {
                                document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, apo.fechaAportacion,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                }//-->
                            </SCRIPT>
                        </TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo de Aportaci&oacute;n:</TD>
                        <TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
                    </TR>
                    <%if (((String) parametros.get("165")).equals("Si")) {%>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED" colspan="2"><a href="movimientosInformativos.jsp">Movimientos Informativos</a></TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED">&nbsp;</TD>
                        <TD align="right" BGCOLOR="#C9E0ED"><input type="image" VALUE="Revisar Archivo" src="../imagenes/botonRevisar.gif"></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED" colspan="2">&nbsp;</TD>
                    </TR>
                    <%if(plan.equals("3")){%>
                    <TR>
                        <TD align="center" CLASS="campo"BGCOLOR="#C9E0ED" colspan="2"><a href="aportacionFAConBatch.jsp">Aportación por batch (Beta)</a></TD>
                    </TR>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED" colspan="2">&nbsp;</TD>
                    </TR>
                    <%}%>
                </TABLE>
            </CENTER>
            <BR>
            </TD>
            </TR>
                    <TR>
                        <TD CLASS="campo"BGCOLOR="#C9E0ED" colspan="2">&nbsp;</TD>
                    </TR>
        </TABLE>
    </form>
</CENTER>
<BR/><BR/><BR/><BR/><BR/><BR/>
<%@ include file="../operacion/base.jsp" %>