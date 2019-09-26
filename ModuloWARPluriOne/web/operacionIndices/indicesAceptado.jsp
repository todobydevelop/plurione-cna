<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionIndices/menuIndicesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionIndices/menuIndicesFA.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String [] indices = sis.neg.NegConstantes.INDICES;
        
	double[] valores= new double[indices.length];
	long fecha= HerramientasFecha.convierteCadenaCortaALongReal(request.getParameter("fechaActualizacion"));
	String descripcion="fecha:"+request.getParameter("fechaActualizacion")+":";
	for(int i=0;i<indices.length;i++){
		valores[i]=Double.parseDouble(request.getParameter("indice"+i));
		descripcion+="\nI"+i+"("+indices[i]+"):"+valores[i];
	}
	boolean procesado = new sis.ejb.AccesoEJB().inicializaEjbIndices().actualizarIndices(fecha,valores);
%>
<%if(procesado){
	sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 74, 1, objGrupo.getIdGrupo(),new Date().getTime(),-999,descripcion,-999,-999,plan);
	%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>INDICES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Valores Modificados Correctamente</TD></TR>
				<TR><TD align="center"><a href="../operacionIndices/menuIndices.jsp">Regresar</a></TD></TR>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}else{%>
<jsp:forward page="../operacionIndices/indices.jsp">
	<jsp:param name="mensajeIndices" value=" (Error al actualizar los indices. Vuelva a intentarlo)"/>
</jsp:forward>
<%}%>
<%@ include file="../operacion/base.jsp" %>
