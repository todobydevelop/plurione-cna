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
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  String mensaje = request.getParameter("mensaje")==null?"":request.getParameter("mensaje");
  String nombre = request.getParameter("nombre")==null?"":request.getParameter("nombre");
  String descripcion = request.getParameter("descripcion")==null?"":request.getParameter("descripcion");
  String porcentaje = request.getParameter("porcentaje")==null?"":request.getParameter("porcentaje");
  String edad = request.getParameter("edad")==null?"":request.getParameter("edad");
  String objetivo = request.getParameter("objetivo")==null?"":request.getParameter("objetivo");
  long longfechaUltimoMovineto = new sis.ejb.AccesoEJB().inicializaEjbMovimientos().fechaDeUltimoMovimientoPorEmpresaPorPlan(objGrupo.getIdGrupo(),plan);
  String fechaUltimoMovimiento = HerramientasFecha.convierteLongACadenaCorta(longfechaUltimoMovineto);
%>

<script language="javascript">
<!--
function validaPagina()
{

	sCamposVacios="";
	if(document.frmAgregarBeneficiarios.nombre.value==''){
			sCamposVacios =  sCamposVacios + " El nombre es obligatorio.\n" ;
			document.frmAgregarBeneficiarios.nombre.focus();
			alert("Error:\n"+sCamposVacios);
	}else if(document.frmAgregarBeneficiarios.descripcion.value==''){
			sCamposVacios =  sCamposVacios + " La descripcion es obligatoria.\n" ;
			document.frmAgregarBeneficiarios.descripcion.focus();
			alert("Error:\n"+sCamposVacios);
	}else if(document.frmAgregarBeneficiarios.porcentaje.value==''){
			sCamposVacios =  sCamposVacios + " El porcentaje es obligatorio.\n" ;
			document.frmAgregarBeneficiarios.porcentaje.focus();
			alert("Error:\n"+sCamposVacios);
	}else{
		document.frmAgregarBeneficiarios.method="POST";
		document.frmAgregarBeneficiarios.action="agregaBeneficiarioConfirmado.jsp?idParticipante=<%= idParticipante %>";
		document.frmAgregarBeneficiarios.submit();
	}
}

function LP_data(){
	var key=window.event.keyCode;//codigo de tecla.
	if (key < 46 || key > 57){//si no es numero
		window.event.keyCode=0;//anula la entrada de texto.
		}
}

-->
</script>
<script src="../popcalendar.js"></script>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>AGREGAR BENEFICIARIO</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>

			<FORM NAME = "frmAgregarBeneficiarios" METHOD="POST" ACTION="agregaBeneficiarioConfirmado.jsp?idParticipante=<%= idParticipante %>">
				<CENTER>
				<TABLE>
					<TR>
						<TD CLASS="instruccion" colspan="2"><%=mensaje%></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Nombre:</TD>
						<TD><input name="nombre" type="text" size="50" value="<%=nombre%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Parentesco:</TD>
						<TD><input name="descripcion" type="text" size="50" value="<%=descripcion%>"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Fecha de Nacimiento:</TD>
						<TD>
                                                    <INPUT size="10" value="<%=fechaUltimoMovimiento%>" name="fechaNacimiento" readonly="readonly" id="fechaNacimiento">
                                                    <SCRIPT> <!--
                                                        if (!document.layers) {
                                                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaNacimiento,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                                        }//-->
                                                    </SCRIPT>
                                                </TD>
					</TR>
					<TR>
						<TD CLASS="campo">Fecha de Registro en el Sistema:</TD>
						<TD>
                                                    <INPUT size="10" value="<%=fechaUltimoMovimiento%>" name="fechaAlta" readonly="readonly" id="fechaAlta">
                                                    <SCRIPT> <!--
                                                        if (!document.layers) {
                                                            document.write("<img src='../imagenes/botoncito.gif' onclick='popUpCalendar(this, fechaAlta,  \"dd/mm/yyyy\")' value='Selecciona Fecha' style='font-size:11px' />")
                                                        }//-->
                                                    </SCRIPT>
                                                </TD>
					</TR>
					<TR>
						<TD CLASS="campo">Objetivo:</TD>
						<TD><input name="objetivo" type="text" size="50" value="<%=objetivo%>" onKeypress="LP_data()"></TD>
					</TR>
					<TR>
						<TD CLASS="campo">Ahorro Mensual:</TD>
						<TD><input name="porcentaje" type="text" size="50" value="<%=porcentaje%>" onKeypress="LP_data()"></TD>
					</TR>
					<TR>
					<table>
						<tr>
							<TD ALIGN="RIGHT"><a href="#" onClick="validaPagina()"><img src="../imagenes/botonAgregar.gif" border="0" alt=""/></TD>
							<TD ALIGN="RIGHT">
								<A HREF="listaBeneficiarios.jsp?idParticipante=<%= idParticipante %>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
							</TD>
						</tr>
					</table>
					</tr>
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
