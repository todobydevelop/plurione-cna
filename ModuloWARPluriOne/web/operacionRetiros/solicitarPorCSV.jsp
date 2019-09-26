<%@ page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" language="java" import="java.io.*, sis.obj.*,sis.neg.*,com.oreilly.servlet.MultipartRequest, java.util.*,java.text.*"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
    long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
%>
<script src="../popcalendar.js" ></script>
<BR><BR>
<CENTER>
<form method="POST" action="subirArchivoRetiros.jsp" enctype="multipart/form-data" name="retiro">
<TABLE width="60%" BGCOLOR="#0089CF">
    <TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>SOLICITAR RETIRO</B></TD></TR>
    <TR>
        <TD BGCOLOR="#FFFFFF">
	<BR>
	<CENTER>
            <TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <TR>
                    <TD align="right" colspan="1" class="texto">Fecha</TD>
                    <TD align="left" colspan="1"><input type="text" name="fecha" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" size="8" readonly="readonly" >
                        <SCRIPT> <!--
                            if (!document.layers) {
                                document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, retiro.fecha,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                            }//-->
			</SCRIPT>
                    </TD>
		</TR>
		<TR>
                    <TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo de Retiros:</TD>
                    <TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
		</TR>
		<TR>
                    <TD CLASS="campo"BGCOLOR="#C9E0ED">&nbsp;</TD>
                    <TD BGCOLOR="#C9E0ED"><input type="image" src="../imagenes/botonRevisar.gif" VALUE="Revisar Archivo" name="revisar" >
                        <a href="../operacionRetiros/menuRetiros.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></TD>
                </TR>
            </TABLE>
	</CENTER>
	<BR>
        </TD>
    </TR>
</TABLE>
</CENTER>
</form>
<%@ include file="../operacion/base.jsp" %>
