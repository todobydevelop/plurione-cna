<%@ page contentType="text/html" language="java" import="java.io.*,sis.obj.*,sis.dat.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
long fechaAportacion = (HerramientasFecha.convierteCadenaADate(request.getParameter("fechaAportacion"))).getTime();
Vector movimientosInformativos = (Vector)session.getAttribute("ArchivoMovimientos");

new sis.ejb.AccesoEJB().inicializaEjbMovimientos().insertarMovimientosInformativos(movimientosInformativos, fechaAportacion);
session.removeAttribute("ArchivoMovimientos");
%>
<BR><BR>
<CENTER>
<FORM method="POST" action="movimientosConfirmado.jsp" name="apo">
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Resultado</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
	<BR>
	<CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">La información se ingresó correctamente.</TD></TR>
            </TABLE>
	</CENTER>
	<BR>
	</TD>
    </TR>
</TABLE>
</FORM>
</CENTER>

<%@ include file="../operacion/base.jsp" %>
