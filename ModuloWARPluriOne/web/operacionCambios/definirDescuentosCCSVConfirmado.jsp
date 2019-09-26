<%-- 
    Archivo   : definirDescuentosCSVConfirmado
    Creado el : 7/08/2014, 12:12:46 PM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@ page contentType="text/html" language="java" import="sis.dat.*,java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
boolean resultado=false;
ArrayList participantes =(ArrayList)session.getAttribute("listaParticipantes");
if(participantes!=null){
    
    String tipoArchivoAportacion = (String)parametrosA.get("59");
    
    if(tipoArchivoAportacion.equals("3")){
        int[] tipos = {48, 49, 50, 51}; // Tipos de descuentos de aportaciones (tabla en bd)
        resultado = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().ingresaActualizaInfoParticipantes(participantes,objGrupo.getIdGrupo(), ((String)session.getAttribute("plan")), tipos);
    }else{
        int[] tipos = {49}; // Tipos de descuentos de aportaciones (tabla en bd)
        resultado = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().ingresaActualizaInfoParticipantes(participantes,objGrupo.getIdGrupo(), ((String)session.getAttribute("plan")), tipos);

    }
    
    session.removeAttribute("listaParticipantes");
}
%>
<BR><BR>
<CENTER>

<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>DESCUENTOS POR TIPO DE APORTACIÓN</B></TD>
	</TR>
	<TR>
		<TD BGCOLOR="#FFFFFF" align="center">
			<TABLE BORDER="0" WIDTH="80%">
				<%if(resultado){%>
                                <br>
				<tr>
					<td class="lista" align="center">La informaci&oacute;n se actualiz&oacute; correctamente.</td>
				</tr>
				<%} else {%>
				<tr>
					<td class="lista" align="center"><font color="#FF0000">Error al procesar, favor de intentar de nuevo.</font></td>
				</tr>
				<%}%>
			</table>
			<BR>
		</TD>
	</TR>
</TABLE>

</CENTER>
<%@ include file="../operacion/base.jsp" %>