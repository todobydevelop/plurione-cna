<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    String mensajeArchivo = request.getParameter("mensajeArchivo");
    String tipoArchivoAportacion = (String)parametrosA.get("59");
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR>
	  <TD CLASS="Subseccion">&nbsp;&nbsp;<B>DESCUENTOS DE APORTACIONES</B></TD>
	</TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<%if(mensajeArchivo!=null){%>
                                <TR>
                                        <TD CLASS="instruccion" colspan="2" align="center"><font color="#FF0000"><%=mensajeArchivo%></font></TD>
                                </TR>
                                <%}%>
				<form method="POST" action="definirDescuentosCCSV.jsp" enctype="multipart/form-data" name="apo">
                                <TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo CSV: </TD>
					<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
				</TR>
				<TR>
					<TD align="right"  colspan="2">
					<input type="image" VALUE="Revisar Archivo" src="../imagenes/botonRevisar.gif"/>
					</TD>
                                </TR>
                                <TR>
                                    <TD bgcolor="#C9E0ED" colspan="2" class="Nota"><FONT color="#90A38A"><strong>Definición:</strong></FONT>
                                        <%if(tipoArchivoAportacion.equals("3")){%>
                                        claveParticipante,Aportación Patrimonial,Aportación Ordinaria,Aportación Universitaria,Aportación Extraordinaria
                                        <%}else{%>
                                        claveParticipante,Aportación Empleado
                                        <%}%>
                                    </TD>
                                </TR>
				</form>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
<BR>
</CENTER>
<%@ include file="../operacion/base.jsp" %>