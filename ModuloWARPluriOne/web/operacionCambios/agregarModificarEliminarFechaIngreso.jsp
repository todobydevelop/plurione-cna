<%-- 
    Archivo   : agregarModificarEliminarFechaIngreso
    Creado el : 25/07/2014, 10:19:26 AM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    String mensajeArchivo = request.getParameter("mensajeArchivo");
    String tipo = request.getParameter("tipo");
    String calculadora = request.getParameter("cal");
    String descripcion = "";
    String layout = "";
    if(tipo != null || calculadora != null) {
        if(tipo.equals("1")) {
            layout = "Clave Participante, Fecha de Ingreso dd/mm/yyyy, Aportación Ordinaria, Pago Capital, Pago Interés";
            if(calculadora.equals("10")) {
                layout = "Clave Participante, Fecha de Ingreso dd/mm/yyyy, Salario Mensual, Capacidad Descuento Quincenal, Porcentaje de Descuento Pensionada";
                descripcion = " Y SALARIOS";
            }
        } else if(tipo.equals("2")) {
            layout = "Clave Participante";
        } else {
            mensajeArchivo += "\nTipo de operación incorrecta. Favor de elegir una opción válida.";
        }
    } else {
        mensajeArchivo += "\nFavor de elegir una opción válida.";
    }
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>REGISTRO DE FECHAS INFORMACION <%=descripcion%></B></TD>
	</TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<%
					if(mensajeArchivo!=null){%>
					<TR>
						<TD CLASS="instruccion" colspan="2" align="center"><font color="#FF0000"><%=mensajeArchivo%></font></TD>
					</TR>
					<%}%>
				<form method="POST" action="definirFechaIngresoCSV.jsp" enctype="multipart/form-data" name="apo">
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo CSV: </TD>
					<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
				</TR>
				<TR>
					<TD align="right"  colspan="2">
                                        <input type="hidden" name="tipo" value="<%=tipo%>"/>
                                        <input type="hidden" name="cal" value="<%=calculadora%>"/>
					<input type="image" VALUE="Revisar Archivo" src="../imagenes/botonRevisar.gif"/>
					</TD>
                                </TR>
				</form>
			<tr>
			<td  colspan="4"class="lista"><font color="#0000FF">Archivo CSV con el siguiente layout: <%=layout%></font></td>
			</tr>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
<BR>
</CENTER>
<%@ include file="../operacion/base.jsp" %>