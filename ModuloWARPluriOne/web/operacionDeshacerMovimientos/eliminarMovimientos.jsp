<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
long fechaABorrar = Long.parseLong(request.getParameter("fechaABorrar"));
long hi=new Date().getTime();
String eliminarMovimientos = "";

if(plan.equals("2")){
    eliminarMovimientos = new sis.ejb.AccesoEJB().inicializaEjbDeshacerMovimientos().eliminarMovimientosPensiones(fechaABorrar,objGrupo.getIdGrupo(),plan);
}else{
    eliminarMovimientos = new sis.ejb.AccesoEJB().inicializaEjbDeshacerMovimientos().eliminarMovimientos(fechaABorrar,objGrupo.getIdGrupo(),plan);

}


if(!plan.equals("2")){
    boolean eliminarMovimientosR = new sis.ejb.AccesoEJB().inicializaEjbDeshacerMovimientos().eliminarMovimientosHistoricos(fechaABorrar,objGrupo.getIdGrupo(),plan);
}
new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, plan, objUsuario, session);
%>
<BR><BR>
<CENTER>
<form name="deshacerMovimientosConfirmado" action="../operacion/menuOperacion.jsp" method="POST">
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>DESHACER MOVIMIENTOS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
			<%if(eliminarMovimientos.equals("")){
				String descripcion = "Se deshicieron movimientos en la siguiente fecha: " + HerramientasFecha.convierteLongACadenaMedia(fechaABorrar) + " correctamente.";
				long hf=new Date().getTime();
				//sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 75,1, objGrupo.getIdGrupo(),new Date().getTime(),0,descripcion,hi,hf,plan);
			%>
				<TR>
					<TD bgcolor="#FFFFFF" class="campo" align="center">Los movimientos han sido eliminados satisfactoriamente</TD>
				</TR>
			<%}else{
				String descripcion = "Se deshicieron movimientos en la siguiente fecha: " + HerramientasFecha.convierteLongACadenaMedia(fechaABorrar) + " con error.";
				long hf=new Date().getTime();
				//sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 75,1, objGrupo.getIdGrupo(),new Date().getTime(),0,descripcion,hi,hf,plan);
			%>
				<TR>
					<TD bgcolor="#FFFFFF" class="campo" align="center">Hubo un error al eliminar los movimientos: <%=eliminarMovimientos%></TD>
				</TR>
			<%}%>
				<TR>
					<TD colspan="3">&nbsp;</TD>
				</TR>
				<TR>
					<TD colspan="3" align="center"><input type="image" src="../imagenes/botonRegresar.gif" value="Deshacer Movimientos" name=""></TD>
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
