<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.dat.*" session="true" %>
<%@page import="java.util.Map.Entry"%>
<%
ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
String plan = "";
if(null != session.getAttribute("plan")){
    plan = (String)session.getAttribute("plan");
}else{
    plan = (String)request.getParameter("plan");
}
ObjUsuario objUsuario=(ObjUsuario) session.getAttribute("ObjUsuario");

String patronClasificacion = (String)request.getParameter("selectClasificacion1") +"."+ (String)request.getParameter("selectClasificacion2");

String etiqueta1 = request.getParameter("etiqueta1");
String etiqueta2 = request.getParameter("etiqueta2");
String parametroSegmentacion = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 185);

if(session.getAttribute("idparticipantesFiltrados")!=null){
	session.removeAttribute("idparticipantesFiltrados");
        session.removeAttribute("consultaParticipantesFiltrados");
}

String parametro214 = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 214);
%>


<!--Detalle de Movimientos-->
<%if(parametroSegmentacion.equals("Si")){%>
<p class="lista">Detalle de Movimientos</p>
<img alt="IE" src="../imagenes/ie_icon.gif" border="0" />


    <form action="../clientesReportes/detalleDeMovimientosFA2_comp.jsp?plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&patronClasificacion=<%=patronClasificacion%>&etiqueta1=<%=etiqueta1%>&etiqueta2=<%=etiqueta2%>" onSubmit="javascript:popupform(this, 'Reporte');" name="reporte" method="post">
        <input type="hidden" name="pagina" value="1">
       <input type="submit" value="1" name="">
    </form>
<br>
<%}%>
  
<%if(parametro214.equals("Si")){%>
<!--Reporte de Prestamos descargable - formato-->
<p class="lista">Formato Prestamos</p>
     <a href="javascript: generaDescarga('../operacionReportes/formatoPrestamosCSV.jsp?plan=<%=plan%>&patronClasificacion=<%=patronClasificacion%>&etiqueta1=<%=etiqueta1%>&etiqueta2=<%=etiqueta2%>',2,'xls');"><img alt="CSV" src="../imagenes/csv_icon.gif"  border="0"/></a>
<br>
<%}%>