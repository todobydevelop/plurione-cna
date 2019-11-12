<%@page contentType="text/html" import="sis.dat.*,sis.obj.*,sis.neg.*,java.util.*" session="true"%>
<%    
    if (((String) session.getAttribute("plan")).equals("1")||((String) session.getAttribute("plan")).equals("3")||((String) session.getAttribute("plan")).equals("4")) {request.setAttribute("swf", "../operacion/menuOperacionesFA.swf");}
    if (((String) session.getAttribute("plan")).equals("2")) {request.setAttribute("swf", "../operacion/menuOperacionesPP.swf");}
%>
<%@ include file="../operacion/menu.jsp" %>
<%
  int idParticipante = Integer.parseInt(request.getParameter("idParticipante"));
  DatInformacionParticipante datInformacionParticipante = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaClabeYBancoParticipante(idParticipante);
  String mensaje = request.getParameter("mensaje");
  
  String clabe = datInformacionParticipante.getClabe();
  String banco = datInformacionParticipante.getBanco();
  String nombre = request.getParameter("nombre");
  String tipo = request.getParameter("tipo");
  String operacion = request.getParameter("operacion");

  String orden = request.getParameter("orden");
  String buscar = request.getParameter("buscar");
  String criterio = request.getParameter("criterio");
  String formaIngreso = request.getParameter("formaIngreso");
  String tipoLiq = request.getParameter("tipoLiq");
  String solicitudPrestamo = request.getParameter("solicitudPrestamo");

  if(clabe==null) clabe = "";
  if(banco==null) banco = "0";
%>
<script>
function esNumero(campo){
    if(isNaN(campo.value)){
        var texto = campo.value;       
        alert('Solo se permiten numeros en este campo');
        campo.value=texto.substring(0,texto.length -1);
    }
}

function validaEnvio(){
    var clabe16 =/(^([0-9]{16,16})|^)$/               //16 numeros o cadena vacia
    var clabe18 =/(^([0-9]{18,18})|^)$/               //18 numeros o cadena vacia
    if(clabe16.test(document.modificar.clabe.value) || clabe18.test(document.modificar.clabe.value)){
        document.modificar.submit()
    }else{
        window.alert("El campo CLABE debe de contener 16 o 18 caracteres.")
    }
}
</script>
<BR>
<BR>
<CENTER>
	<TABLE width="60%" BGCOLOR="#0089CF">
		<TR>
			<TD CLASS="Subseccion">&nbsp;&nbsp;
				<B>MODIFICAR CLABE Y BANCO</B>
			</TD>
		</TR>
		<TR>
			<TD BGCOLOR="#FFFFFF">
				<BR>
				<FORM METHOD=POST ACTION="modificarClabeYBancoConfirmado.jsp?idParticipante=<%=idParticipante%>&plan=<%=plan%>&tipo=<%=tipo%>&tipoLiq=<%=tipoLiq%>&operacion=<%=operacion%>&orden=<%=orden%>&buscar=<%=buscar%>&criterio=<%=criterio%>&formaIngreso=<%=formaIngreso%>&solicitudPrestamo=<%=solicitudPrestamo%>" name="modificar" id="modificar">
				<CENTER>
					<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
					<%if(mensaje != null){%>
						<TR>
							<TD COLSPAN="2" CLASS="mensaje"><%=mensaje%></TD>
						</TR>
					<%}%>
                        <TR>
							<TD CLASS="campo">Nombre:</TD>
							<TD>
								<%=nombre%>
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">Clave Participante:</TD>
							<TD>
								<%=datInformacionParticipante.getClaveParticipante()%>
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">CLABE:</TD>
							<TD>
								<input name="clabe" type="text" size="18" maxlength="<%=""+NegConstantes.NUM_CARACTERES_CLABE_MAX%>" value="<%=clabe%>" onkeyup="esNumero(this)">
							</TD>
						</TR>
						<TR>
							<TD CLASS="campo">Banco:</TD>
							<TD>
								<select name="banco">
                                                                    <option value="0">Sin banco asignado</option>
                                                                    <%
                                                                    Vector bancos = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().traerTodosLosBancos();
                                                                    for(int i=0; i<bancos.size(); i++){
                                                                        String[] arrBanco = (String[]) bancos.elementAt(i);
                                                                    %>
                                                                    <option value="<%=arrBanco[0]%>"<%if(arrBanco[0].equals(banco)){%>selected<%}%>><%=arrBanco[1]%></option>
                                                                    <%}%>
                                                                </select>
                                                                <%if(datInformacionParticipante.getBanco()==null){%>
                                                                <input name="insertar" type="hidden" size="25" value="true">
                                                                <%}%>
							</TD>
						</TR>
						<TR>
							<TD colspan="2" ALIGN="CENTER">
								<A HREF="javascript:validaEnvio();">
									<img src="../imagenes/botonModificar.gif" border="0" alt=""/>
								</A>
								&nbsp;&nbsp;&nbsp;&nbsp;
								<A HREF="menuCartasDispersion.jsp?plan=<%=plan%>&tipo=<%=tipo%>&operacion=<%=operacion%>&tipoLiq=<%=tipoLiq%>&orden=<%=orden%>&buscar=<%=buscar%>&criterio=<%=criterio%>&formaIngreso=<%=formaIngreso%>"><img src="../imagenes/botonRegresar.gif" border="0" alt=""/></A>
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
<%@ include file="../operacion/base.jsp" %>