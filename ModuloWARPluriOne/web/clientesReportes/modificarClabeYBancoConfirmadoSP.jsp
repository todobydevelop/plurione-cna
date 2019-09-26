<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
String parametrosFlash=(String)session.getAttribute("parametrosMenu");

if(request.getParameter("plan").equals("1")){
request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf?"+parametrosFlash);
}else if(request.getParameter("plan").equals("3")){
request.setAttribute("swf", "../clientes/menuCajadeAhorroCliente.swf?"+parametrosFlash);
}
%>
<%@ include file="../clientes/menu.jsp" %>
<%
String mensaje = null;

  DatInformacionParticipante datInformacionParticipante = new DatInformacionParticipante();
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  String clabe = request.getParameter("clabe");
  String banco = request.getParameter("banco");
  String tipo = request.getParameter("tipo");
  String operacion = request.getParameter("operacion");
  String tipoLiq = request.getParameter("tipoLiq");

  String orden = request.getParameter("orden");
  String buscar = request.getParameter("buscar");
  String criterio = request.getParameter("criterio");
  String formaIngreso = request.getParameter("formaIngreso");

  boolean insertar = false;
  if(request.getParameter("insertar") != null) insertar=true;

    datInformacionParticipante.setIdParticipante(idParticipante);
    datInformacionParticipante.setClabe(clabe);
    datInformacionParticipante.setBanco(banco);
    boolean exito = false;
    mensaje = NegValidacion.validaClabe(clabe,banco);

   // if(datInformacionParticipante.getBanco().equals(""))

    if(mensaje==null || mensaje.equals("")){
        exito = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().actualizaClabeYBanco(datInformacionParticipante, insertar);
    }

%>
<%if(exito){
    String solicitudPrestamo = request.getParameter("solicitudPrestamo");
    if(solicitudPrestamo != null){ %>
    <jsp:forward page="../clientesPrestamos/solicitudesParticipantes.jsp">
	<jsp:param name="plan" value="<%=plan%>"/>
    </jsp:forward>
   <%}else {%> 
<jsp:forward page="menuCartasDispersion.jsp">
	<jsp:param name="plan" value="<%=plan%>"/>
</jsp:forward>
<% } }else{
    mensaje = "Ha ocurrido un error al actualizar <br> " + mensaje;
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR CLABE Y BANCO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD align="center" CLASS="instruccion" BGCOLOR="#C9E0ED"><%=mensaje%></TD></TR>
                                <TR><TD align="center"><a href="javascript:history.back();"><img alt="" src="../imagenes/botonRegresar.gif" border="0"/></a></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../clientes/base.jsp" %>