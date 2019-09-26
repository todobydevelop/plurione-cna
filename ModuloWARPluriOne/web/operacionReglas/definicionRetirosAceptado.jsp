<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacionReglas/menuReglasFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacionReglas/menuReglasPP.swf");}
String tipo=request.getParameter("tipo");
String numDiasEspecificos=request.getParameter("numDiasEspecificos");
String param217 = request.getParameter("param217");
String param218 = request.getParameter("param218");
String param219 = request.getParameter("param219");
String param220 = request.getParameter("param220");
String param221 = String.valueOf(HerramientasFecha.convierteCadenaCortaALong(request.getParameter("param221")));
String param222 = String.valueOf(HerramientasFecha.convierteCadenaALong(request.getParameter("param222")));
String param223 = String.valueOf(HerramientasFecha.convierteCadenaCortaALong(request.getParameter("param223")));
String param224 = String.valueOf(HerramientasFecha.convierteCadenaALong(request.getParameter("param224")));
String param225 = String.valueOf(HerramientasFecha.convierteCadenaCortaALong(request.getParameter("param225")));
String param226 = String.valueOf(HerramientasFecha.convierteCadenaALong(request.getParameter("param226")));
String param227 = String.valueOf(HerramientasFecha.convierteCadenaCortaALong(request.getParameter("param227")));
String param228 = String.valueOf(HerramientasFecha.convierteCadenaALong(request.getParameter("param228")));
String param229 = String.valueOf(HerramientasFecha.convierteCadenaCortaALong(request.getParameter("param229")));
String param230 = String.valueOf(HerramientasFecha.convierteCadenaALong(request.getParameter("param230")));
String param231 = String.valueOf(HerramientasFecha.convierteCadenaCortaALong(request.getParameter("param231")));
String param232 = String.valueOf(HerramientasFecha.convierteCadenaALong(request.getParameter("param232")));
String param233 = request.getParameter("param233")==null?"0":request.getParameter("param233");
String param234 = request.getParameter("param234")==null?"0":request.getParameter("param234");
String param235 = request.getParameter("param235")==null?"0":request.getParameter("param235");
String param236 = request.getParameter("param236")==null?"0":request.getParameter("param236");
String param237 = request.getParameter("param237")==null?"0":request.getParameter("param237");
String param238 = request.getParameter("param238")==null?"0":request.getParameter("param238");

//nuevo parametro
String param261 = request.getParameter("utilizarIdretiro");

%>
<%@ include file="../operacion/menu.jsp" %>
<%if(objGrupo!=null){

	String mensajeParametros = "";
	if(!tipo.equals("3")){ //valida si es Anual ,mensual
		mensajeParametros = new NegParametros().modificaGrupoSeccionRetirosDelFondo(objGrupo.getIdGrupo(),request.getParameter("admiteRetiros"),request.getParameter("numeroDeRetiros"),request.getParameter("retirosMayores"),request.getParameter("cobrarComision"),request.getParameter("comision"),tipo,"0",
                                                        param217, param218, param219, param220, param221, param222, param223, param224, param225, param226, param227,
                                                        param228, param229, param230, param231, param232, param233, param234, param235, param236, param237, param238, param261);
	}else{//si es dias especifico
		mensajeParametros = new NegParametros().modificaGrupoSeccionRetirosDelFondo(objGrupo.getIdGrupo(),request.getParameter("admiteRetiros"),request.getParameter("numeroDeRetiros"),request.getParameter("retirosMayores"),request.getParameter("cobrarComision"),request.getParameter("comision"),tipo,numDiasEspecificos,
                                                        param217, param218, param219, param220, param221, param222, param223, param224, param225, param226, param227,
                                                        param228, param229, param230, param231, param232, param233, param234, param235, param236, param237, param238, param261);
		}
	%>
<%if(mensajeParametros == null){
String descripcion="admiteRetiros:"+request.getParameter("admiteRetiros")+", numeroDeRetiros:"+request.getParameter("numeroDeRetiros")+", retirosMayores:"+request.getParameter("retirosMayores");
sis.neg.NegBitacora.insertaBitacora(objUsuario.getIdUsuario(),80,1,-999, new Date().getTime(),-999,descripcion, new Date().getTime(), new Date().getTime(),plan); //Tipo de mov. 80 Reglas. Modificación de Reglas de los Retiros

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
<%}else{
	response.sendRedirect("../operacion/entradaUsuario.jsp");
	%>
<%} %>
