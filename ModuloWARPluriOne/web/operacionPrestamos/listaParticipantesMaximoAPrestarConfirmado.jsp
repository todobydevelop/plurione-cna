<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.dat.*,java.util.*,java.io.*" session="true" %>
<%
  if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
  if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
	if(objGrupo != null){

    Vector elementos = new Vector();
    int numparticipantes = Integer.parseInt(request.getParameter("numParticipantes"));
    String numeroEmpleado = new sis.ejb.AccesoEJB().inicializaEjbParametros().obtenParametroComercial(objGrupo.getIdGrupo(),82);


    for(int i=0; i<numparticipantes; i++){
        DatMaximoAPrestar datMaximoAPrestar = new DatMaximoAPrestar();

        if(numeroEmpleado.equals("idParticipante")){
            datMaximoAPrestar.setClave(request.getParameter("idParticipante"+i));
        }else{
            datMaximoAPrestar.setClave(request.getParameter("claveParticipante"+i));
        }
        datMaximoAPrestar.setMonto(Double.parseDouble(request.getParameter("monto"+i)));
        elementos.addElement(datMaximoAPrestar);
    }
    new sis.ejb.AccesoEJB().inicializaEjbPrestamos().maximoAPrestarPorCSV(objGrupo.getIdGrupo(),elementos);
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
				<TR><TD CLASS="instruccion" BGCOLOR="#C9E0ED">Máximos de préstamos modifiicados correctamente.</TD></TR>
			</TABLE>
			</CENTER>
			<BR>
		</TD>
	</TR>
</TABLE>
</CENTER>
<%}%>
<%@ include file="../operacion/base.jsp"%>