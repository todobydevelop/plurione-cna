<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,sis.dat.*" session="true" %>
<%@page import="java.util.Map.Entry"%>
<%
ObjGrupo objGrupo = (ObjGrupo) session.getAttribute("ObjGrupo");
ArrayList idparticipantes=new ArrayList();
Hashtable resultado = new Hashtable();
System.out.println("OBJGRUPO: "+objGrupo);
if(objGrupo != null){
    System.out.println("entra a if objGrupo");
Map params = request.getParameterMap();
   resultado =new sis.neg.NegClasificacion().getIdParticipantesConFiltroNuevo(objGrupo.getIdGrupo(),params);
   idparticipantes = (ArrayList)resultado.get("idsParticipantesFitrados");
}

int numRegistros=idparticipantes.size();
String filtro=request.getParameter("Filtrar");
String fechaSeleccionada1=(String)request.getParameter("fechaSeleccionada1");
String fechaSeleccionada2=(String)request.getParameter("fechaSeleccionada2");

out.print("<p class='lista' >Numero registros:"+numRegistros+"</p>");
System.out.println("TAMANO DELIDPARTICIPANTES: "+idparticipantes.size());
//remover datos d ela session


if(session.getAttribute("idparticipantesFiltrados")!=null){
	session.removeAttribute("idparticipantesFiltrados");
        session.removeAttribute("consultaParticipantesFiltrados");
}
session.setAttribute("idparticipantesFiltrados",idparticipantes);
session.setAttribute("consultaParticipantesFiltrados",(String)resultado.get("queryEjecutar"));



 String plan=(String)session.getAttribute("plan");
 	int paginado = Integer.parseInt((String)request.getParameter("paginadoPor")) ;
	int numeroParticipantes =idparticipantes.size();// new mx.com.plurione.ejb.AccesoEJB().inicializaEjbParticipantes().numeroParticipantesActivos(grupo.getIdGrupo(), plan);
	long residuo = numeroParticipantes%paginado;
	int numeroPaginas = (numeroParticipantes / paginado);
ObjUsuario objUsuario=(ObjUsuario) session.getAttribute("ObjUsuario");
	if(residuo > 0.0){
		numeroPaginas += 1;
	}

String patronClasificacion = (String)request.getParameter("selectClasificacion1") +"."+ (String)request.getParameter("selectClasificacion2");



String etiqueta1 = request.getParameter("etiqueta1");
String etiqueta2 = request.getParameter("etiqueta2");
System.out.println("ETIQUETA 1 Y 2: "+etiqueta1+" "+etiqueta2);
String parametroSegmentacion = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 185);

String parametro214 = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(), 214);

%>


 
  <%if(numRegistros>0){%>

  
  <li><a HREF="#" CLASS="lista" onClick="javascript:window.open('../participantesReportes/pagCartaBienvenidaUltimaAportacionFiltrados.jsp?idGrupo=<%=objGrupo.getIdGrupo()+"&plan="+plan%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=650, height=630 , left=10,top=10');return false">Ver las cartas de bienvenidas de la ultima aportacion</a></li>
  

  <p class="lista">Reporte de Solicitudes de Pr&eacute;stamos de todos los participantes filtrados</p>

    <form action="/sistemaFondos/operacionReportes/reporteDePrestamos.jsp?nombreGrupo='<%=objGrupo.getNombre()%>'&idUsuario=<%=objUsuario.getIdUsuario()%>&tipoUsuario=<%=objUsuario.getTipo()%>&plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&tamanioPagina=<%=paginado%>&descarga=xls&fechaSeleccionada=<%=fechaSeleccionada1%>&filtrar=<%=filtro%>" onSubmit="javascript:popupform(this, 'Reporte');" name="reporte" method="post">
        <%
        if(idparticipantes.size() > 0) {
            for (int i = 0; i < idparticipantes.size(); i++) {
        %>
            <input type="hidden" name=idparticipantesFiltrados value="<%=idparticipantes.get(i)%>">
<%          }
        }
%>
            <input type="submit" value="Generar" name="Generar">
    </form>
        
            <p class="lista">Reporte de autorizaci&oacute;n de clientes</p>
            <form action="/sistemaFondos/operacionReportes/autorizarPrestamos.jsp?nombreGrupo='<%=objGrupo.getNombre()%>'&idUsuario=<%=objUsuario.getIdUsuario()%>&tipoUsuario=<%=objUsuario.getTipo()%>&plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&tamanioPagina=<%=paginado%>&descarga=xls&fechaSeleccionada=<%=fechaSeleccionada1%>&filtrar=<%=filtro%>" onSubmit="javascript:popupform(this, 'Reporte');" name="reporte" method="post">
        <%
        if(idparticipantes.size() > 0) {
            for (int i = 0; i < idparticipantes.size(); i++) {
        %>
            <input type="hidden" name=idparticipantesFiltrados value="<%=idparticipantes.get(i)%>">
<%          }
        }
%>
            <input type="submit" value="Generar" name="Generar">
    </form>

             <p class="lista">Reporte de Solicitudes de Descuentos</p>
            <form action="/sistemaFondos/operacionReportes/descuentosSolicitados.jsp?nombreGrupo='<%=objGrupo.getNombre()%>'&idUsuario=<%=objUsuario.getIdUsuario()%>&tipoUsuario=<%=objUsuario.getTipo()%>&plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&tamanioPagina=<%=paginado%>&descarga=xls&fechaSeleccionada=<%=fechaSeleccionada1%>&filtrar=<%=filtro%>" onSubmit="javascript:popupform(this, 'Reporte');" name="reporte" method="post">
        <%
        if(idparticipantes.size() > 0) {
            for (int i = 0; i < idparticipantes.size(); i++) {
        %>
            <input type="hidden" name=idparticipantesFiltrados value="<%=idparticipantes.get(i)%>">
<%          }
        }
%> 
            <input type="submit" value="Generar" name="Generar">
    </form>
            
     
            
  <p class="lista">Estado de Cuenta Individual de todos los participantes filtrados</p>
	<p style="clear:left" class="lista">
<img alt="IE" src="../imagenes/ie_icon.gif" border="0" />
        <%
    for(int j = 1; j<= numeroPaginas; j++){%>
        <div class="btn" style='float:left;'>
        <form action="../participantesReportes/pagReporteFiniquitoTodosParticipantesSource.jsp?nombreGrupo='<%=objGrupo.getNombre()%>'&idUsuario=<%=objUsuario.getIdUsuario()%>&tipoUsuario=<%=objUsuario.getTipo()%>&plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&tamanioPagina=<%=paginado%>&descarga=web&fechaSeleccionada=<%=fechaSeleccionada1%>&filtrar=<%=filtro%>" onSubmit="javascript:popupform(this, 'Reporte');" name="reporte" method="post">
        <input type="hidden" name="pagina" value="<%=j%>">
        <%
        if(idparticipantes.size() > 0) {
            for (int i = 0; i < idparticipantes.size(); i++) {
        %>
            <input type="hidden" name=idparticipantesFiltrados value="<%=idparticipantes.get(i)%>">
<%          }
       }
        %>
        <input class="subm" type="submit" value="<%=j%>" name="">
        </form>
        </div>
        <%}%>



<br><br><br>
<img alt="Excel" src="../imagenes/xls_icon.gif" border="0" />
<br>
<%
    for(int j = 1; j<= numeroPaginas; j++){%>
    <div class="btn" style='float:left;'>
    <form action="../participantesReportes/pagReporteFiniquitoTodosParticipantesSource.jsp?nombreGrupo='<%=objGrupo.getNombre()%>'&idUsuario=<%=objUsuario.getIdUsuario()%>&tipoUsuario=<%=objUsuario.getTipo()%>&plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&tamanioPagina=<%=paginado%>&descarga=xls&fechaSeleccionada=<%=fechaSeleccionada1%>&filtrar=<%=filtro%>" name="reporte" method="post" onsubmit="parent.location=this">
        <input type="hidden" name="pagina" value="<%=j%>">
        <%
        if(idparticipantes.size() > 0) {
            for (int i = 0; i < idparticipantes.size(); i++) {
        %>
            <input type="hidden" name=idparticipantesFiltrados value="<%=idparticipantes.get(i)%>">
<%          }
        }
%>
            <input class="subm" type="button" onclick="submit()" value="<%=j%>" name="">
    </form>
    </div>
<%  }%>
<br><br><br>
<img alt="Word" src="../imagenes/doc_icon.gif" border="0" />
<br>
<%
    for(int j = 1; j<= numeroPaginas; j++){%>
    <div class="btn" style='float:left;'>
    <form action="../participantesReportes/pagReporteFiniquitoTodosParticipantesSource.jsp?nombreGrupo='<%=objGrupo.getNombre()%>'&idUsuario=<%=objUsuario.getIdUsuario()%>&tipoUsuario=<%=objUsuario.getTipo()%>&plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&tamanioPagina=<%=paginado%>&descarga=doc&fechaSeleccionada=<%=fechaSeleccionada1%>&filtrar=<%=filtro%>" name="reporte" method="post" onsubmit="parent.location=this">
        <input type="hidden" name="pagina" value="<%=j%>">
        <%
        if(idparticipantes.size() > 0) {
            for (int i = 0; i < idparticipantes.size(); i++) {
        %>
            <input type="hidden" name=idparticipantesFiltrados value="<%=idparticipantes.get(i)%>">
<%          }
       }
        %>
       <input class="subm" type="submit" value="<%=j%>" name="">
        </form>
    </div>
        <%}%>
	</p>
        <br><br><br>
	<!--reportes de resumen-->
<p class="lista">Resumen de Estado de cuenta de todos los participantes filtrados</p>
<img alt="IE" src="../imagenes/ie_icon.gif" border="0" />
<br>
       <%
           for(int j = 1; j<= numeroPaginas; j++){%>
    <div class="btn" style='float:left;'>
     <form action="../participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantesSource.jsp?nombreGrupo='<%=objGrupo.getNombre()%>'&idUsuario=<%=objUsuario.getIdUsuario()%>&tipoUsuario=<%=objUsuario.getTipo()%>&plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&tamanioPagina=<%=paginado%>&descarga=web&fechaSeleccionada=<%=fechaSeleccionada1%>&filtrar=<%=filtro%>" onSubmit="javascript:popupform(this, 'Reporte');" name="reporte" method="post">
        <input type="hidden" name="pagina" value="<%=j%>">
        <%
        if(idparticipantes.size() > 0) {
            for (int i = 0; i < idparticipantes.size(); i++) {
        %>
            <input type="hidden" name=idparticipantesFiltrados value="<%=idparticipantes.get(i)%>">
<%          }
       }
        %>


       <input class="subm" type="submit" value="<%=j%>" name="">
        </form>
    </div>
       <%}%>
<br><br><br>
<img alt="Excel" src="../imagenes/xls_icon.gif" border="0" />
<br>
        <%
    for(int j = 1; j<= numeroPaginas; j++){%>
    <div class="btn" style='float:left;'>
    <form action="../participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantesSource.jsp?nombreGrupo='<%=objGrupo.getNombre()%>'&idUsuario=<%=objUsuario.getIdUsuario()%>&tipoUsuario=<%=objUsuario.getTipo()%>&plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&tamanioPagina=<%=paginado%>&descarga=xls&fechaSeleccionada=<%=fechaSeleccionada1%>&filtrar=<%=filtro%>" name="reporte" method="post">
        <input type="hidden" name="pagina" value="<%=j%>">
        <%
        if(idparticipantes.size() > 0) {
            for (int i = 0; i < idparticipantes.size(); i++) {
        %>
            <input type="hidden" name=idparticipantesFiltrados value="<%=idparticipantes.get(i)%>">
<%          }
       }
        %>
       <input class="subm" type="submit" value="<%=j%>" name="">
        </form>
    </div>
        <%}%>
<br><br><br>
<img alt="Word" src="../imagenes/doc_icon.gif" border="0" />
<br>
        <%
    for(int j = 1; j<= numeroPaginas; j++){%>
    <div class="btn" style='float:left;'>
    <form action="../participantesReportes/pagResumenEstadoDeCuentaFATodosParticipantesSource.jsp?nombreGrupo='<%=objGrupo.getNombre()%>'&idUsuario=<%=objUsuario.getIdUsuario()%>&tipoUsuario=<%=objUsuario.getTipo()%>&plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&tamanioPagina=<%=paginado%>&descarga=doc&fechaSeleccionada=<%=fechaSeleccionada1%>&filtrar=<%=filtro%>" name="reporte" method="post">
        <input type="hidden" name="pagina" value="<%=j%>">
        <%
        if(idparticipantes.size() > 0) {
            for (int i = 0; i < idparticipantes.size(); i++) {
        %>
            <input type="hidden" name=idparticipantesFiltrados value="<%=idparticipantes.get(i)%>">
<%          }
       }
        %>
       <input class="subm" type="submit" value="<%=j%>" name="">
        </form>
    </div>
        <%}%>
		</p>
    <br><br><br>    
<!--Detalle de Movimientos-->
<%if(parametroSegmentacion.equals("Si")){%>
<p class="lista">Detalle de Movimientos</p>
<img alt="IE" src="../imagenes/ie_icon.gif" border="0" />


    <form action="../operacionReportes/detalleDeMovimientosFA2_comp.jsp?plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&patronClasificacion=<%=patronClasificacion%>&etiqueta1=<%=etiqueta1%>&etiqueta2=<%=etiqueta2%>" onSubmit="javascript:popupform(this, 'Reporte');" name="reporte" method="post">
        <input type="hidden" name="pagina" value="1">
       <input type="submit" value="1" name="">
    </form>
<br>
<%}%>
<!--cartas de bienvenida-->
<p class="lista">Cartas de bienvenida de todos los participantes filtrados</p>
<img alt="IE" src="../imagenes/ie_icon.gif" border="0" />
<br>
<%
    for(int j = 1; j<= numeroPaginas; j++){%>
    <div class="btn" style='float:left;'>
    <form action="../participantesReportes/pagCartaBienvenidaParticipantesFiltro.jsp?plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&tamanioPagina=<%=paginado%>"" onSubmit="javascript:popupform(this, 'Reporte');" name="reporte" method="post">
    <input type="hidden" name="pagina" value="<%=j%>">
          <%
        if(idparticipantes.size() > 0) {
            for (int i = 0; i < idparticipantes.size(); i++) {
        %>
            <input type="hidden" name=idparticipantesFiltrados value="<%=idparticipantes.get(i)%>">
<%          }
       }
          %>

      <input class="subm" type="submit" value="<%=j%>" name="">
        </form>
    </div>
        <%}%>
        <br><br><br>         
<!--cartas de bienvenida-->
<p class="lista">Ver Login y Password de todos los participantes filtrados</p>
<img alt="IE" src="../imagenes/ie_icon.gif" border="0" />


    <form action="../participantesReportes/pagDatosParticipantesFiltro.jsp?plan=<%=plan%>&idGrupo=<%=objGrupo.getIdGrupo()%>&tamanioPagina=<%=paginado%>" onSubmit="javascript:popupform(this, 'Reporte');" name="reporte" method="post">
        <input type="hidden" name="pagina" value="1">
       <input type="submit" value="1" name="">
    </form>
<br><br>
<%if(parametro214.equals("Si")){%>
<!--Reporte de Prestamos descargable - formato-->
<p class="lista">Formato Prestamos</p>
     <a href="javascript: generaDescarga('../operacionReportes/formatoPrestamosCSV.jsp?plan=<%=plan%>&patronClasificacion=<%=patronClasificacion%>&etiqueta1=<%=etiqueta1%>&etiqueta2=<%=etiqueta2%>',2,'xls');"><img alt="CSV" src="../imagenes/csv_icon.gif"  border="0"/></a>
<br>
<%}%>
<%}%>