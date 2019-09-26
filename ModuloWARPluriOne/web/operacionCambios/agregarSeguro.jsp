<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,java.util.*" session="true"%>

<%
  if (((String) session.getAttribute("plan")).equals("1") || ((String) session.getAttribute("plan")).equals("3")) {
    request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");
  }
  if (((String) session.getAttribute("plan")).equals("2")) {
    request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");
  }
%>
<%@include file="../operacion/menu.jsp"%>
<script src="../utilerias.js"></script>
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  //int idCuenta = new sis.ejb.AccesoEJB().inicializaEjbCuentas().obtieneIdCuenta(idParticipante, plan);
  String mensaje = request.getParameter("mensaje") == null ? "" : request.getParameter("mensaje");
  String mecanica = request.getParameter("mecanica") == null ? "" : request.getParameter("mecanica");
  String formaPago = request.getParameter("formaPago") == null ? "" : request.getParameter("formaPago");
  String monto = request.getParameter("monto") == null ? "" : request.getParameter("monto");
  String numeroPoliza = request.getParameter("numeroPoliza") == null ? "" : request.getParameter("numeroPoliza");
  String aseguradora = request.getParameter("aseguradora") == null ? "" : request.getParameter("aseguradora");
  String inicioVigencia = request.getParameter("inicioVigencia") == null ? "" : request.getParameter("inicioVigencia");
  String finVigencia = request.getParameter("finVigencia") == null ? "" : request.getParameter("finVigencia");


  String[] formaDePago = {"Mensual","Anual"};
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
	}else if(document.frmAgregarSeguro.inicioPoliza.value==''){
			sCamposVacios =  sCamposVacios + " El Inicio de la Vigencia es obligatorio.\n" ;
			document.frmAgregarSeguro.inicioPoliza.focus();
			alert("Error:\n"+sCamposVacios);
	}else if(document.frmAgregarSeguro.finPoliza.value==''){
			sCamposVacios =  sCamposVacios + " El Fin de la Vigencia es obligatorio.\n" ;
			document.frmAgregarSeguro.finPoliza.focus();
			alert("Error:\n"+sCamposVacios);
	}else{
		document.frmAgregarSeguro.method="POST";
		document.frmAgregarSeguro.action="agregaSeguroConfirmado.jsp?idParticipante=<%= idParticipante %>";
		document.frmAgregarSeguro.submit();
	}
}
-->
</script>
<script src="../popcalendar.js" type="" ></script>
<BR>
<BR>
<CENTER>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">&nbsp;&nbsp;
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
							<TD CLASS="campo">Descripción:</TD>
							<TD>
								<input name="mecanica" type="text" size="50" value="<%=mecanica%>">
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">Forma de pago:</TD>
							<TD align="left"><SELECT size="1" name="formaPago">
								<%
								for(int i=0;i<formaDePago.length;i++){%>
									<OPTION><%=formaDePago[i]%></OPTION>
								<%}%>
									</SELECT>
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">Monto:</TD>
							<TD>
								<input name="monto" type="text" size="50" value="<%=monto%>" onKeypress="validaNumeros(this)">
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">Numero de Poliza:</TD>
							<TD>
								<input name="numeroPoliza" type="text" size="50" value="<%=numeroPoliza%>">
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">Aseguradora:</TD>
							<TD>
								<input name="aseguradora" type="text" size="50" value="<%=aseguradora%>">
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">Inicio Vigencia:</TD>
							<TD>
								<INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date())%>" name="inicioPoliza" readonly="readonly">
								<SCRIPT type=""> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, frmAgregarSeguro.inicioPoliza,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</SCRIPT>
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">Fin Vigencia:</TD>
							<TD>
								<INPUT size="20" value="<%=HerramientasFecha.fechaDiaMesAnio(new Date())%>" name="finPoliza" readonly="readonly">
								<SCRIPT type=""> <!--
								if (!document.layers) {
									document.write("<img src='../imagenes/botonCambiar.gif' onclick='popUpCalendar(this, frmAgregarSeguro.finPoliza,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
								}//-->
								</SCRIPT>
							</TD>
						</TR>
						<TR>
							<TABLE>
								<TR>
									<TD ALIGN="RIGHT">
										<a href="#" onClick="validaPagina()">
											<img src="../imagenes/botonAgregar.gif" border="0" alt=""/>
									</TD>
									<TD ALIGN="left">
										<A HREF="listaSeguros.jsp?idParticipante=<%= idParticipante %>">
											<img src="../imagenes/botonRegresar.gif" border="0" alt=""/>
										</A>
									</TD>
								</TR>
							</TABLE>
						</TR>
					</TABLE>
				</CENTER>
				</FORM>
				<BR>
			</TD>
		</TR>
	</TABLE>
</CENTER>
<%@include file="../operacion/base.jsp"%>
