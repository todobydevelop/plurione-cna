<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
String parametrosFlash=(String)session.getAttribute("parametrosMenu");
String numPlan = request.getParameter("plan");
String buscar = request.getParameter("buscar");
String criterio = request.getParameter("criterio");

if(numPlan.equals("1")){
request.setAttribute("swf", "../clientes/menuFondodeAhorroCliente.swf?"+parametrosFlash);
}else if(numPlan.equals("3") | numPlan.equals("4")){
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
  
  boolean insertar = false; 
  if(request.getParameter("insertar") != null) insertar=true;
  

    datInformacionParticipante.setIdParticipante(idParticipante);
    datInformacionParticipante.setClabe(clabe);
    datInformacionParticipante.setBanco(banco);
    mensaje = NegValidacion.validaClabe(clabe,banco);
    boolean exito = false;
    if(mensaje==null || mensaje.equals("")){
        exito = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().actualizaClabeYBanco(datInformacionParticipante, insertar);
    }
    
    if(exito) mensaje = "Valores Modificados Correctamente";
    else mensaje = " Ha ocurrido un error al actualizar <br> " + mensaje;
    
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
				<TR><TD align="center"><a href="cambiarClabeYBanco.jsp?plan=<%=numPlan%>&buscar=<%=buscar%>&criterio=<%=criterio%>"><img alt="" src="../imagenes/botonRegresar.gif" border="0"/></a></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%@ include file="../clientes/base.jsp" %>