<%@ page contentType="text/html" language="java" import="sis.dat.*,java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
ArrayList participantes =(ArrayList)session.getAttribute("listaParticipantes");
if(participantes!=null){
 new sis.ejb.AccesoEJB().inicializaEjbPrestamos().actualizaInformacionDescripcionesIDAnterior(participantes);
session.removeAttribute("listaParticipantes");
}
%>
<BR><BR>
<CENTER>

<FORM method="POST" action="solicitarArchivoLoginPaswordConfirmado.jsp" name="actualizacionInformacionParticipante">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>MENSAJE</B></TD>
	</TR>
	<TR>
		<TD BGCOLOR="#FFFFFF" align="center">
			<TABLE BORDER="0" WIDTH="80%">
                                <tr>
                                    <td class="lista" align="center">&nbsp;</td>
				</tr>
				<tr>
					<td class="lista" align="center">La informaci&oacute;n se actualizo correctamente </td>
				</tr>
                                <tr>
                                    <td class="lista" align="center">&nbsp;</td>
				</tr>
				<TR>
					<TD align="center"><a href="../operacionCambios/actualizarDescripcion.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
				</TR>
			</table>
			<BR>
		</TD>
	</TR>
</TABLE>
</FORM>

</CENTER>
<%@ include file="../operacion/base.jsp" %>



