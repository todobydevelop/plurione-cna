<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true" %>
<%if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String cantidad = request.getParameter("cantidad")==null?"0.0":request.getParameter("cantidad");
double cantidadNum = 0.0;
Date fecha = HerramientasFecha.convierteCadenaADate(request.getParameter("fecha"));
String com = request.getParameter("com")==null?"":request.getParameter("com");
String comision = "";
int tipoMovimiento = 0;
if(parametrosA!=null) { //Este Hashtable viene del menu.jsp, son los parámetros del grupo
    if(com.equals("") || com.equals("1")) {
        comision = ((String)parametrosA.get("206"));
        tipoMovimiento = sis.neg.NegConstantes.movimientosFA.COMISION_ADMINISTRACION;
    } else if(com.equals("2")) {
        comision = ((String)parametrosA.get("207"));
        tipoMovimiento = sis.neg.NegConstantes.movimientosFA.COMISION_2;
    } else if(com.equals("3")) {
        comision = ((String)parametrosA.get("208"));
        tipoMovimiento = sis.neg.NegConstantes.movimientosFA.COMISION_3;
    } else if(com.equals("4")) {
        comision = ((String)parametrosA.get("209"));
        tipoMovimiento = sis.neg.NegConstantes.movimientosFA.COMISION_4;
    } else if(com.equals("5")) {
        comision = ((String)parametrosA.get("210"));
        tipoMovimiento = sis.neg.NegConstantes.movimientosFA.COMISION_5;
    }
}
boolean inserta = false;

Vector participantes = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdentificadoresCuentaValidos(objGrupo.getIdGrupo(),plan);
cantidadNum = (Double.parseDouble(cantidad))/participantes.size();
/*La comision por administración se obtiene dividiendo el monto tecleado entre el número de participantes activos, se */
if(!(((String) session.getAttribute("plan")).equals("2"))){
    inserta = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().insertaMovimientosACuentas(participantes,tipoMovimiento,fecha.getTime(),cantidadNum);
}else{
    inserta = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().insertaMovimientosACuentas(participantes,25,fecha.getTime(),cantidadNum);
}
new sis.neg.NegDatosDeEncabezadoMenuAdministrador().actualizaDatos(objGrupo,1, (String) session.getAttribute("plan"), objUsuario, session);
if(inserta){
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B><%=comision%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">La Comisión fue cobrada satisfactoriamente.</TD></TR>
                                <%if( !((String) session.getAttribute("plan")).equals("2") ){%>
                                    <TR><TD align="center"><a href="../operacionComisiones/listaMenuComisiones.jsp">Regresar</a></TD></TR>
                                <%}else{%>
                                    <TR><TD align="center"><a href="../operacionComisiones/listaComisiones.jsp">Regresar</a></TD></TR>
                                <%}%>
                        </TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}else{%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B><%=comision%></B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Error de actualizacion, favor de verificar.</TD></TR>
				<TR><TD align="center"><a href="../operacionCuentaEmpresa/consultaCuentaEmpresa.jsp">Regresar</a></TD></TR>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
