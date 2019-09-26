<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    String mensajeArchivo = request.getParameter("mensajeArchivo");
    Vector tiposPrestamos = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerConstantesDePrestamos();
%>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;<B>Actualizar Descripción de Prestamos</B></TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
	<BR>
	<CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
            <%
            if(mensajeArchivo!=null){%>
            <TR>
                <TD CLASS="instruccion" colspan="2" align="center"><font color="#FF0000"><%=mensajeArchivo%></font></TD>
            </TR>
            <%}%>
            <form method="POST" action="subirArchivoDescripciones.jsp" enctype="multipart/form-data" name="apo">
            <TR>
                <TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo de Actualización</TD>
		<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
            </TR>
            <TR>
                <TD CLASS="campo"BGCOLOR="#C9E0ED" colspan="2">Layout: Id Préstamo, Id Referencia</TD>
            </TR>
            <TR>
				<TD CLASS="campo" width="800">Información para Referencias de Préstamos - Fija por Préstamo Saldos Insolutos</TD>
                                <TD width="400" align="left" class="campo">
                                    <%for(int i=0; i<tiposPrestamos.size(); i++){
                                        ObjTipoPrestamo objTipoPrestamo = (ObjTipoPrestamo)tiposPrestamos.get(i);
                                    %>
                                    <%=objTipoPrestamo.getId()%> - <%=objTipoPrestamo.getDescripcion()%><br>
                                    <%}%>
				</TD>
			</TR>
            <TR>
                <TD align="right"  colspan="2">
		<input type="image" VALUE="Revisar Archivo" src="../imagenes/botonRevisar.gif">
		</TD>
            </TR>
            </form>
            </TABLE>
	</CENTER>
	<BR>
    </TD>
</TR>
</TABLE>
</CENTER>
<%
String segmentarPrestamo = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 254);
if(segmentarPrestamo.equals("Si")){%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR>
        <TD CLASS="Subseccion">&nbsp;&nbsp;<B>Agregar ID Prestamo de la empresa</B></TD>
    </TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
	<BR>
	<CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
            <%
            if(mensajeArchivo!=null){%>
            <TR>
                <TD CLASS="instruccion" colspan="2" align="center"><font color="#FF0000"><%=mensajeArchivo%></font></TD>
            </TR>
            <%}%>
            
            
            <form method="POST" action="subirArchivoDescripcionesConIDAnterior.jsp" enctype="multipart/form-data" name="apo">
            <TR>
                <TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo de Actualización</TD>
		<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
            </TR>
            <TR>
                <TD CLASS="campo"BGCOLOR="#C9E0ED" colspan="2">Layout: Clave Participante, Id Préstamo PluriOne, Id Préstamo Empresa</TD>
            </TR>
            <TR>
                <TD align="right"  colspan="2">
		<input type="image" VALUE="Revisar Archivo" src="../imagenes/botonRevisar.gif">
		</TD>
            </TR>
            </form>
            </TABLE>
	</CENTER>
	<BR>
    </TD>
</TR>
</TABLE>
</CENTER>
            <%}%>
<%@ include file="../operacion/base.jsp" %>