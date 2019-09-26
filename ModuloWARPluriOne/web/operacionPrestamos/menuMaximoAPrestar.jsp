<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp"%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MAXIMO A PRESTAR POR PARTICIPANTE</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<%if(objGrupo != null){
					Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());
					if(((String)parametros.get("10")).equals("Si")){
					%>
                    <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/maximoAPrestarCSV.jsp">Insertar o Actualizar información por participante (CSV)</A></TD></TR>
                    <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/maximoAPrestarHerramienta.jsp">Insertar o Actualizar información por participante (Herramienta)</A></TD></TR>
                    <TR><TD BGCOLOR="#C9E0ED"><A CLASS="lista" HREF="../operacionPrestamos/eliminarInformacionMaximoAPrestar.jsp">Eliminar Información</A></TD></TR>
                    <TR><TD ALIGN="center"><A HREF="menuPrestamos.jsp"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A></TD></TR>
				<%}else{%>
					<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Los pr&eacute;stamos no se han habilitado</TD></TR>
				<%}}else{%>
					<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">No ha escogido un cliente</TD></TR>
				<%}%>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>