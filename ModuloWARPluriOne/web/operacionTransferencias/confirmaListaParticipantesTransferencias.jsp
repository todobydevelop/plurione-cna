<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
long hi=new Date().getTime();
int idCuenta = Integer.parseInt(request.getParameter("idCuenta"));
int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
String nombreParticipante = request.getParameter("nombreParticipante");
String fecha = request.getParameter("fecha");
String tipoTransferencia = request.getParameter("tipoTransferencia");
String tipoMovimientoOrigen = request.getParameter("tipoMovimientoOrigen");
String tipoMovimientoDestino = request.getParameter("tipoMovimientoDestino");

if(tipoTransferencia.equals("1")){
	new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereTipoMovimientoOrigenDestino(idCuenta,Integer.parseInt(tipoMovimientoOrigen),Integer.parseInt(tipoMovimientoDestino));
}else{
	new sis.ejb.AccesoEJB().inicializaEjbMovimientos().transfiereTipoMovimientoOrigenDestino(idCuenta,Integer.parseInt(tipoMovimientoOrigen),Integer.parseInt(tipoMovimientoDestino),sis.neg.HerramientasFecha.convierteCadenaALong(fecha));
}
long hf=new Date().getTime();
Hashtable parametros = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosDeGrupo(objGrupo.getIdGrupo());

    Hashtable parametrosEtiquetas = null;
    if(((String)parametros.get("59")).equals("3")|((String)parametros.get("59")).equals("6")){
        parametrosEtiquetas = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenerParametrosEtiquetas(objGrupo.getIdGrupo());
    }

Hashtable ht = new sis.ejb.AccesoEJB().inicializaEjbTipoMovimientos().obtenTiposMovimiento("1");

ObjTipoMovimiento otmOrigen=(ObjTipoMovimiento)(ht.get(tipoMovimientoOrigen));
ObjTipoMovimiento otmDestino=(ObjTipoMovimiento)(ht.get(tipoMovimientoDestino));
String 	descripcion = "idCuenta="+idCuenta+",idParticipante="+idParticipante+",nombreParticipante="+nombreParticipante+",transferencia de "+otmOrigen.getTipoMovimiento()+" a "+otmDestino.getTipoMovimiento();// Para la bitacora
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 100,1, objGrupo.getIdGrupo(),hf, 0, descripcion, hi,hi,plan);//Tipo mov. 36 Operacion. Liquidación de Participantes

String movimiento1 = "";
String movimiento2 = "";

if(((String) session.getAttribute("plan")).equals("3") & ((String)parametros.get("59")).equals("3")){
if((otmOrigen.getIdTipoMovimiento())==1001){
    movimiento1 = "Aportación " + (String)parametrosEtiquetas.get("1001");
}else if((otmOrigen.getIdTipoMovimiento())==1002){
	movimiento1 = "Aportación " + (String)parametrosEtiquetas.get("1002");
}else if((otmOrigen.getIdTipoMovimiento())==1003){
	movimiento1 = "Aportación " + (String)parametrosEtiquetas.get("1003");
}else if((otmOrigen.getIdTipoMovimiento())==1026){
	movimiento1 = "Aportación " + (String)parametrosEtiquetas.get("1026");
}else if((otmOrigen.getIdTipoMovimiento())==1004){
	movimiento1 = "Interés Aportación " + (String)parametrosEtiquetas.get("1001");
}else if((otmOrigen.getIdTipoMovimiento())==1005){
	movimiento1 = "Interés Aportación " + (String)parametrosEtiquetas.get("1002");
}else if((otmOrigen.getIdTipoMovimiento())==1006){
	movimiento1 = "Interés Aportación " + (String)parametrosEtiquetas.get("1003");
}else if((otmOrigen.getIdTipoMovimiento())==1027){
	movimiento1 = "Interés Aportación " + (String)parametrosEtiquetas.get("1026");
}

if((otmDestino.getIdTipoMovimiento())==1001){
	movimiento2 = "Aportación " + (String)parametrosEtiquetas.get("1001");
}else if((otmDestino.getIdTipoMovimiento())==1002){
	movimiento2 = "Aportación " + (String)parametrosEtiquetas.get("1002");
}else if((otmDestino.getIdTipoMovimiento())==1003){
	movimiento2 = "Aportación " + (String)parametrosEtiquetas.get("1003");
}else if((otmDestino.getIdTipoMovimiento())==1026){
	movimiento2 = "Aportación " + (String)parametrosEtiquetas.get("1026");
}else if((otmDestino.getIdTipoMovimiento())==1004){
	movimiento2 = "Interés Aportación " + (String)parametrosEtiquetas.get("1001");
}else if((otmDestino.getIdTipoMovimiento())==1005){
	movimiento2 = "Interés Aportación " + (String)parametrosEtiquetas.get("1002");
}else if((otmDestino.getIdTipoMovimiento())==1006){
	movimiento2 = "Interés Aportación " + (String)parametrosEtiquetas.get("1003");
}else if((otmDestino.getIdTipoMovimiento())==1027){
	movimiento2 = "Interés Aportación " + (String)parametrosEtiquetas.get("1026");
}

}
%>

<BR><BR>
<CENTER>
<form name="listaTransferencias" method="post" action="../operacionTransferencias/">
<TABLE width="80%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>TRANSFERENCIAS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
				<CENTER>
				<BR>
				<TABLE border="0" cellpadding="0" cellspacing="0" width="60%">
				<TR><TD class="texto" align="center">
				La transferencia <%=nombreParticipante%> de <%=movimiento1%> a <%=movimiento2%>
				ha sido procesada satisfactoriamente.</TD></TR>
				</TABLE>
				</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</form>
</CENTER>
<%@ include file="../operacion/base.jsp" %>
