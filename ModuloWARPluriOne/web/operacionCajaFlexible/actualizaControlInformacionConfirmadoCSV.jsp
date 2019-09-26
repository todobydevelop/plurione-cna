<%-- 
    Archivo   : actualizaControlInformacionConfirmadoCSV
    Creado el : 17/09/2012, 08:43:29 PM
    Autor     : Marco Alvarado
    Autor mail: malvarado@plurione.bz
--%>
<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objGrupo != null){
                Vector elementosArchivo = new Vector();
                elementosArchivo = (Vector)session.getAttribute("elementosArchivo");
                String opcion = request.getParameter("opcion");
                
                //AGREGAR
                if(opcion.equals("1-1") || opcion.equals("2-1") || opcion.equals("3-1") || opcion.equals("4-1")) {
                    new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().insertaBeneficiarios(elementosArchivo, opcion);
                }
                //MODIFICAR
                else if(opcion.equals("1-2") || opcion.equals("2-2") || opcion.equals("3-2") || opcion.equals("4-2")) {
                    new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().modificaBeneficiarios(elementosArchivo, opcion);
                }
                //ELIMINAR
                else if(opcion.equals("1-3") || opcion.equals("2-3") || opcion.equals("3-3") || opcion.equals("4-3")) {
                    new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().eliminaBeneficiarios(elementosArchivo, opcion);
                }
                
                
                session.removeAttribute("elementosArchivo");
%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>Resultado</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="90%">
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Actualizaci&oacute;n realizada.  </TD></TR>
                                <TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED" align="center"> <A HREF="menuCajaFlexibleCSV.jsp">Regresar</A></TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp"%>

