<%@page contentType="text/html;charset=ISO-8859-1" pageEncoding="ISO-8859-1" import="sis.obj.*,sis.neg.*,java.util.*,javax.naming.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String mensajeArchivo = request.getParameter("mensajeArchivo");
long fechaUltimoCalculoLong = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().obtieneMaximaFechaMovimientos(objGrupo.getIdGrupo(),plan);
if(fechaUltimoCalculoLong == 0) fechaUltimoCalculoLong = new Date().getTime();

String com = request.getParameter("com")==null?"":request.getParameter("com");
String comision = "";
if(parametrosA!=null) { //Este Hashtable viene del menu.jsp, son los parámetros del grupo
    if(com.equals("") || com.equals("1")) {
        comision = ((String)parametrosA.get("206"));
    } else if(com.equals("2")) {
        comision = ((String)parametrosA.get("207"));
    } else if(com.equals("3")) {
        comision = ((String)parametrosA.get("208"));
    } else if(com.equals("4")) {
        comision = ((String)parametrosA.get("209"));
    } else if(com.equals("5")) {
        comision = ((String)parametrosA.get("210"));
    }
}
%>
<script src="../popcalendar.js" type="" ></script>
<BR><BR>
<CENTER>
<form method="POST" action="cobroComisionesCSV.jsp" enctype="multipart/form-data" name="interesesCSV">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INGRESAR ARCHIVO <%=comision.toUpperCase()%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR>
					<%if(mensajeArchivo!=null){%>
					<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensajeArchivo%></TD>
					</TR>
					<%}%>
					<TD CLASS="campo" BGCOLOR="#C9E0ED">Fecha:</TD>
					<TD BGCOLOR="#C9E0ED">
						<INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date(fechaUltimoCalculoLong))%>" name="fechaIntereses">
						<SCRIPT type=""> <!--
						if (!document.layers) {
							document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, interesesCSV.fechaIntereses,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
						}//-->
						</SCRIPT>
					</TD>
				</TR>
				<TR>
					<TD CLASS="campo"BGCOLOR="#C9E0ED">Archivo de Comisiones:</TD>
					<TD BGCOLOR="#C9E0ED"><INPUT type="file" size="50" value="" name="archivo"></TD>
				</TR>
				<TR>
					<TD>&nbsp;</TD>
					<TD>
                                                <input type="hidden" name="com" value="<%=com%>">
						<input type="image" src="../imagenes/botonRevisar.gif" VALUE="Revisar Archivo" name="">
						<A HREF="listaComisiones.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
					</TD>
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
