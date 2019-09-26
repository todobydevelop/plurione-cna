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
  Vector listaObjPC = new sis.ejb.AccesoEJB().inicializaEjbParametrosCuentas().traerParametrosDeCuenta(idParticipante, plan, "Beneficiario");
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
                <B>PERSONAS DESIGNADAS</B>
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
                        <TH>NOMBRE</TH>
			<TH>PARENTESCO</TH>
			<TH>FECHA DE NACIMIENTO</TH>
			<TH>FECHA ALTA</TH>
			<TH>OBJETIVO</TH>
			<TH>AHORRO MENSUAL</TH>
			<TH>ELIMINAR</TH>
                    </TR>
                    <%
                    for(int i = 0; i < listaBeneficiarios.size(); i++){
                        ObjBeneficiario objBeneficiario = (ObjBeneficiario) listaBeneficiarios.get(i);
			total += objBeneficiario.getPorcentaje();
                    %>
                    <TR>
                        <TD BGCOLOR="#EAF4FF" class="texto"><%=objBeneficiario.getNombre()%></TD>
                        <TD BGCOLOR="#EAF4FF" class="texto"><%=objBeneficiario.getDescripcion()%></TD>
                        <TD align="center" BGCOLOR="#EAF4FF" class="texto"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objBeneficiario.getFechaNacimiento()))%></TD>
                        <TD align="center" BGCOLOR="#EAF4FF" class="texto"><%=HerramientasFecha.fechaDiaMesAnio(new Date(objBeneficiario.getFechaAlta()))%></TD>
                        <TD align="center" BGCOLOR="#EAF4FF" class="texto"><%=sis.neg.HerramientasFormato.formatoNumero(Double.parseDouble(objBeneficiario.getObjetivo()))%></TD>
                        <TD align="center" BGCOLOR="#EAF4FF" class="texto"><%=sis.neg.HerramientasFormato.formatoNumero(objBeneficiario.getPorcentaje())%></TD>
                        <TD BGCOLOR="#EAF4FF" class="lista" align="center"><A HREF = "eliminarBeneficiario.jsp?idBeneficiario=<%= objBeneficiario.getIdBeneficiario() %>&idParticipante=<%= idParticipante %>&tipo=1">Eliminar</A></TD>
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
                                    <A HREF="agregarBeneficiario.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonAgregar.gif" border="0" alt=""/>
                                    </A>
				</TD>
				<TD height="40" align="left">
                                    <A HREF="modificarBeneficiariosParticipante.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonModificar.gif" border="0" alt=""/>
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
                    <%}else{%>
                    Este participante no tiene personas designadas.
                    <TR>
                        <table>
                            <TR>
                                <TD>
                                    <A HREF="agregarBeneficiario.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonAgregar.gif" border="0" alt=""/>
                                    </A>
				</TD>
				<TD height="40" align="left">
                                    <A HREF="modificarDatosParticipante.jsp?idParticipante=<%= idParticipante %>">
                                    <img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
                                    </A>
				</TD>
                            </TR>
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

