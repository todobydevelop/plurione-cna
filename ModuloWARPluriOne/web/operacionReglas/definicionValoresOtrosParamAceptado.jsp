<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,com.oreilly.servlet.*,java.io.*" session="true" %>

<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	String promotor = request.getParameter("promotor");
	String sucursal = request.getParameter("sucursal");
	String observaciones = request.getParameter("observaciones");
	String cartaCompromiso = request.getParameter("cartaCompromiso");
        String cartaRecursos = request.getParameter("cartaRecursos");
        String cartaISR = request.getParameter("cartaISR");
        String estatutos = request.getParameter("estatutos");
        String layout = request.getParameter("layout");
        String logo = request.getParameter("logo");
        String liquidado = request.getParameter("liquidado");
        String renovado = request.getParameter("renovado");
        String contratoMonex = request.getParameter("contratoMonex");
        String porcentajeAportacion = request.getParameter("porcentajeAportacion");
        String parametro202 = request.getParameter("parametro202");
        String parametro203 = request.getParameter("parametro203");

        String mensajeParametros = "";
	mensajeParametros = new NegParametros().modificaGrupoOtrosParametros(objGrupo.getIdGrupo(),promotor,sucursal, observaciones,
                                                                             cartaCompromiso, cartaRecursos, cartaISR,
                                                                             estatutos, layout,logo,liquidado,renovado,
                                                                             contratoMonex, porcentajeAportacion,parametro202,
                                                                             parametro203);

%>
<%if(mensajeParametros == null){
          String descripcion = "promotor="+promotor+",sucursal="+sucursal+",observaciones="+observaciones+
          ",cartaCompromiso="+cartaCompromiso+",cartaRecursos="+cartaRecursos+",cartaISR="+cartaISR+
          ",estatutos="+estatutos+",layout="+layout+",logo="+logo+",liquidado="+liquidado+
          ",renovado="+renovado+",contratoMonex="+contratoMonex;
        sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(), 53,1, objGrupo.getIdGrupo(),new Date().getTime(),-999,descripcion,-999,-999,plan);
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>PARAMETROS</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Valores Modificados Correctamente</TD></TR>
				<TR><TD align="center"><a href="../operacionReglas/menuReglas.jsp">Regresar</a></TD></TR>
			</TABLE>
			<CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp" %>
