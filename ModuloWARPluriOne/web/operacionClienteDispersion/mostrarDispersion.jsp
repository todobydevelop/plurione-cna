<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*,sis.dat.*" session="true"%>
<%
    /*
    // Los préstamos se estaban aprobando automáticamente
    Vector solicitudes = (Vector) session.getAttribute("solicitudes");
    sis.ejb.EjbPrestamosRemote epr = new sis.ejb.AccesoEJB().inicializaEjbPrestamos();
    epr.procesaSolicitudesDePrestamo(solicitudes,sis.neg.NegConstantes.SolicitudPrestamos.APROBADA);
    */
String parametrosFlash=(String)session.getAttribute("parametrosMenu");

if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}

%>
<%@ include file="../operacion/menu.jsp" %>
<%
String descripcion = request.getParameter("descripcion");
String tipo = request.getParameter("tipo");
String tipoLiq = request.getParameter("tipoLiq");
String operacion = request.getParameter("operacion");
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

String folio = request.getParameter("folio");
String contrasenia = request.getParameter("contrasenia");
String monto = request.getParameter("monto");
String planActual = request.getParameter("plan");

boolean envio = true;
if(envio){%>
<script language="javascript">
function generaDoc(url){
	window.open(url,'_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=100,top=100');
}
</script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>APLICAR PROCESO DE DISPERSION</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED"><%=descripcion%></TD></TR>
                                    <tr>
		<td BGCOLOR="#FFFFFF" align="center">
                <div id="cartasAceptacion">
                    <A HREF="javascript:generaDoc('pagCartaDispersionGeneral.jsp?folio=<%=folio%>&contrasenia=<%=contrasenia%>&monto=<%=monto%>&operacion=<%=operacion%>&tipo=<%=tipo%>&tipoLiq=<%=tipoLiq%>&visualizacionCarta=<%=parametros.get("201")%>&plan=<%=planActual%>')"><img src="../imagenes/pdf2.gif" width="18" height="18"  border="0" alt=""/>Carta de Dispersi&oacute;n</A>

                            <%if(((String)parametros.get("146")).equals("No")){%>
                                <!--<A  HREF="../clientesReportes/layoutDispersion.jsp?comision=no"><img src="../imagenes/xls_icon.gif"  border="0" alt=""/>Genera Layout</A>-->
                            <%}else{%>
                                <!--<A  HREF="../clientesReportes/layoutDispersion.jsp?comision=si"><img src="../imagenes/xls_icon.gif"  border="0" alt=""/>Genera Layout</A>-->
                            <%}%>

                </div>
        </td>
    </tr>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}else{%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>APLICAR PROCESO DE DISPERSION</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Ocurrio un error, intentar mas tarde.</TD></TR>
   				<TR><TD align="center"><a href="validacionCifras.jsp?plan=<%=plan%>&tipo=<%=tipo%>&operacion=<%=operacion%>"><img alt="" src="../imagenes/botonRegresar.gif" border="0"/></a></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>