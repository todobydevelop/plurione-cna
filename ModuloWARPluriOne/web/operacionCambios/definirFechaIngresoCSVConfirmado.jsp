<%-- 
    Archivo   : definirFechaIngresoCSVConfirmado
    Creado el : 25/07/2014, 11:30:42 AM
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
String tipo = request.getParameter("tipo");
String calculadora = request.getParameter("cal");
String titulo = "";
ArrayList participantes =(ArrayList)session.getAttribute("listaParticipantes");
int[] tipos = {47};
String descripcion = "";
if(calculadora != null) {
    if(calculadora.equals("9")) { //Calculadora Promeco
        int[] tiposTmp = {47, 59, 60, 61}; //Fecha de Ingreso, Aportacion Ordinaria, Pago Capital, Pago Interes
        tipos = tiposTmp;
    }else if(calculadora.equals("10")) { //Calculadora E|Y
        int[] tiposTmp = {47, 56, 57, 58}; //Fecha de Ingreso, Salario Mensual, Salario Neto Sueldo Quincenal, Porcentaje de Descuento Pensionada
        tipos = tiposTmp;
        descripcion = " Y SALARIOS";
    }
}
if(participantes!=null){
    if(tipo.equals("1")) {
        titulo = "(Agregar - Modificar)";
                
        resultado = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().ingresaActualizaFechasDeIngreso(participantes, objGrupo.getIdGrupo(), ((String)session.getAttribute("plan")), tipos);
    } else if(tipo.equals("2")) {
        titulo = "(Eliminar)";
        resultado = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().eliminaFechasDeIngreso(participantes, objGrupo.getIdGrupo(), ((String)session.getAttribute("plan")), tipos);
    }
    session.removeAttribute("listaParticipantes");
}
%>
<BR><BR>
<CENTER>

<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>FECHAS DE INGRESO <%=descripcion + " " + titulo%></B></TD>
	</TR>
	<TR>
		<TD BGCOLOR="#FFFFFF" align="center">
			<TABLE BORDER="0" WIDTH="80%">
				<%if(resultado){%>
				<tr>
					<td class="lista" align="center">La informaci&oacute;n se actualiz&oacute; correctamente.</td>
				</tr>
				<%}else{%>
				<tr>
					<td class="lista" align="center"><font color="#FF0000">Error al procesar, favor de intentar de nuevo.</font></td>
				</tr>
				<%}%>
				<TR>
					<TD align="right"><a href="../operacionCambios/listaParticipantesDatosPersonales.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt="" /></a></TD>
				</TR>
			</table>
			<BR>
		</TD>
	</TR>
</TABLE>

</CENTER>
<%@ include file="../operacion/base.jsp" %>