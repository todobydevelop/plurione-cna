<%@page import="sis.ejb.EjbUsuariosRemote"%>
<%@page import="sis.ejb.EjbGruposRemote"%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
     if(objGrupo != null){
       
  
		ArrayList regionSucursalNomina = (ArrayList)session.getAttribute("listaDeClasificacion");
                
            
                String mensaje = new sis.ejb.AccesoEJB().inicializaEjbGrupos().insertaClasificacionPorArchivo(regionSucursalNomina,objGrupo.getIdGrupo(),Integer.parseInt(plan));

		session.removeAttribute("listaDeClasificacion");
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Hecho, Clasificaciones guardadas</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#DDDDDD">Se han actualizado las clasificaciones.</TD></TR> 
				<TR><TD CLASS="instruccion" BGCOLOR="#DDDDDD"><%=mensaje%></TD></TR> 
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
                                <%}%>
<%@ include file="../operacion/base.jsp"%>
