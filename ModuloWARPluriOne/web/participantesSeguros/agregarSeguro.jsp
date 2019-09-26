<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%@ include file="../participantes/validaSession.jsp"   %>
<%
 if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
    request.setAttribute("swf", "../participantes/menuFondodeAhorroParticipante.swf");
  }
  if (((String) session.getAttribute("plan")).equals("2")) {
    request.setAttribute("swf", "../participantes/menuPlandePensionParticipante.swf");
  }
%>
<%@include file="../participantes/menu.jsp"%>
<%
  int idParticipante = objParticipante.getIdParticipante();
  String plan = (String) session.getAttribute("plan");

  String mensaje = request.getParameter("mensaje") == null ? "" : request.getParameter("mensaje");
  String mecanica = request.getParameter("mecanica") == null ? "" : request.getParameter("mecanica");
  String formaPago = request.getParameter("formaPago") == null ? "" : request.getParameter("formaPago");
  String monto = request.getParameter("monto") == null ? "" : request.getParameter("monto");
  String numeroPoliza = request.getParameter("numeroPoliza") == null ? "" : request.getParameter("numeroPoliza");
  String aseguradora = request.getParameter("aseguradora") == null ? "" : request.getParameter("aseguradora");
%>
<script language="javascript">
<!--
function validaPagina()
{

	sCamposVacios="";
	if(document.frmAgregarSeguro.mecanica.value==''){
			sCamposVacios =  sCamposVacios + " La mecanica es obligatorio.\n" ;
			document.frmAgregarSeguro.mecanica.focus();
			alert("Error:\n"+sCamposVacios);
	}else if(document.frmAgregarSeguro.formaPago.value==''){
			sCamposVacios =  sCamposVacios + " La forma de pago es obligatoria.\n" ;
			document.frmAgregarSeguro.formaPago.focus();
			alert("Error:\n"+sCamposVacios);
	}else if(document.frmAgregarSeguro.monto.value==''){
			sCamposVacios =  sCamposVacios + " El monto es obligatorio.\n" ;
			document.frmAgregarSeguro.monto.focus();
			alert("Error:\n"+sCamposVacios);
	}else if(document.frmAgregarSeguro.numeroPoliza.value==''){
			sCamposVacios =  sCamposVacios + " El numero de poliza es obligatorio.\n" ;
			document.frmAgregarSeguro.numeroPoliza.focus();
			alert("Error:\n"+sCamposVacios);
	}else if(document.frmAgregarSeguro.aseguradora.value==''){
			sCamposVacios =  sCamposVacios + " El nombre de la aseguradora es obligatorio.\n" ;
			document.frmAgregarSeguro.aseguradora.focus();
			alert("Error:\n"+sCamposVacios);
	}else{
		document.frmAgregarSeguro.method="POST";
		document.frmAgregarSeguro.action="agregaSeguroConfirmado.jsp?idParticipante=<%= idParticipante %>";
		document.frmAgregarSeguro.submit();
	}
}
-->
</script>
<BR>
<BR>
<CENTER>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">				&nbsp;&nbsp;
				<B>AGREGAR SEGURO</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<FORM NAME="frmAgregarSeguro" METHOD="POST" ACTION="agregaSeguroConfirmado.jsp?idParticipante=<%= idParticipante %>">
				<CENTER>
					<TABLE>
						<TR>
							<TD CLASS="instruccion" colspan="2"><%=mensaje%>							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">mecanica:</TD>
							<TD>
								<input name="mecanica" type="text" size="50" value="<%=mecanica%>">
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">formaPago:</TD>
							<TD>
								<input name="formaPago" type="text" size="50" value="<%=formaPago%>">
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">monto:</TD>
							<TD>
								<input name="monto" type="text" size="50" value="<%=monto%>">
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">numeroPoliza:</TD>
							<TD>
								<input name="numeroPoliza" type="text" size="50" value="<%=numeroPoliza%>">
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">aseguradora:</TD>
							<TD>
								<input name="aseguradora" type="text" size="50" value="<%=aseguradora%>">
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">							</TD>
							<TD colspan="2" ALIGN="RIGHT">
								<a href="#" onClick="validaPagina()">
									<img src="../imagenes/botonAgregar.gif" border="0"/>

							</TD>
						</TR>
						<TR>
							<TD CLASS="texto">							</TD>
							<TD ALIGN="RIGHT">
								<A HREF="listaSeguros.jsp?plan=<%= plan %>">
									<img src="../imagenes/botonRegresar.gif" border="0"/>
								</A>
							</TD>
						</TR>
					</TABLE>
				</CENTER>
				</FORM>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../participantes/base.jsp"%>
