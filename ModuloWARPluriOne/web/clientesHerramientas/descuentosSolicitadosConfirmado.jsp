<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="sis.ejb.EjbParticipantesRemote"%>
<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
String parametrosFlash=(String)session.getAttribute("parametrosMenu");
String numPlan = request.getParameter("plan");
if(numPlan.equals("1")){
request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf?"+parametrosFlash);
}else if(numPlan.equals("3") | numPlan.equals("4")){
request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf?"+parametrosFlash);
}
%>
<%@ include file="../clientes/menu.jsp" %>
<%
NumberFormat nf = NumberFormat.getNumberInstance(Locale.ENGLISH);
DecimalFormat df = (DecimalFormat) nf;
df.applyPattern("$###,###,###,##0.00");

EjbParticipantesRemote epr = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
boolean resultado = false;

String lista[] = request.getParameterValues("lista");
int aprobadas = 0;
int pendientes = 0;
int rechazadas = 0;
for(int i = 0;i<lista.length;i++){
    int j = Integer.parseInt(lista[i]);
    String estatus = request.getParameter("estatus"+j);
    String tipoSolicitud = request.getParameter("tipoDescuento"+j);
    int idTipoDescuento = 0;
    if(tipoSolicitud.equals("52")) {
        idTipoDescuento = 48;
    } else if(tipoSolicitud.equals("53")) {
        idTipoDescuento = 49;
    } else if(tipoSolicitud.equals("54")) {
        idTipoDescuento = 50;
    } else if(tipoSolicitud.equals("55")) {
        idTipoDescuento = 51;
    }
    String valor = request.getParameter("solicitud"+j);
    
    if(estatus.equals("1")) { //Aplicar: se cambia el valor y la solicitud se establece a cero
        resultado = epr.actualizaInformacionParticipante(Integer.parseInt(request.getParameter("idParticipante"+j)), idTipoDescuento, valor);
        resultado = epr.actualizaInformacionParticipante(Integer.parseInt(request.getParameter("idParticipante"+j)), Integer.parseInt(tipoSolicitud), "0");
        aprobadas++;
    } else if(estatus.equals("2")) { //Pendientes: no sucede nada
        pendientes++;
        resultado = true;
    } else if(estatus.equals("3")) { //Rechazar: la solicitud se establece en cero
        resultado = epr.actualizaInformacionParticipante(Integer.parseInt(request.getParameter("idParticipante"+j)), Integer.parseInt(tipoSolicitud), "0");
        rechazadas++;
    }
}

%>
<BR/><BR/>
<TABLE width="80%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DESCUENTOS SOLICITADOS</B></TD></TR>
    <TR>
    <TD colspanspan="2" BGCOLOR="#FFFFFF">
    <BR/>
    <CENTER>
    <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
        <%if(resultado) {%>
            <TR><TD BGCOLOR="#FFFFFF" >&nbsp;</TD></TR>
            <TR><TD BGCOLOR="#FFFFFF" ><SPAN CLASS="listaMensaje"><B><%=aprobadas%> Solicitudes fueron aprobadas, <%=pendientes%> Solicitudes siguen pendientes y <%=rechazadas%> Solicitudes fueron rechazadas.</B></SPAN></TD></TR>
            <TR><TD BGCOLOR="#FFFFFF" >&nbsp;</TD></TR>
        <%} else {%>
            <TR><TD BGCOLOR="#FFFFFF" >&nbsp;</TD></TR>
            <TR><TD BGCOLOR="#FFFFFF" ><SPAN CLASS="listaMensaje"><B>Ocurrió un error en las solicitudes.</B></SPAN></TD></TR>
            <TR><TD BGCOLOR="#FFFFFF" >&nbsp;</TD></TR>
        <%}%>
        <TR>
            <TD BGCOLOR="#FFFFFF" align="center">
            <a href="descuentosSolicitados.jsp?plan=<%=numPlan%>"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a>
            </TD>
        </TR>
    </TABLE>
        </CENTER>
    </TD>
    </TR>
</TABLE>
<%@ include file="../clientes/base.jsp" %>