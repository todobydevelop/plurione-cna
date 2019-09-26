<%@ page contentType="text/html" language="java" import="sis.obj.*,java.sql.*,sis.ejb.*,java.util.*,java.text.*"%>
<%
    request.setAttribute("swf", "../operacionOperativos/menuOperativosFA.swf");
  
    if(null != request.getParameter("generarReporte")){
        EjbResumenDeEmpresasRemote ejbResumenEmpresas = new sis.ejb.AccesoEJB().inicializaEjbResumenDeEmpresas();
        ejbResumenEmpresas.obtieneInformacionGruposFA(1);
        ejbResumenEmpresas.obtieneInformacionGruposFA(3);
    }
    
%>
<%@ include file="../operacion/menu.jsp" %>
<BR><BR>
<CENTER>
<%    
if(null != request.getParameter("generarReporte")){    
%>    
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Reporte Estado Actual - Tipo Semáforo</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<table border="0" cellpadding="0" cellspacing="0" width="60%">
                            <input type="hidden" name="generarReporte" value="true" />
                            <tr>
                                <td>
                                    El reporte se ha enviado a generar, se puede realizar otra actividad en lo que se procesa.
                                </td>
                            </tr>
			</table>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
<%}else{%>
<form name="estadoActual" action="EstadoActual.jsp" method="POST">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Reporte Estado Actual - Tipo Semáforo</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<table border="0" cellpadding="0" cellspacing="0" width="60%">
                            <input type="hidden" name="generarReporte" value="true" />
                            <tr>
                                <td class="lista" align="left" colspan="2" ><A HREF="#" onclick="javascript:window.open('../operacionReportes/reportesSemaforo.jsp?plan=<%=plan%>&rev=true','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=600 , left=10,top=10');"><img alt="IE" src="../imagenes/ie_icon.gif" border="0" />Ver Reportes</A></td>
                            </tr>
                            <tr>
                                <td>
                                    Reporte Fondos y Cajas de Ahorro <input type="button" name="Generar" title="Se genera en segundo plano el reporte" value="Generar" onclick="submit()">
                                </td>
                            </tr>
			</table>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>    
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
