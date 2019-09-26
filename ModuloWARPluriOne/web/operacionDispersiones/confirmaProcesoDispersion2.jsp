<%@page contentType="text/html" language="java" import="sis.obj.*,java.util.*,java.text.*,sis.neg.*,sis.dat.*" session="true"%>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
String sbMontoPrestamo = "";
String tipo = request.getParameter("tipo");
String operacion = request.getParameter("operacion");
String tipoLiq = request.getParameter("tipoLiq");

String comision = request.getParameter("comision");
String tipoCarta = request.getParameter("tipoCarta");
String mensaje = "";

String montoPrestamo[] = request.getParameterValues("montoPrestamo");
if(session.getAttribute("montoPrestamo")==null) session.setAttribute("montoPrestamo", montoPrestamo);

String monto[] = request.getParameterValues("montos");
if(session.getAttribute("montos")==null) session.setAttribute("montos", monto);

String listaNombre[] = request.getParameterValues("nombre");
if(session.getAttribute("listaNombre")==null) session.setAttribute("listaNombre", listaNombre);

///////////////////////////
StringBuffer sbListaNombre = new  StringBuffer();
if(listaNombre !=null){
    for(int i=0; i<listaNombre.length; i++){
        sbListaNombre.append("&nombre="+listaNombre[i]);
    }
}
///////////////////////////
String acumuladoP = ((Double)session.getAttribute("Acumulado")).toString();
///////////////////////////
if(montoPrestamo !=null){
        sbMontoPrestamo = new sis.neg.NegDispersiones().concatenaInformacion(montoPrestamo,"&montoPrestamo=");
}
///////////////////////////

String listaPromotor[] = request.getParameterValues("promotor");
if(session.getAttribute("listaPromotor")==null) session.setAttribute("listaPromotor", listaPromotor);

ObjUsuario usuario = null;
Vector usuarios = new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerTodosLosUsuariosParaGrupo(3,objGrupo.getIdGrupo());
usuario = (ObjUsuario)usuarios.elementAt(0);


if(null != request.getParameter("confirmacion")){
if(request.getParameter("confirmacion").equals(((DatInformacionUsuario)new sis.ejb.AccesoEJB().inicializaEjbUsuarios().traerInformacionUsuario(usuario.getIdUsuario())).getClaveOperacion())){
    String enviado = "aplicarProcesoDispersion.jsp?comision="+comision+"&tipo="+tipo+"&tipoLiq="+tipoLiq+"&operacion="+operacion+"&plan="+request.getParameter("plan")+"&comision="+comision+"&tipoCarta="+tipoCarta+sbListaNombre.toString()+"&Acumulado="+acumuladoP+sbMontoPrestamo;
    response.sendRedirect(enviado);
}else{
    mensaje = "La contraseña es incorrecta";
}
}
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>CONFIRMACION - Proceso Dispersi&oacute;n</B></TD></TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
            <BR>
            <CENTER>
            <form action="confirmaProcesoDispersion2.jsp?dat1=1<%=sbMontoPrestamo%>" method="POST" name="confirmaProcesoDispersion">
            <input type="hidden" name="comision" value="<%=comision%>">
            <input type="hidden" name="tipo" value="<%=tipo%>">
            <input type="hidden" name="tipoLiq" value="<%=tipoLiq%>">
            <input type="hidden" name="operacion" value="<%=operacion%>">
            <input type="hidden" name="plan" value="<%=request.getParameter("plan")%>">
            <input type="hidden" name="tipoCarta" value="<%=tipoCarta%>">
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
                <%if(null != mensaje){%>
				<TR>
					<TD CLASS="instruccion" ALIGN="center"><%=mensaje%></TD>
				</TR>
                <%}%>
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED" ALIGN="center">Ingrese su contraseña de Operación</TD></TR>
                <TR><TD align="center"><input type="password" size="12" maxlength="15" name="confirmacion"></TD></TR>
				<TR><TD align="center"><input type="image" src="../imagenes/botonContinuar.gif" onclick="submit()"> </TD></TR>
			</TABLE>
            </form>
			</CENTER>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../operacion/base.jsp" %>