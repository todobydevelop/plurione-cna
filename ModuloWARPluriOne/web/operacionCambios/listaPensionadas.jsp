<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../operacion/validaSession.jsp" %>
<%
  if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
    request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
  }
  if (((String) session.getAttribute("plan")).equals("2")) {
    request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
  }
%>
<%@include file="../operacion/menu.jsp"%>
<%

  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Pensionada");
  Vector listaBeneficiarios = new Vector();
  for (int i = 0; i < listaObjPC.size(); i++) {
    int idBeneficiario = Integer.parseInt(((ObjParametroCuenta) listaObjPC.get(i)).getValor());
    ObjBeneficiario objBeneficiario = new sis.ejb.AccesoEJB().inicializaEjbBeneficiarios().traerBeneficiario(idBeneficiario);
    listaBeneficiarios.add(objBeneficiario);
  }

  double total = 0; //El porcentaje total de la suma de los porcantajes de los beneficiarios
  String mensaje = request.getParameter("mensaje");
%>
<CENTER>
    <BR>
    <BR>
    <TABLE width="80%" BGCOLOR="#0089CF">
        <TR>
            <TD CLASS="Subseccion">&nbsp;&nbsp;
                <B>Información Pensionadas</B>
            </TD>
	</TR>
	<TR>
            <TD BGCOLOR="#FFFFFF">
                <BR>
		<CENTER>
		<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
                    <%if(listaBeneficiarios.size() > 0){%>
                    <%if (mensaje != null) {					%>
                    <TR>
                        <TD COLSPAN="2" CLASS="mensaje"><%=mensaje%></TD>
                    </TR>
                    <%}%>
                    <TR BGCOLOR="#0089CF" CLASS="Subseccion">
                        <TH>IDENTIFICADOR</TH>
			<TH>NOMBRE</TH>
			<TH>PORCENTAJE</TH>
                        <TH>MODIFICAR</TH>
			<TH>ELIMINAR</TH>
                    </TR>
                    <%
                    for(int i = 0; i < listaBeneficiarios.size(); i++){
                        ObjBeneficiario objBeneficiario = (ObjBeneficiario) listaBeneficiarios.get(i);
			total += objBeneficiario.getPorcentaje();
                    %>
                    <TR>
                        <TD BGCOLOR="#EAF4FF" class="texto"><%=objBeneficiario.getDescripcion()%></TD>
                        <TD BGCOLOR="#EAF4FF" class="texto"><%=objBeneficiario.getNombre()%></TD>
                        <TD BGCOLOR="#EAF4FF" class="texto"><%=objBeneficiario.getPorcentaje()%></TD>
                        <TD BGCOLOR="#EAF4FF" class="lista" align="center"><A HREF = "modificarPensionada.jsp?idBeneficiario=<%= objBeneficiario.getIdBeneficiario() %>&idParticipante=<%= idParticipante %>&tipo=5">Modificar</A></TD>
                        <TD BGCOLOR="#EAF4FF" class="lista" align="center"><A HREF = "eliminarBeneficiario.jsp?idBeneficiario=<%= objBeneficiario.getIdBeneficiario() %>&idParticipante=<%= idParticipante %>&tipo=5">Eliminar</A></TD>
                    </TR>
                    <%}%>
                    <TR>
                        <TD height="30" colspan="5" align="right" CLASS="campo">Total:</TD>
			<TD align="center" class="texto"><%=sis.neg.HerramientasFormato.formatoNumero(total)%></TD>
                    </TR>
                    <TR>
                        <TABLE align="center">
                            <TR>
                                <TD height="40" align="center">
                                    <A HREF="agregarPensionada.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonAgregar.gif" border="0" alt=""/>
                                    </A>
				</TD>
				<TD height="40" align="left">
                                    <A HREF="modificarDatosParticipante.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
                                    </A>
				</TD>
                            </TR>
			</TABLE>
                    </TR>
                    <%}else{
                        sis.ejb.EjbParticipantesRemote ejbPart = new sis.ejb.AccesoEJB().inicializaEjbParticipantes();
                        ObjParticipante objParticipanteTemp = ejbPart.buscaParticipante(idParticipante);
                        String valorPorcentaje = ejbPart.buscaInformacionDeParticipante(objParticipanteTemp.getClave(), objParticipanteTemp.getIdGrupo(), plan, 58); //58: Porcentaje de Descuento Pensionada
  
                    %>
                    Este participante no tiene pensionadas.
                    <TR>
                        <table>
                            <%if(valorPorcentaje!=null && !valorPorcentaje.equals("")){%>
                            <TR>
                                <TD>
                                    <A HREF="agregarPensionada.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonAgregar.gif" border="0" alt=""/>
                                    </A>
				</TD>
				<TD height="40" align="left">
                                    <A HREF="modificarDatosParticipante.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
                                    </A>
				</TD>
                            </TR>
                            <%}else{%>
                            <TR>
                                <TD><p class="red">No se ha Registrado Información  de Calculadora y Salario</p></TD>
                            </TR>
                            <TR>
				<TD align="center">
                                    <A HREF="modificarDatosParticipante.jsp?idParticipante=<%= idParticipante %>">
                                        <img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
                                    </A>
				</TD>
                            </TR>
                            <%}%>
			</table>
                    </TR>
                    <%}%>
		</TABLE>
		</CENTER>
		<BR>
            </TD>
	</TR>
    </TABLE>
</CENTER>
<%@include file="../operacion/base.jsp"%>

