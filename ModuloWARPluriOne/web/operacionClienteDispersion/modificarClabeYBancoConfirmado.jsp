<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%
    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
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
<%if(exito){%>
<jsp:forward page="seleccionarOpcionesParaDispersion.jsp">
	<jsp:param name="plan" value="<%=plan%>"/>
</jsp:forward>
<%}else{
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
				<TR><TD align="center"><a href="seleccionarOpcionesParaDispersion.jsp.jsp?plan=<%=plan%>&tipo=<%=tipo%>&operacion=<%=operacion%>&tipoLiq=<%=tipoLiq%>&orden=<%=orden%>&buscar=<%=buscar%>&criterio=<%=criterio%>&formaIngreso=<%=formaIngreso%>"><img alt="" src="../imagenes/botonRegresar.gif" border="0"/></a></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>