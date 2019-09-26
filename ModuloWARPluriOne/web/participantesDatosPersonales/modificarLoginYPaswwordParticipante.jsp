<%@page contentType="text/html" import="sis.obj.*,sis.neg.*,sis.mbd.*,java.util.*" session="true" %>

<%@ include file="../participantes/menu.jsp" %>
<script>
function habilita(){
var input=document.all.password.value;
			validaNumeros();
			if(input.length<5){
						document.all.etiqueta.style.visibility="hidden";
						document.all.confirmapassword.style.visibility="hidden";
						document.all.botonModificar.style.visibility="hidden";

				}
			else{
						document.all.etiqueta.style.visibility="visible";
						document.all.confirmapassword.style.visibility="visible";
						document.all.botonModificar.style.visibility="visible";
			}
}
function valida(){
var pass=document.all.confirmapassword.value;
var input=document.all.password.value;
 if(input==pass){
				document.modificar.submit();
		   	}else{
		  	alert("No conicide con el campo nuevo password ");
			document.all.confirmapassword.focus;
			return false;
			}
}
function validaNumeros(){
	var key=window.event.keyCode;//codigo de tecla.
	if (key < 48 || key > 57  ){//si no es numero
		window.event.keyCode=0;//anula la entrada de texto.
	}
}

</script>
<%
	boolean bandera = false;
	String banderaAux = request.getParameter("bandera");
	if(banderaAux != null && banderaAux.equals("1")){
		bandera = true;
	}

if(!bandera){
	ObjParticipante objParticipanteAux = new sis.ejb.AccesoEJB().inicializaEjbParticipantes().buscaParticipante(objParticipante.getIdParticipante());

%>
<BR><BR>
<CENTER>
<TABLE width="60%" BGCOLOR="#0089CF">
	<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR DATOS PERSONALES</B></TD></TR>
	<TR>
		<TD BGCOLOR="#FFFFFF">
			<BR>
			<FORM METHOD=POST ACTION="modificarDatosParticipanteAceptado.jsp?idParticipante=<%=objParticipanteAux.getIdParticipante()%>" name="modificar">
			<CENTER>
			<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">

				<TR>
					<TD CLASS="campo">Login:</TD>
                                        <TD><input name="campologin"   type="text" size="20" value="<%=objParticipanteAux.getLogin()%>"  disabled="disabled" ></TD><%if(((String)parametrosA.get("59")).equals("6")){%>&nbsp;&nbsp;<a href="#" onclick="javascript:window.open('../participantesReportes/repInfoAdicional.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=400 , left=100,top=100');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0"/>Ver Información Adicional</a><%}%>
				</TR>
				<TR>
					<TD CLASS="campo">Password anterior:</TD>
					<TD><input name="passwordAnt" type="password" size="20"  maxlength="10" ></TD>
				</TR>
				<TR>
					<TD CLASS="campo">Nuevo password:<br>(mayor a 5 caracteres)</TD>
					<TD><input name="password" type="password" size="20" maxlength="10"   onkeypress="return habilita()" onkeydown="return habilita()" onkeyup="return habilita()"/></TD>
				</TR>
				<TR>
					<TD CLASS="campo"><div id="etiqueta" style="visibility:hidden">Confima password:</div></TD>
					<TD><input name="confirmapassword" type="password" maxlength="10" style="visibility:hidden" size="20" /></TD>
				</TR>
				<TR>
					<TD CLASS="texto"> </TD>
					<TD ALIGN="RIGHT">
						<input  name="botonModificar" type="image" style="visibility:hidden" src="../imagenes/botonModificar.gif"  onclick="return valida()"/>
						<input name="login" type="hidden" value="<%=objParticipanteAux.getLogin()%>"/>
						<!--<A HREF="javascript:document.modificar.submit();"><img src="../imagenes/botonModificar.gif" border="0" /></A>&nbsp;&nbsp;&nbsp;&nbsp; -->
						<!-- <A HREF="../participantes/accesar.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A> -->					</TD>
				</TR>
			</TABLE>
			</CENTER>
			</FORM>
			<BR>
		</TD>
	</TR>

</TABLE>
</CENTER>

<%}else if(bandera){
String login = request.getParameter("login");
String password = request.getParameter("password");
String mensaje = request.getParameter("mensaje");
if(login == null) login="";
if(password == null) password="";
if(mensaje == null) mensaje="";
%>

<BR><BR>
	<CENTER>
		<TABLE width="60%" BGCOLOR="#0089CF">
			<TR><TD CLASS="Subseccion">&nbsp;&nbsp;<B>MODIFICAR DATOS PERSONALES</B></TD></TR>
			<TR>
				<TD BGCOLOR="#FFFFFF">
					<BR>
						<FORM METHOD=POST ACTION="modificarDatosParticipanteAceptado.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>" name="modificar">
							<CENTER>
								<TABLE CELLSPACING="2" CELLPADDING="1" BORDER="0" WIDTH="80%">
									<TR>
										<TD CLASS="instruccion" colspan="2" bgcolor="#FF0000"><font color="white"><strong><%=mensaje%></strong></font></TD>
									</TR>
									<TR>
										<TD CLASS="campo">Login:</TD>
										<TD><input name="campologin" type="text" size="20" value="<%=login%>" disabled="disabled"></TD><%if(((String)parametrosA.get("59")).equals("6")){%>&nbsp;&nbsp;<a href="#" onclick="javascript:window.open('../participantesReportes/repInfoAdicional.jsp?idParticipante=<%=objParticipante.getIdParticipante()%>','_blank', 'toolbars=yes, location=no, directories=no, statusbar=no, menubar=yes, scrollbars=yes, resizable=yes, copyhistory=yes, width=800, height=400 , left=100,top=100');return false"><img alt="IE" src="../imagenes/ie_icon.gif" border="0"/>Ver Información Adicional</a><%}%>
									</TR>
									<TR>
										<TD CLASS="campo">Password anterior:</TD>
										<TD><input name="passwordAnt" type="password" size="20"  maxlength="10" ></TD>
									</TR>
									<TR>
										<TD CLASS="campo">Nuevo password:<br>(mayor a 5 caracteres)</TD>
										<TD><input name="password" type="password" size="20" maxlength="10" onkeypress="return habilita()" onkeydown="return habilita()" onkeyup="return habilita()"></TD>
									</TR>
									<TR>
										<TD CLASS="campo"><div id="etiqueta" style="visibility:hidden">Confima password:</div></TD>
										<TD><input name="confirmapassword" type="password" maxlength="10" style="visibility:hidden" size="20"></TD>
									</TR>
									<TR>
										<TD CLASS="texto"> </TD>
										<TD ALIGN="RIGHT">
										<input type="image" name="botonModificar" style="visibility:hidden" src="../imagenes/botonModificar.gif"  onclick="return valida()"/>
										<input name="login" type="hidden" value="<%=login%>"/>
											<!--- <A HREF="javascript:document.modificar.submit();"><img src="../imagenes/botonModificar.gif" border="0" /></A>&nbsp;&nbsp;&nbsp;&nbsp; -->
											<!-- <A HREF="../participantes/accesar.jsp"><img src="../imagenes/botonRegresar.gif" border="0" /></A> -->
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
	<%}%>
<%@ include file="../participantes/base.jsp" %>
