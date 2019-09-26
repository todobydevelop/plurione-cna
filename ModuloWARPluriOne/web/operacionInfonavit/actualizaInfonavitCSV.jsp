<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@include file="../operacion/menu.jsp"%>
<%
    Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
    String tipoArchivo = (String)parametros.get("59");
%>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<form method="POST" action="actualizaArchivoInfonavitCSV.jsp" enctype="multipart/form-data">
<CENTER>
    <TABLE width="60%" BGCOLOR="#0089CF">
        <TR>
            <TD CLASS="Subseccion">
                <B>Actualiza Participantes Infonavit por CSV</B>
            </TD>
	</TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<TD CLASS="campo" BGCOLOR="#C9E0ED">Fecha:</TD>
					<TD BGCOLOR="#C9E0ED">
						<INPUT type="hidden" value="<%=tipoArchivo%>" name="tipoArchivo">
						<INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(System.currentTimeMillis()))%>" name="fechaActualizacion">
						<SCRIPT type=""> <!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, fechaActualizacion,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
					</TD>
				</TR>
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo de Actualizac&oacute;n:</TD>
					<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
				</TR>
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">&nbsp;</TD>
					<TD align="right" BGCOLOR="#C9E0ED"><input type="image" VALUE="Revisar Archivo" src="../imagenes/botonRevisar.gif"></TD>
				</TR>
                                <TR><TD>&nbsp;</TD></TR>
                                <TR><TD BGCOLOR="#FFFFFF" align="center" colspan="3"><a href="../operacionInfonavit/menuInfonavit.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></a></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
    </TABLE>
</CENTER>
</form>
<%@include file="../operacion/base.jsp"%>
