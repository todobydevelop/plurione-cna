<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
if(request.getParameter("plan") != null){
	session.setAttribute("plan",request.getParameter("plan"));
}
System.out.println("ENTRADAAA");
%>
<%@ include file="menu.jsp" %>
<%

    Vector mensajes = null;
    /*
    if(objGrupo != null){
        mensajes = new sis.ejb.AccesoEJB().inicializaEjbMensajes().obtieneMensajesCliente(objGrupo.getIdGrupo(),Integer.parseInt((String)session.getAttribute("plan")));
    }
        */
%>

<style type="text/css">

#dropcontentsubject{
width: 250px;
font-weight: bold;
}

.dropcontent{
width: 250px;
border: 1px solid black;
background-color: #DFDFFF;
padding: 3px;
text-align: left;
}

</style>
<BR><BR>
<table align="center">
<%if(mensajes != null){
    long fechaActual = new Date().getTime();
    long fechaInicial = 0;
    long fechaFinal = 0;
    int height = 0;

    for(int i=0;i<mensajes.size();i++){
    	ObjMensaje objMensaje = (ObjMensaje)mensajes.elementAt(i);
        fechaInicial = HerramientasFecha.obtenInicioDia(objMensaje.getFechaInicio());
        fechaFinal = HerramientasFecha.obtenFinDia(objMensaje.getFechaFin());
        if( fechaActual > fechaInicial & fechaActual < fechaFinal){

%>
    <tr>
        <td align="center" class="textoMensaje">
            <B><%=objMensaje.getDescripcion()%></B>
        </td>
    </tr>
    <tr>
        <td align="center" class="textoMensaje">
            <div id="dropmsg0" class="dropcontent" subject="mensajeAnalista"><%=objMensaje.getMensaje()%></div>
        </td>
    </tr>
<%}}}%>
</table>
<%@ include file="base.jsp"%>