<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
Date fecha = new Date();
%>
<script src="../popcalendar.js" ></script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MENSAJES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<form method="POST" action="agregarMensajeConfirmado.jsp?plan=<%=plan%>" name="agregarMensaje">
			<table CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="40%">
                <TR>
                    <TD CLASS="campo">Descripci&oacute;n:</TD>
                    <TD>
                        <input type="text" name="descripcion" maxlength="200" size="20">
                    </TD>
                </TR>
                <TR>
    				<TD CLASS="campo">Mensaje:</TD>
        			<TD>
            			<input type="text" name="mensaje" maxlength="200" size="20">
                	</TD>
                </TR>
                <TR>
                    <TD CLASS="campo">Fecha Inicio:</TD>
                    <TD>
                        <input size="10" name="fechaInicio" value="<%=HerramientasFecha.fechaDiaMesAnio(fecha)%>" readonly="readonly"><SCRIPT> <!--
                            if (!document.layers) {
                                document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, agregarMensaje.fechaInicio,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                            }//-->
                            </SCRIPT>
                    </TD>
                </TR>
                <TR>
    				<TD CLASS="campo">Fecha Fin:</TD>
        			<TD>
            			<input size="10" name="fechaFin" value="<%=HerramientasFecha.fechaDiaMesAnio(fecha)%>" readonly="readonly"><SCRIPT> <!--
						if (!document.layers) {
                			  document.write("	<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, agregarMensaje.fechaFin,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                    		}//-->
                        	</SCRIPT>
                    </TD>
                </TR>
                <TR>
                    <TD></TD>
                    <TD><input type="image" src="../imagenes/botonEnviar.gif" VALUE="submit" name="B1"></TD>
                </TR>
			</table>
			</form>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>